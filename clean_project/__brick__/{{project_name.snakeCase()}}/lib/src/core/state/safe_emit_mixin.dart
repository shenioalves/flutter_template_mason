import 'package:flutter_bloc/flutter_bloc.dart';

/// Ignora estados emitidos depois que o Cubit foi fechado.
///
/// Cubits são criados por rota e fechados quando a tela sai da pilha. Uma
/// operação assíncrona iniciada antes disso pode terminar depois, e o `emit`
/// padrão lançaria `Bad state: Cannot emit new states after calling close`.
///
/// Todo Cubit do projeto deve usar este mixin:
///
/// ```dart
/// class FooCubit extends Cubit<FooState> with SafeEmitMixin<FooState> {
///   FooCubit() : super(FooInitial());
/// }
/// ```
///
/// O mixin não substitui o cuidado com efeitos colaterais: quando um fluxo
/// precisa parar depois de um `await` (por exemplo, antes de iniciar outra
/// requisição), continue verificando `isClosed`.
mixin SafeEmitMixin<S> on Cubit<S> {
  @override
  void emit(S state) {
    if (isClosed) return;
    super.emit(state);
  }
}
