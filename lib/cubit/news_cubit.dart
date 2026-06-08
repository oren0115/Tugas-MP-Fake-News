import 'package:flutter_bloc/flutter_bloc.dart';

import '../services/news_services.dart';
import 'news_state.dart';

class NewsCubit extends Cubit<NewsState> {
  final NewsServices services;

  NewsCubit({required this.services}) : super(NewsInitialState());

  Future<void> getNews(String query) async {
    try {
      emit(NewsLoadingState());
      final result = await services.getNews(query);
      emit(NewsLoadedState(news: result));
    } catch (e) {
      emit(NewsErrorState(error: e.toString()));
    }
  }
}
