import 'package:equatable/equatable.dart';

abstract class BaseEvent extends Equatable {
  const BaseEvent();
  
  @override
  List<Object?> get props => [];
}

abstract class BaseState extends Equatable {
  const BaseState();
  
  @override
  List<Object?> get props => [];
}

enum LoadStatus { initial, loading, loaded, error }

mixin LoadableState on BaseState {
  LoadStatus get status;
  
  bool get isLoading => status == LoadStatus.loading;
  bool get isLoaded => status == LoadStatus.loaded;
  bool get isError => status == LoadStatus.error;
  bool get isInitial => status == LoadStatus.initial;
}
