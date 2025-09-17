class AppExceptions implements Exception {
  final _message, _prefix;

  AppExceptions([this._message, this._prefix]);

  @override
  String toString() {
    return '$_message ${_prefix ?? ''}';
  }
}

class NoInternetException extends AppExceptions {
  NoInternetException()
      : super('Please check your internet connection');
}

class UnAuthorisedException extends AppExceptions {
  UnAuthorisedException()
      : super('Unauthorised! please contact admin');
}

class RequestTimeOutException extends AppExceptions {
  RequestTimeOutException()
      : super('Oops! Request timed out');
}

class FetchDataException extends AppExceptions {
  FetchDataException()
      : super('Oops! Error while fetching data from server');
}
