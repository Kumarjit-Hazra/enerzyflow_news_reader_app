abstract class NewsEvent {}

class FetchTopHeadlines extends NewsEvent {
  final String? country;
  
  FetchTopHeadlines({this.country});
}

class SearchArticles extends NewsEvent {
  final String query;
  
  SearchArticles(this.query);
}

class RefreshArticles extends NewsEvent {
  final String? country;
  
  RefreshArticles({this.country});
}

class LoadCachedArticles extends NewsEvent {}

class ClearSearch extends NewsEvent {}
