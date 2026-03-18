import 'package:flutter/material.dart';
import '../../../data/models/petshop_profile_model.dart';
import '../../../data/repositories/profile_repository.dart';

class SettingsProvider extends ChangeNotifier {
  final ProfileRepository _repository = ProfileRepository();

  PetshopProfileModel? _profile;
  bool _isLoading = false;

  PetshopProfileModel? get profile => _profile;
  bool get isLoading => _isLoading;

  Future<void> loadProfile() async {
    _isLoading = true;
    notifyListeners();

    _profile = await _repository.getProfile();

    _isLoading = false;
    notifyListeners();
  }

  Future<void> updateName(String name) async {
    if (_profile == null) return;
    _profile = _profile!.copyWith(name: name);
    await _repository.updateProfile(_profile!);
    notifyListeners();
  }

  Future<void> updateCnpj(String cnpj) async {
    if (_profile == null) return;
    _profile = _profile!.copyWith(cnpj: cnpj);
    await _repository.updateProfile(_profile!);
    notifyListeners();
  }

  Future<void> updateAddress(String address) async {
    if (_profile == null) return;
    _profile = _profile!.copyWith(address: address);
    await _repository.updateProfile(_profile!);
    notifyListeners();
  }

  Future<void> updatePhone(String phone) async {
    if (_profile == null) return;
    _profile = _profile!.copyWith(phone: phone);
    await _repository.updateProfile(_profile!);
    notifyListeners();
  }

  Future<void> updateFiscalDay(int day) async {
    if (_profile == null) return;
    _profile = _profile!.copyWith(fiscalDay: day);
    await _repository.updateProfile(_profile!);
    notifyListeners();
  }

  Future<void> toggleNotifications() async {
    if (_profile == null) return;
    _profile = _profile!.copyWith(
      notificationsEnabled: !_profile!.notificationsEnabled,
    );
    await _repository.updateProfile(_profile!);
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    if (_profile == null) return;
    _profile = _profile!.copyWith(darkTheme: !_profile!.darkTheme);
    await _repository.updateProfile(_profile!);
    notifyListeners();
  }
}
