import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:test_task/core/constants/error_codes.dart';
import 'package:test_task/core/constants/route_constants.dart';
import 'package:test_task/core/l10n/l10n_extension.dart';
import 'package:test_task/features/news/data/models/news_category_enum.dart';
import 'package:test_task/features/news/presentation/bloc/overview/overview_bloc.dart';
import 'package:test_task/features/news/presentation/extensions/news_category_localization.dart';
import 'package:test_task/features/news/presentation/widgets/news_category_chips.dart';
import 'package:test_task/features/news/presentation/widgets/news_list_view.dart';
import 'package:test_task/features/news/presentation/widgets/offline_message.dart';

class NewsOverviewScreen extends StatefulWidget {
  const NewsOverviewScreen({super.key});

  @override
  State<NewsOverviewScreen> createState() => _NewsOverviewScreenState();
}

class _NewsOverviewScreenState extends State<NewsOverviewScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: context.read<OverviewBloc>().state.searchQuery,
    );
    context.read<OverviewBloc>().add(const OverviewEvent.started());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        leadingWidth: 64,
        leading: const Padding(
          padding: EdgeInsets.only(left: 16),
          child: Icon(Icons.search, size: 30),
        ),
        title: Padding(
          padding: const EdgeInsets.only(right: 16),
          child: TextField(
            controller: _searchController,
            onChanged: (value) {
              context.read<OverviewBloc>().add(
                OverviewEvent.searchQueryChanged(value),
              );
            },
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: context.l10n.searchHint,
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: colorScheme.outlineVariant),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: colorScheme.outlineVariant),
              ),

              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: colorScheme.primary),
              ),
            ),
          ),
        ),
      ),
      body: BlocConsumer<OverviewBloc, OverviewState>(
        listenWhen: (previous, current) =>
            previous.errorMessage != current.errorMessage &&
            current.errorMessage == ErrorCodes.generic,
        listener: (context, state) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(context.l10n.genericError)));
        },
        builder: (context, state) {
          return Column(
            children: [
              const SizedBox(height: 10),
              NewsCategoryChips(
                categories: NewsCategoryEnum.values,
                selectedCategory: state.selectedCategory,
                labelBuilder: (category) =>
                    category.localizedLabel(context.l10n),
                onCategoryTap: (category) {
                  context.read<OverviewBloc>().add(
                    OverviewEvent.categorySelected(category),
                  );
                },
              ),
              const SizedBox(height: 8),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () => context.read<OverviewBloc>().refresh(),
                  child: _buildScrollableContent(context, state),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildScrollableContent(BuildContext context, OverviewState state) {
    if (state.isLoading && state.news.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: const [
          SizedBox(height: 220),
          Center(child: CircularProgressIndicator()),
        ],
      );
    }

    if (state.isOffline && state.news.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: const [SizedBox(height: 220), OfflineMessage()],
      );
    }

    if (state.errorMessage != null && state.news.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          const SizedBox(height: 220),
          Center(child: Text(_localizedError(state.errorMessage!))),
        ],
      );
    }

    if (state.news.isEmpty && state.searchQuery.trim().isNotEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          const SizedBox(height: 220),
          Center(child: Text(context.l10n.nothingFound)),
        ],
      );
    }

    return NewsListView(
      physics: const AlwaysScrollableScrollPhysics(),
      items: state.news,
      favoriteIds: state.favoriteIds,
      onTap: (news) {
        context.pushNamed(RouteConstants.newsDetailName, extra: news);
      },
      onFavoriteTap: (newsId) {
        context.read<OverviewBloc>().add(OverviewEvent.favoriteToggled(newsId));
      },
    );
  }

  String _localizedError(String code) {
    switch (code) {
      case ErrorCodes.offline:
        return context.l10n.offlineError;
      case ErrorCodes.generic:
        return context.l10n.genericError;
      default:
        return context.l10n.genericError;
    }
  }
}
