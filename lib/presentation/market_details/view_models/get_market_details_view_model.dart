import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:market/core/api_service.dart';
import 'package:market/core/helpers/base_state.dart';
import 'package:market/data/services/category/category_service/category_service.dart';

import '../../../app/application/location_bloc/location_bloc.dart';
import '../../../models/category.dart';
import '../../../models/market_category.dart';

class GetMarketDetailsViewModel extends Cubit<BaseState<List<Category>>> {
  GetMarketDetailsViewModel() : super(BaseState());

  fetchMarket({required String id}) {
    emit(state.copyWith(isLoading: true));
    apiInterceptor(
      apiCall: () async {
        final result = await getCategoriesService( marketId: id);
        emit(state.copyWith(data: result, isSuccess: true));
      },
      orElse: (error) {
        emit(state.copyWith(exception: error));
      },
    );
  }
}
