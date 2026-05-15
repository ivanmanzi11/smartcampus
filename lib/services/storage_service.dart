import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/user.dart';

import '../models/assignment.dart';

import '../models/submission.dart';

class StorageService {

  /// SAVE USER DATA
  static Future<void> saveUser(
      AppUser user,
      ) async {

    final prefs =
    await SharedPreferences
        .getInstance();

    Map<String, dynamic> userMap = {

      "fullName":
      user.fullName,

      "regNumber":
      user.regNumber,

      "password":
      user.password,

      "role":
      user.role,

      "email":
      user.email,

      "phoneNumber":
      user.phoneNumber,

      "profileImage":
      user.profileImage,
    };

    String encodedUser =
    jsonEncode(userMap);

    await prefs.setString(
      user.regNumber,
      encodedUser,
    );
  }

  /// LOAD USER DATA
  static Future<AppUser?>
  loadUser(String regNumber) async {

    final prefs =
    await SharedPreferences
        .getInstance();

    String? userData =
    prefs.getString(regNumber);

    if (userData == null) {
      return null;
    }

    Map<String, dynamic> userMap =
    jsonDecode(userData);

    return AppUser(

      fullName:
      userMap["fullName"],

      regNumber:
      userMap["regNumber"],

      password:
      userMap["password"],

      role:
      userMap["role"],

      email:
      userMap["email"],

      phoneNumber:
      userMap["phoneNumber"],

      profileImage:
      userMap["profileImage"],
    );
  }

  /// SAVE DARK MODE
  static Future<void>
  saveDarkMode(bool value) async {

    final prefs =
    await SharedPreferences
        .getInstance();

    await prefs.setBool(
      "darkMode",
      value,
    );
  }

  /// LOAD DARK MODE
  static Future<bool>
  loadDarkMode() async {

    final prefs =
    await SharedPreferences
        .getInstance();

    return prefs.getBool(
        "darkMode") ??
        false;
  }

  /// SAVE ALL USERS
  static Future<void>
  saveUsers(
      List<AppUser> users,
      ) async {

    final prefs =
    await SharedPreferences
        .getInstance();

    List<String> encodedUsers =
    users.map((user) {

      return jsonEncode({

        "fullName":
        user.fullName,

        "regNumber":
        user.regNumber,

        "password":
        user.password,

        "role":
        user.role,

        "email":
        user.email,

        "phoneNumber":
        user.phoneNumber,

        "profileImage":
        user.profileImage,
      });

    }).toList();

    await prefs.setStringList(
      "users",
      encodedUsers,
    );
  }

  /// LOAD ALL USERS
  static Future<List<AppUser>>
  loadUsers() async {

    final prefs =
    await SharedPreferences
        .getInstance();

    List<String>? encodedUsers =
    prefs.getStringList("users");

    if (encodedUsers == null) {
      return [];
    }

    return encodedUsers.map((userString) {

      Map<String, dynamic>
      userMap =
      jsonDecode(userString);

      return AppUser(

        fullName:
        userMap["fullName"],

        regNumber:
        userMap["regNumber"],

        password:
        userMap["password"],

        role:
        userMap["role"],

        email:
        userMap["email"],

        phoneNumber:
        userMap["phoneNumber"],

        profileImage:
        userMap["profileImage"],
      );

    }).toList();
  }

    /// SAVE ASSIGNMENTS
  static Future<void>
  saveAssignments(
      List<Assignment>
      assignments,
      ) async {

    final prefs =
    await SharedPreferences
        .getInstance();

    List<String>
    encodedAssignments =

    assignments.map((assignment) {

      return jsonEncode(
          assignment.toJson());

    }).toList();

    await prefs.setStringList(
      "assignments",
      encodedAssignments,
    );
  }

  /// LOAD ASSIGNMENTS
  static Future<List<Assignment>>
  loadAssignments() async {

    final prefs =
    await SharedPreferences
        .getInstance();

    List<String>?
    encodedAssignments =

    prefs.getStringList(
        "assignments");

    if (encodedAssignments ==
        null) {

      return [];
    }

    return encodedAssignments
        .map((assignmentString) {

      return Assignment.fromJson(
        jsonDecode(
            assignmentString),
      );

    }).toList();
  }

  /// SAVE SUBMISSIONS
  static Future<void>
  saveSubmissions(
      List<Submission>
      submissions,
      ) async {

    final prefs =
    await SharedPreferences
        .getInstance();

    List<String>
    encodedSubmissions =

    submissions.map((submission) {

      return jsonEncode(
          submission.toJson());

    }).toList();

    await prefs.setStringList(
      "submissions",
      encodedSubmissions,
    );
  }

  /// LOAD SUBMISSIONS
  static Future<List<Submission>>
  loadSubmissions() async {

    final prefs =
    await SharedPreferences
        .getInstance();

    List<String>?
    encodedSubmissions =

    prefs.getStringList(
        "submissions");

    if (encodedSubmissions ==
        null) {

      return [];
    }

    return encodedSubmissions
        .map((submissionString) {

      return Submission.fromJson(
        jsonDecode(
            submissionString),
      );

    }).toList();
  }
}