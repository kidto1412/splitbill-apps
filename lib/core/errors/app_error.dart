import 'package:equatable/equatable.dart';

abstract class AppError extends Equatable {
  final String message;
  const AppError(this.message);

  @override
  List<Object> get props => [message];
}

class ServerError extends AppError {
  const ServerError(String message) : super(message);
}

class NetworkError extends AppError {
  const NetworkError(String message) : super(message);
}

class UnauthorizedError extends AppError {
  const UnauthorizedError() : super('Unauthorized');
}

class ValidationError extends AppError {
  const ValidationError(String message) : super(message);
}