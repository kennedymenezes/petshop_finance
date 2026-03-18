import '../database/database_helper.dart';
import '../database/database_constants.dart';
import '../models/petshop_profile_model.dart';

class ProfileRepository {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<PetshopProfileModel> getProfile() async {
    final db = await _dbHelper.database;
    final results = await db.query(
      DatabaseConstants.tableProfile,
      where: '${DatabaseConstants.colProfileId} = ?',
      whereArgs: [1],
    );

    if (results.isNotEmpty) {
      return PetshopProfileModel.fromMap(results.first);
    }

    return PetshopProfileModel(name: 'Meu Pet Shop');
  }

  Future<void> updateProfile(PetshopProfileModel profile) async {
    final db = await _dbHelper.database;
    await db.update(
      DatabaseConstants.tableProfile,
      profile.toMap(),
      where: '${DatabaseConstants.colProfileId} = ?',
      whereArgs: [profile.id],
    );
  }
}
