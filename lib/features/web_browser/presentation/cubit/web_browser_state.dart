import 'package:equatable/equatable.dart';

abstract class WebBrowserState extends Equatable {
  const WebBrowserState();

  @override
  List<Object> get props => [];
}

class WebBrowserInitial extends WebBrowserState {}

class WebBrowserLoading extends WebBrowserState {
  final int progress;

  const WebBrowserLoading({required this.progress});

  @override
  List<Object> get props => [progress];
}

class WebBrowserLoaded extends WebBrowserState {}

class WebBrowserError extends WebBrowserState {
  final String message;

  const WebBrowserError({required this.message});

  @override
  List<Object> get props => [message];
}

