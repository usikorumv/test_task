abstract class NewsException implements Exception {
  const NewsException();
}

class NewsOfflineException extends NewsException {
  const NewsOfflineException();
}

class NewsServerException extends NewsException {
  const NewsServerException();
}

class NewsUnknownException extends NewsException {
  const NewsUnknownException();
}
