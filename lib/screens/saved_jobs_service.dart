
import 'package:flutter/material.dart';

import '../models/job_model.dart';
import '../services/saved_jobs_service.dart';
import 'job_details_screen.dart';

class SavedJobsScreen extends StatefulWidget {
  const SavedJobsScreen({super.key});

  @override
  State<SavedJobsScreen> createState() => _SavedJobsScreenState();
}

class _SavedJobsScreenState extends State<SavedJobsScreen> {
  final SavedJobsService _savedJobsService = SavedJobsService();

  late Future<List<JobModel>> _savedJobsFuture;

  @override
  void initState() {
    super.initState();
    _loadJobs();
  }

  void _loadJobs() {
    _savedJobsFuture = _savedJobsService.getSavedJobs();
  }

  Future<void> _removeJob(int id) async {
    await _savedJobsService.removeJob(id);

    if (!mounted) return;

    setState(_loadJobs);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Job removed from saved jobs'),
      ),
    );
  }

  Future<void> _refreshJobs() async {
    setState(_loadJobs);
    await _savedJobsFuture;
  }

  @override
  Widget build(BuildContext context) {
    const purple = Color(0xFF7655D9);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F7FC),
      appBar: AppBar(
        title: const Text(
          'Saved Jobs',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: FutureBuilder<List<JobModel>>(
        future: _savedJobsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: purple),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text('Could not load saved jobs.'),
            );
          }

          final jobs = snapshot.data ?? [];

          if (jobs.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.bookmark_border,
                      size: 75,
                      color: Colors.grey.shade400,
                    ),
                    const SizedBox(height: 15),
                    const Text(
                      'No Saved Jobs Yet!',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Bookmark jobs from Home Page to see them here.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
            );
          }

          return RefreshIndicator(
            color: purple,
            onRefresh: _refreshJobs,
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: jobs.length,
              itemBuilder: (context, index) {
                final job = jobs[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 14),
                  color: Colors.white,
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => JobDetailsScreen(job: job),
                        ),
                      );
                    },
                    leading: SizedBox(
                      width: 48,
                      height: 48,
                      child: job.companyLogo.isNotEmpty
                          ? Image.network(
                              job.companyLogo,
                              fit: BoxFit.contain,
                              errorBuilder: (_, __, ___) =>
                                  const Icon(Icons.business),
                            )
                          : const Icon(Icons.business),
                    ),
                    title: Text(
                      job.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        '${job.companyName}\n${job.location}\n${job.salary}',
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    trailing: IconButton(
                      tooltip: 'Remove saved job',
                      onPressed: () => _removeJob(job.id),
                      icon: const Icon(
                        Icons.bookmark,
                        color: purple,
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
