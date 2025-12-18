// Extensions úteis para o projeto

extension ResultExtension<T> on Result<T> {
  bool get isSuccess => this is Success<T>;
  bool get isError => this is Error<T>;
  
  T? get dataOrNull {
    if (this is Success<T>) {
      return (this as Success<T>).data;
    }
    return null;
  }
  
  Failure? get failureOrNull {
    if (this is Error<T>) {
      return (this as Error<T>).failure;
    }
    return null;
  }
}

