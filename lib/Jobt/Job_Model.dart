class JobModel {
  final String id;
  final String title;
  final String companyName;
  final String jobType;
  final String category;
  final String description;
  final String responsibilities;
  final String requiredSkills;
  final String experienceLevel;
  final String education;
  final String minSalary;
  final String maxSalary;
  final String location;
  final DateTime deadline;
  final String recruiterName;
  final String contactEmail;
  final String contactNumber;
  final DateTime postedDate;

  JobModel({
    required this.id,
    required this.title,
    required this.companyName,
    required this.jobType,
    required this.category,
    required this.description,
    required this.responsibilities,
    required this.requiredSkills,
    required this.experienceLevel,
    required this.education,
    required this.minSalary,
    required this.maxSalary,
    required this.location,
    required this.deadline,
    required this.recruiterName,
    required this.contactEmail,
    required this.contactNumber,
    required this.postedDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'companyName': companyName,
      'jobType': jobType,
      'category': category,
      'description': description,
      'responsibilities': responsibilities,
      'requiredSkills': requiredSkills,
      'experienceLevel': experienceLevel,
      'education': education,
      'minSalary': minSalary,
      'maxSalary': maxSalary,
      'location': location,
      'deadline': deadline.toIso8601String(),
      'recruiterName': recruiterName,
      'contactEmail': contactEmail,
      'contactNumber': contactNumber,
      'postedDate': postedDate.toIso8601String(),
    };
  }

  factory JobModel.fromMap(Map<String, dynamic> map, String id) {
    return JobModel(
      id: id,
      title: map['title'] ?? '',
      companyName: map['companyName'] ?? '',
      jobType: map['jobType'] ?? '',
      category: map['category'] ?? '',
      description: map['description'] ?? '',
      responsibilities: map['responsibilities'] ?? '',
      requiredSkills: map['requiredSkills'] ?? '',
      experienceLevel: map['experienceLevel'] ?? '',
      education: map['education'] ?? '',
      minSalary: map['minSalary'] ?? '',
      maxSalary: map['maxSalary'] ?? '',
      location: map['location'] ?? '',
      deadline: DateTime.parse(map['deadline']),
      recruiterName: map['recruiterName'] ?? '',
      contactEmail: map['contactEmail'] ?? '',
      contactNumber: map['contactNumber'] ?? '',
      postedDate: DateTime.parse(map['postedDate']),
    );
  }
}
