import '../model/request_model.dart';
import 'home_repo.dart';

class HomeRepoImpl implements HomeRepo {
  @override
  Future<List<RequestModel>> fetchRequests() async {
    await Future.delayed(const Duration(milliseconds: 400));

    return const [
      RequestModel(
        id: '1',
        name: 'Helal Ghanem',
        jobTitle: 'Structural Integrity',
        status: 'Pending',
        date: '29/01/2026',
        time: '10:00 AM',
        location: '25 El-Galaa st, Mansoura',
        image: 'https://via.placeholder.com/150',
      ),
      RequestModel(
        id: '2',
        name: 'Ahmad Ali',
        jobTitle: 'Civil Engineer',
        status: 'Confirmed',
        date: '29/01/2026',
        time: '10:00 AM',
        location: '25 El-Galaa st, Mansoura',
        image: 'https://via.placeholder.com/150',
      ),
      RequestModel(
        id: '3',
        name: 'Mohamed Nabil',
        jobTitle: 'Site Inspector',
        status: 'Cancelled',
        date: '30/01/2026',
        time: '11:30 AM',
        location: '15 El-Galaa st, Mansoura',
        image: 'https://via.placeholder.com/150',
      ),
    ];
  }
}
