// TODO(feature): adicione as ações da tela; injete novos UseCases pelo construtor e pelo módulo.
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/logger/app_logger.dart';
import '../../../../core/state/safe_emit_mixin.dart';
import '../../domain/usecases/get_example_usecase.dart';
import 'example_state.dart';

class ExampleCubit extends Cubit<ExampleState>
    with SafeEmitMixin<ExampleState> {
  ExampleCubit({required this._getExampleUseCase, required this._logger})
    : super(const ExampleInitial());

  final GetExampleUseCase _getExampleUseCase;
  final AppLogger _logger;

  Future<void> fetchExample() async {
    if (isClosed || state is ExampleLoading) return;
    emit(const ExampleLoading());
    final result = await _getExampleUseCase();
    if (isClosed) return;
    result.fold((failure) {
      _logger.error('[ExampleCubit] ${failure.message}');
      emit(ExampleError(failure));
    }, (entity) => emit(ExampleSuccess(entity)));
  }
}
