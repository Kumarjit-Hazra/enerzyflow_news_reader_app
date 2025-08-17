import '../models/article.dart';

abstract class NewsState {}

class NewsInitial extends NewsState {}

class NewsLoading extends NewsState {}

class NewsLoaded extends NewsState {
  final List<Article> articles;
  final bool isSearchResult;
  
  NewsLoaded(this.articles, {this.isSearchResult = false});
}

class NewsError extends NewsState {
  final String message;
  
  NewsError(this.message);
}

class NewsEmpty extends NewsState {
  final String message;
  
  NewsEmpty(this.message);
}
