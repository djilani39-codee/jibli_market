import 'package:bloc/bloc.dart';
import 'package:market/app/infrastructure/repositories/order_repository.dart';
import 'package:market/config/paged_state/paged_state.dart';
import '../../infrastructure/models/order.dart';

class OrderCubit extends Cubit<PagedState<Order>> {
  OrderCubit(this._orderRepository) : super(const PagedState.initial());
  final OrderRepository _orderRepository;

  getOrders(int page) async {
    if (state == const PagedState.loading()) {
      return;
    }
    emit(const PagedState.loading());
    final result = await _orderRepository.getOrders(page);
    result.fold((l) => emit(PagedState.error(error: l.cause ?? "")), (r) {
      if (r.data?.isEmpty ?? true) {
        return emit(const PagedState.lastPageLoaded(data: []));
      }
      if (r.more == false) {
        return emit(PagedState.lastPageLoaded(data: r.data ?? []));
      }
      emit(PagedState.pageLoaded(data: r.data ?? [], page: page + 1));
    });
  }
}
