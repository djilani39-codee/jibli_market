import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/api_service.dart';
import '../../../core/helpers/base_state.dart';
import '../../../data/services/category/category_service/category_service.dart';
import '../../../models/category.dart';

class GetCategoryViewModel extends Cubit<BaseState<List<Category>>> {
  GetCategoryViewModel() : super(BaseState());

  fetchCategories({required String marketId}) {
    if (state.isLoading) {
      return;
    }
    emit(state.copyWith(isLoading: true));
    apiInterceptor(
      apiCall: () async {
        final data = await getCategoriesService(marketId: marketId);
        emit(state.copyWith(isSuccess: true, data: data));
      },
      orElse: (error) {
        emit(
          state.copyWith(
            exception: error,
            isSuccess: false,
          ),
        );
      },
    );
  }
}
