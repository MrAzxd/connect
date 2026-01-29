import 'package:http/http.dart' as http;
import 'dart:convert';


final String url = 'http://192.168.100.36:5000/chat';


 Future<String> sendToApi(String userMessage) async {
    try {
      var response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'message': userMessage}),
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        return data['reply'] ?? "No response from model";
      } else {
        return "Error: ${response.statusCode}";
      }
    } catch (e) {
      return "Error connecting to server";
    }
  }


Future<String> job_details(String details) async {
  try {
    final response = await http.post(
      Uri.parse("http://127.0.0.1:5000/job/generate"),   // YOUR API URL
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"details": details}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["job_post"];   // Python se yahi key return hogi
    } else {
      return "Error: Failed to generate job post.";
    }
  } catch (e) {
    return "Error: ${e.toString()}";
  }
}
