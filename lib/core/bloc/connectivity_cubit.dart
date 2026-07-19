import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ConnectivityCubit extends Cubit<bool> {
  ConnectivityCubit() : super(true) {
    _init();
  }

  final _connectivity = Connectivity();
  StreamSubscription? _sub;

  Future<void> _init() async {
    final result = await _connectivity.checkConnectivity();
    emit(result.any((e) => e != ConnectivityResult.none));

    _sub = _connectivity.onConnectivityChanged.listen((result) {
      emit(result.any((e) => e != ConnectivityResult.none));
    });
  }

  @override
  Future<void> close() {
    _sub?.cancel();
    return super.close();
  }
}