import 'package:flutter_bloc/flutter_bloc.dart';
import '../services/news_service.dart';
import 'news_event.dart';
import 'news_state.dart';

class NewsBloc extends Bloc<NewsEvent, NewsState> {
  final NewsService _newsService;

  NewsBloc(this._newsService) : super(NewsInitial()) {
    on<FetchTopHeadlines>(_onFetchTopHeadlines);
    on<SearchArticles>(_onSearchArticles);
    on<RefreshArticles>(_onRefreshArticles);
    on<LoadCachedArticles>(_onLoadCachedArticles);
    on<ClearSearch>(_onClearSearch);
  }

  Future<void> _onFetchTopHeadlines(
    FetchTopHeadlines event,
    Emitter<NewsState> emit,
  ) async {
    print('🔄 BLoC: Fetching top headlines...'); // Debug
    emit(NewsLoading());
    try {
      final articles = await _newsService.fetchTopHeadlines(
        country: event.country,
      );
      print('📱 BLoC: Got ${articles.length} articles'); // Debug
      if (articles.isEmpty) {
        print('❌ BLoC: No articles found, emitting NewsEmpty'); // Debug
        emit(NewsEmpty('No articles found'));
      } else {
        print('✅ BLoC: Emitting NewsLoaded with ${articles.length} articles'); // Debug
        emit(NewsLoaded(articles));
      }
    } catch (e) {
      print('💥 BLoC: Error occurred: $e'); // Debug
      emit(NewsError(e.toString()));
    }
  }

  Future<void> _onSearchArticles(
    SearchArticles event,
    Emitter<NewsState> emit,
  ) async {
    if (event.query.trim().isEmpty) {
      add(FetchTopHeadlines());
      return;
    }

    emit(NewsLoading());
    try {
      final articles = await _newsService.searchArticles(event.query);
      if (articles.isEmpty) {
        emit(NewsEmpty('No articles found for "${event.query}"'));
      } else {
        emit(NewsLoaded(articles, isSearchResult: true));
      }
    } catch (e) {
      emit(NewsError(e.toString()));
    }
  }

  Future<void> _onRefreshArticles(
    RefreshArticles event,
    Emitter<NewsState> emit,
  ) async {
    try {
      final articles = await _newsService.fetchTopHeadlines(
        country: event.country,
      );
      if (articles.isEmpty) {
        emit(NewsEmpty('No articles found'));
      } else {
        emit(NewsLoaded(articles));
      }
    } catch (e) {
      emit(NewsError(e.toString()));
    }
  }

  Future<void> _onLoadCachedArticles(
    LoadCachedArticles event,
    Emitter<NewsState> emit,
  ) async {
    emit(NewsLoading());
    try {
      final articles = await _newsService.getCachedArticles();
      if (articles.isEmpty) {
        emit(NewsEmpty('No cached articles found'));
      } else {
        emit(NewsLoaded(articles));
      }
    } catch (e) {
      emit(NewsError(e.toString()));
    }
  }

  void _onClearSearch(
    ClearSearch event,
    Emitter<NewsState> emit,
  ) {
    add(FetchTopHeadlines());
  }
}
