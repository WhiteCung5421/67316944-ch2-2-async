Future<Map<String, dynamic>> fetchProfile(int userId) async {
  await Future.delayed(Duration(seconds: 2));

  if (userId <= 0) {
    throw Exception("Invalid user ID");
  }

  return {"id": userId, "name": "Hong", "age": 20, "gender": "male"};
}

Future<void> main() async {
  try {
    var profile = await fetchProfile(67316944);

    print("Profile Information");
    print("ID: ${profile["id"]}");
    print("Name: ${profile["name"]}");
    print("Age: ${profile["age"]}");
    print("Gender: ${profile["gender"]}");
  } catch (e) {
    print("Error: $e");
  } finally {
    print("---End Task---");
  }
}
