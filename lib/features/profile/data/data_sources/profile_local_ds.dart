import 'dart:convert';
import '../ models/profile_model.dart';
import '../../../../core/cache/cache_helper.dart';


class ProfileLocalDataSource {
  final CacheHelper _cacheHelper;

  ProfileLocalDataSource(this._cacheHelper);

  static const String _profileKey = 'cached_profile';

  // Save profile to cache
  Future<void> cacheProfile(ProfileModel profile) async {
    final profileJson = json.encode(profile.toJson());
    await CacheHelper.saveData(key: _profileKey, value: profileJson);
  }

  // Get cached profile
  ProfileModel? getCachedProfile() {
    final profileJson = CacheHelper.getData(key: _profileKey);
    if (profileJson != null) {
      return ProfileModel.fromJson(json.decode(profileJson));
    }
    return null;
  }

  // Clear cached profile
  Future<void> clearCachedProfile() async {
    await CacheHelper.removeData(key: _profileKey);
  }
}