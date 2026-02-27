import 'package:bloc_project/bloc/bloc/product_bloc.dart';
import 'package:bloc_project/bloc/product_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'product_state.dart';


class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductService service;

  ProductBloc(this.service) : super(ProductInitial()) {
    on<FetchProducts>((event, emit) async {
      emit(ProductLoading());
      try {
        final products = await service.fetchProducts();
        emit(ProductLoaded(products));
      } catch (e) {
        emit(ProductError(e.toString()));
      }
    });
  }
}