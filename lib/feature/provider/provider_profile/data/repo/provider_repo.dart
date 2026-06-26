import 'package:build_guard/feature/provider/provider_profile/database/provider_database.dart';
import 'package:build_guard/feature/provider/provider_profile/data/model/provider_entity.dart';

class ProviderRepo {
  final DatabaseHelper _databaseHelper;

  ProviderRepo(this._databaseHelper);

  // جلب جميع المهندسين
  Future<List<ProviderEntity>> getAllProviders() async {
    final maps = await _databaseHelper.getProviders();
    return maps.map((map) => ProviderEntity.fromMap(map)).toList();
  }

  // جلب مهندس بمعرف
  Future<ProviderEntity?> getProviderById(int id) async {
    final map = await _databaseHelper.getProviderById(id);
    return map != null ? ProviderEntity.fromMap(map) : null;
  }

  // جلب مهندس ببريد
  Future<ProviderEntity?> getProviderByEmail(String email) async {
    final map = await _databaseHelper.getProviderByEmail(email);
    return map != null ? ProviderEntity.fromMap(map) : null;
  }

  // إضافة مهندس جديد
  Future<int> addProvider(ProviderEntity provider) async {
    return await _databaseHelper.insertProviders(provider.toMap());
  }

  // تعديل مهندس
  Future<int> updateProvider(ProviderEntity provider) async {
    if (provider.id == null) {
      throw Exception('Provider ID is required for update');
    }
    return await _databaseHelper.updateProviders(provider.toMap());
  }

  // تعديل مهندس ببريد (للمستخدم الحالي)
  Future<int> updateProviderByEmail(ProviderEntity provider, String email) async {
    return await _databaseHelper.updateProviderByEmail(provider.toMap(), email);
  }

  // حذف مهندس
  Future<int> deleteProvider(int id) async {
    return await _databaseHelper.deleteProviders(id);
  }
}
