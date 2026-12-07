
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/job_model.dart';

class SavedJobsService {
  static const String _savedJobsKey = 'saved_jobs';

  Future<List<JobModel>> getSavedJobs() async {
    final prefs = await SharedPreferences.getInstance();
    final savedData = prefs.getStringList(_savedJobsKey) ?? [];

    return savedData.map((item) {
      final json = jsonDecode(item) as Map<String, dynamic>;
      return JobModel.fromJson(json);
    }).toList();
  }

  Future<void> saveJob(JobModel job) async {
    final prefs = await SharedPreferences.getInstance();
    final jobs = await getSavedJobs();

    if (jobs.any((item) => item.id == job.id)) {
      return;
    }

    jobs.add(job);

    final savedData = jobs
        .map((item) => jsonEncode(item.toJson()))
        .toList();

    await prefs.setStringList(_savedJobsKey, savedData);
  }

  Future<void> removeJob(int jobId) async {
    final prefs = await SharedPreferences.getInstance();
    final jobs = await getSavedJobs();

    jobs.removeWhere((job) => job.id == jobId);

    final savedData = jobs
        .map((item) => jsonEncode(item.toJson()))
        .toList();

    await prefs.setStringList(_savedJobsKey, savedData);
  }

  Future<bool> isJobSaved(int jobId) async {
    final jobs = await getSavedJobs();
    return jobs.any((job) => job.id == jobId);
  }
}
