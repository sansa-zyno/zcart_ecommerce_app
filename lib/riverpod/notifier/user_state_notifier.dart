import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:zcart/data/interface/i_user_repository.dart';
import 'package:zcart/data/models/user/user_model.dart';
import 'package:zcart/data/network/network_exception.dart';
import 'package:zcart/helper/constants.dart';
import 'package:zcart/riverpod/state/user_state.dart';
import 'package:zcart/translations/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';

class UserNotifier extends StateNotifier<UserState> {
  final IUserRepository _iUserRepository;

  UserNotifier(this._iUserRepository) : super(const UserInitialState());

  Future<void> login(String username, String password) async {
    User user = User(
      id: 1,
      name: "John Doe",
      avatar: "assets/images/male.png",
      email: "johndoe@gmail.com",
      sex: 'male',
      dob: '12/15/2013',
    );
    try {
      state = const UserLoadingState();
      //final user = await _iUserRepository.logIn(username, password);
      state = UserLoadedState(user);
      setValue(loggedIn, true);
    } on NetworkException {
      state = UserErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }

  /*Future<void> loginUsingPhone(String username, String password) async {
    try {
      state = const UserLoadingState();
      final user = await _iUserRepository.logIn(username, password);
      state = UserLoadedState(user);
    } on NetworkException {
      state = UserErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }*/

  /* Future<void> otpLogin(String phone) async {
    try {
      state = const UserLoadingState();
      await _iUserRepository.otpLogin(phoneNumber: phone);
      state = const OtpLoginSuccessState();
    } on NetworkException {
      state = UserErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }*/

  /*Future<void> otpVerify(String phone, String code) async {
    try {
      state = const UserLoadingState();
      final user =await _iUserRepository.otpVerify(phoneNumber: phone, code: code);
      state = OtpVerificationSuccessState(user);
    } on NetworkException {
      state = UserErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }*/

  /*Future<void> loginUsingGoogle(String accessToken) async {
    try {
      state = const UserLoadingState();
      final user = await _iUserRepository.logInUsingGoogle(accessToken);
      state = UserLoadedState(user);
    } on NetworkException {
      state = UserErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }*/

  /*Future<void> loginUsingFacebook(String accessToken) async {
    try {
      state = const UserLoadingState();
      final user = await _iUserRepository.logInUsingFacebook(accessToken);
      state = UserLoadedState(user);
    } on NetworkException {
      state = UserErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }*/

  /* Future<void> loginUsingApple(String accessToken) async {
    try {
      state = const UserLoadingState();
      final user = await _iUserRepository.logInUsingApple(accessToken);
      state = UserLoadedState(user);
    } on NetworkException {
      state = UserErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }*/

  Future<void> register(String name, email, password, String phone, bool agreeToTermsAndCondition, acceptMarkeing) async {
    User user = User(
      id: 1,
      name: "John Doe",
      avatar: "assets/images/male.png",
      email: "johndoe@gmail.com",
      sex: 'male',
      dob: '12/15/2013',
    );
    try {
      state = const UserLoadingState();
      /*if (phone.length > 3) {
        await _iUserRepository.register(name, email, password, phone,agreeToTermsAndCondition, acceptMarkeing);
         state = const OtpLoginSuccessState();
      } else {
        final user = await _iUserRepository.register(name, email, password,phone, agreeToTermsAndCondition, acceptMarkeing);
        state = UserLoadedState(user);
      }*/
      setValue(loggedIn, true);
      state = UserLoadedState(user);
    } on NetworkException {
      state = UserErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }

  Future<void> logout() async {
    try {
      await _iUserRepository.logout();
    } on NetworkException {
      state = UserErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }

  Future<void> deleteAccount() async {
    try {
      await _iUserRepository.deleteAccount();
    } on NetworkException {
      state = UserErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }

  Future<void> getUserInfo() async {
    try {
      User user = User(
        id: 1,
        name: "John Doe",
        avatar: "assets/images/male.png",
        email: "johndoe@gmail.com",
        sex: 'male',
        dob: '12/15/2013',
      );
      state = const UserLoadingState();
      //final user = await _iUserRepository.fetchUserInfo();
      state = UserLoadedState(user);
    } on NetworkException {
      state = UserErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }

  Future<void> updateUserInfo(String fullName, String nickName, String bio, String email, dynamic dob) async {
    try {
      await _iUserRepository.updateBasicInfo(fullName: fullName, nickName: nickName, bio: bio, email: email, dob: dob);
    } on NetworkException {
      // state = UserErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }

  Future<void> updatePassword(String oldPassword, String newPassword, String confirmPassword) async {
    try {
      await _iUserRepository.updatePassword(oldPassword, newPassword, confirmPassword);
    } on NetworkException {
      // state = UserErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }

  Future<void> forgotPassword(String email) async {
    try {
      await _iUserRepository.forgotPassword(email);
    } on NetworkException {
      state = UserErrorState(LocaleKeys.something_went_wrong.tr());
    }
  }
}
