import '../models/news_model.dart';

abstract class NewsState {}

class NewsInitialState extends NewsState {}

class NewsLoadingState extends NewsState {}

class NewsLoadedState extends NewsState {
  final NewsModel news;
  NewsLoadedState({required this.news});
}

class NewsErrorState extends NewsState {
  final String error;
  NewsErrorState({required this.error});
}
