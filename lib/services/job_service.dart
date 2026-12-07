
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/job_model.dart';

class JobService {
  static const String baseUrl =
      'https://remotive.com/api/remote-jobs';

  Future<List<JobModel>> fetchJobs({String search = ''}) async {
    final uri = Uri.parse(baseUrl).replace(
      queryParameters: search.trim().isEmpty
          ? null
          : {'search': search.trim()},
    );

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List<dynamic> jobs = data['jobs'] ?? [];

      return jobs
          .map((job) => JobModel.fromJson(
                Map<String, dynamic>.from(job),
              ))
          .toList();
    } else {
      throw Exception(
        'Failed to load jobs. Status: ${response.statusCode}',
      );
    }
  }
}
