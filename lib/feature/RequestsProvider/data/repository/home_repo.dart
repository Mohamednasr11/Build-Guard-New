import '../model/request_model.dart';

abstract class HomeRepo {
  Future<List<RequestModel>> fetchRequests();
}
