import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:test_task/core/constants/error_codes.dart';
import 'package:test_task/core/l10n/l10n_extension.dart';
import 'package:test_task/features/news/domain/entities/news.dart';
import 'package:test_task/features/news/presentation/bloc/detail/detail_bloc.dart';

class NewsDetailScreen extends StatelessWidget {
  final News news;

  const NewsDetailScreen({required this.news, super.key});

  @override
  Widget build(BuildContext context) {
    final imageUrl = news.imageUrl.trim();
    final date = DateFormat('MM.dd.yyyy').format(news.publishedAt);
    final colorScheme = Theme.of(context).colorScheme;

    return BlocListener<DetailBloc, DetailState>(
      listenWhen: (previous, current) =>
          previous.errorMessage != current.errorMessage &&
          current.errorMessage == ErrorCodes.generic,
      listener: (context, state) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(context.l10n.genericError)));
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () => context.pop(),
            icon: const Icon(Icons.arrow_back),
          ),
          actions: [
            BlocBuilder<DetailBloc, DetailState>(
              builder: (context, state) {
                return IconButton(
                  onPressed: () {
                    context.read<DetailBloc>().add(
                      const DetailEvent.favoriteToggled(),
                    );
                  },
                  icon: Icon(state.isFavorite ? Icons.star : Icons.star_border),
                );
              },
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                news.title,
                style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                news.subtitle,
                style: TextStyle(
                  fontSize: 20,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      news.source,
                      style: TextStyle(
                        fontSize: 16,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  Text(
                    date,
                    style: TextStyle(
                      fontSize: 16,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: imageUrl.isEmpty
                    ? Container(
                        height: 320,
                        color: colorScheme.surfaceContainerHighest,
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.image_not_supported_outlined,
                          size: 32,
                        ),
                      )
                    : CachedNetworkImage(
                        imageUrl: imageUrl,
                        width: double.infinity,
                        height: 320,
                        fit: BoxFit.cover,
                        placeholder: (_, _) => Container(
                          color: colorScheme.surfaceContainer,
                          height: 320,
                          alignment: Alignment.center,
                          child: const CircularProgressIndicator(),
                        ),
                        errorWidget: (_, _, _) => Container(
                          height: 320,
                          color: colorScheme.surfaceContainerHighest,
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.image_not_supported_outlined,
                            size: 32,
                          ),
                        ),
                      ),
              ),
              const SizedBox(height: 14),
              Text(
                news.content,
                style: const TextStyle(fontSize: 24, height: 1.25),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
