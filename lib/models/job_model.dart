
class JobModel {
  final int id;
  final String title;
  final String companyName;
  final String location;
  final String jobType;
  final String salary;
  final String description;
  final String url;
  final String companyLogo;

  JobModel({
    required this.id,
    required this.title,
    required this.companyName,
    required this.location,
    required this.jobType,
    required this.salary,
    required this.description,
    required this.url,
    required this.companyLogo,
  });

  factory JobModel.fromJson(Map<String, dynamic> json) {
    return JobModel(
      id: int.tryParse(json['id'].toString()) ?? 0,
      title: json['title']?.toString() ?? '',
      companyName: json['company_name']?.toString() ?? '',
      location: json['candidate_required_location']?.toString() ?? '',
      jobType: json['job_type']?.toString() ?? '',
      salary: json['salary']?.toString() ?? 'Not specified',
      description: json['description']?.toString() ?? '',
      url: json['url']?.toString() ?? '',
      companyLogo: json['company_logo']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'company_name': companyName,
      'candidate_required_location': location,
      'job_type': jobType,
      'salary': salary,
      'description': description,
      'url': url,
      'company_logo': companyLogo,
    };
  }
}
