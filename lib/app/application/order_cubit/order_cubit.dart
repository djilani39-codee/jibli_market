import 'package:bloc/bloc.dart';
import 'package:market/app/infrastructure/repositories/order_repository.dart';
import 'package:market/core/api_service.dart';
import 'package:market/data/services/orders/order_service.dart';

import '../../../core/paged_state/paged_state.dart';
import '../../../models/order.dart';

class HistoryOrderVm extends Cubit<PagedState<OrderM>> {
  HistoryOrderVm() : super(const PagedState.initial());

  // final OrderRepository _orderRepository;

  getOrders(int page) async {
    if (state == const PagedState.loading()) {
      return;
    }
    apiInterceptor(
      apiCall: () async {
        emit(const PagedState.loading());
        final r = await fetchHistoryOrders(page: page);

        // if (r.data?.isEmpty ?? true) {
          return emit(const PagedState.lastPageLoaded(data: []));
        // }
        // if (r.more == false) {
        //   return emit(PagedState.lastPageLoaded(data: r.data ?? []));
        // }
        // emit(PagedState.pageLoaded(data: r.data ?? [], page: page + 1));
      },
      orElse: (error) {
        emit(PagedState.error(error: error.toString() ?? ""));
      },
    );
  }
}
