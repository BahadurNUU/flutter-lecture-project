import 'dart:async';
import '../model/profile_model.dart';

class ProfileService {
  Profile _profile = Profile(
    name: "John Doe",
    bio: "Mobile Developer | Flutter Enthusiast",
    avatarUrl: "https://i.pravatar.cc/150?img=3",
  );

  Future<Profile> fetchProfile() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return _profile;
  }

  Future<Profile> updateProfile(Profile newProfile) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _profile = newProfile;
    return _profile;
  }
}
