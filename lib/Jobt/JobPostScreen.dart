import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:freelance_connect_fyp/Jobt/Job_Model.dart';
import 'package:freelance_connect_fyp/Jobt/job_view.dart';
import 'package:freelance_connect_fyp/features/chat/Ai_Chatboat/Ai_Api.dart';
import 'package:freelance_connect_fyp/utils/constants/colors.dart';


class JobPostScreen extends StatefulWidget {
  const JobPostScreen({super.key});

  @override
  State<JobPostScreen> createState() => _JobPostScreenState();
}

class _JobPostScreenState extends State<JobPostScreen> {
  final _formKey = GlobalKey<FormState>();

  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? '';

  final titleController = TextEditingController();
  final companyController = TextEditingController();
  final categoryController = TextEditingController();
  final descriptionController = TextEditingController();
  final responsibilitiesController = TextEditingController();
  final skillsController = TextEditingController();
  final educationController = TextEditingController();
  final salaryMinController = TextEditingController();
  final salaryMaxController = TextEditingController();
  final locationController = TextEditingController();
  final recruiterController = TextEditingController();
  final emailController = TextEditingController();
  final contactController = TextEditingController();

  String jobType = 'Full-time';
  String experienceLevel = 'Entry';
  DateTime? deadline;

  bool _isGenerating = false;
  bool _isDescriptionLoading = false;
  bool _showAiButton = false;

  @override
  void initState() {
    super.initState();
    descriptionController.addListener(() {
      setState(() {
        _showAiButton = descriptionController.text.length > 100;
      });
    });
  }

  @override
  void dispose() {
    titleController.dispose();
    companyController.dispose();
    categoryController.dispose();
    descriptionController.dispose();
    responsibilitiesController.dispose();
    skillsController.dispose();
    educationController.dispose();
    salaryMinController.dispose();
    salaryMaxController.dispose();
    locationController.dispose();
    recruiterController.dispose();
    emailController.dispose();
    contactController.dispose();
    super.dispose();
  }

  // ================= AI GENERATION =================
  void _generateJobWithAI() async {
    setState(() => _isGenerating = true);

    String details = """
Job Title: ${titleController.text}
Company: ${companyController.text}
Category: ${categoryController.text}
Responsibilities: ${responsibilitiesController.text}
Skills: ${skillsController.text}
Experience Level: $experienceLevel
Description: ${descriptionController.text}
Job Type: $jobType
Education: ${educationController.text}
Salary Range: ${salaryMinController.text} - ${salaryMaxController.text}
""";

    try {
      String aiReply = await job_details(details);

      if (mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AiJobPreviewScreen(jobText: aiReply),
          ),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("AI response failed")),
        );
      }
    } finally {
      if (mounted) setState(() => _isGenerating = false);
    }
  }

  // ================= SUBMIT JOB =================
  Future<void> _submitJob() async {
    if (_formKey.currentState!.validate() && deadline != null) {
      final job = JobModel(
        id: '',
        title: titleController.text,
        companyName: companyController.text,
        jobType: jobType,
        category: categoryController.text,
        description: descriptionController.text,
        responsibilities: responsibilitiesController.text,
        requiredSkills: skillsController.text,
        experienceLevel: experienceLevel,
        education: educationController.text,
        minSalary: salaryMinController.text,
        maxSalary: salaryMaxController.text,
        location: locationController.text,
        deadline: deadline!,
        recruiterName: recruiterController.text,
        contactEmail: emailController.text,
        contactNumber: contactController.text,
        postedDate: DateTime.now(),
      );

      await FirebaseFirestore.instance
          .collection('user')
          .doc(currentUserId)
          .collection('jobs')
          .add(job.toMap());

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Job Posted Successfully!')),
        );

        _formKey.currentState!.reset();
        setState(() => deadline = null);
      }
    } else if (deadline == null) {
       ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select a deadline')),
        );
    }
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Post a Job'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Job Details",
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 12),
              _buildTextField(titleController, "Job Title", true),
              _buildTextField(companyController, "Company Name", true),
              _buildTextField(categoryController, "Job Category", true),

              DropdownButtonFormField<String>(
                // ignore: deprecated_member_use
                value: jobType,
                decoration: const InputDecoration(
                  labelText: "Job Type",
                ),
                items: ['Full-time', 'Part-time', 'Contract', 'Remote']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e, style: Theme.of(context).textTheme.bodyMedium)))
                    .toList(),
                onChanged: (val) => setState(() => jobType = val!),
              ),
              const SizedBox(height: 12),

              DropdownButtonFormField<String>(
                // ignore: deprecated_member_use
                value: experienceLevel,
                decoration: const InputDecoration(
                  labelText: "Experience Level",
                ),
                items: ['Entry', 'Mid', 'Senior']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e, style: Theme.of(context).textTheme.bodyMedium)))
                    .toList(),
                onChanged: (val) => setState(() => experienceLevel = val!),
              ),
              const SizedBox(height: 12),

              _buildMultiline(responsibilitiesController, "Responsibilities", true),
              _buildTextField(skillsController, "Required Skills", true),
              _buildMultiline(
                descriptionController, 
                "Job Description", 
                true,
                showAiOption: _showAiButton,
                isLoading: _isDescriptionLoading,
                onAiPressed: () {
                   setState(() {
                     _isDescriptionLoading = true;
                   });
                   // Simulate a delay "for now" or call AI
                   Future.delayed(const Duration(seconds: 10), () {
                     if(mounted) {
                       setState(() {
                         _isDescriptionLoading = false;
                       });
                     }
                   });
                },
              ),

              _buildTextField(educationController, "Education", true),

              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      salaryMinController,
                      "Min Salary",
                      true,
                      type: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildTextField(
                      salaryMaxController,
                      "Max Salary",
                      true,
                      type: TextInputType.number,
                    ),
                  ),
                ],
              ),

              _buildTextField(locationController, "Job Location", true),
              _buildTextField(recruiterController, "Recruiter Name", true),
              _buildTextField(emailController, "Contact Email", true,
                  type: TextInputType.emailAddress,),
              _buildTextField(contactController, "Contact Number", true,
                  type: TextInputType.phone,),

              InkWell(
                onTap: () async {
                  DateTime? picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2035),
                  );
                  if (picked != null) setState(() => deadline = picked);
                },
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: "Application Deadline",
                  ),
                  child: Text(
                    deadline == null
                        ? "Select Deadline"
                        : deadline!.toString().split(' ')[0],
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitJob,
                  child: const Text("Submit Job Post"),
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isGenerating ? null : _generateJobWithAI,
                  child: _isGenerating
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(color: TColors.white, strokeWidth: 2),
                        )
                      : const Text("Description with AI"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, bool required,
      {TextInputType type = TextInputType.text,}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: type,
        validator: required
            ? (v) => v == null || v.isEmpty ? 'Please enter $label' : null
            : null,
        style: Theme.of(context).textTheme.bodyMedium,
        decoration: InputDecoration(
          labelText: label,
        ),
      ),
    );
  }

  Widget _buildMultiline(
    TextEditingController controller,
    String label,
    bool required, {
    bool showAiOption = false,
    bool isLoading = false,
    VoidCallback? onAiPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        maxLines: 4,
        validator: required
            ? (v) => v == null || v.isEmpty ? 'Please enter $label' : null
            : null,
        style: Theme.of(context).textTheme.bodyMedium,
        decoration: InputDecoration(
          labelText: label,
          suffixIcon: showAiOption
              ? Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: isLoading
                      ? const UnconstrainedBox(
                          child: SizedBox(
                            width: 12,
                            height: 12,
                            child: CircularProgressIndicator(strokeWidth: 2, color: TColors.green),
                          ),
                        )
                      : IconButton(
                          onPressed: onAiPressed,
                          icon: const Icon(Icons.auto_awesome, color: TColors.green),
                          tooltip: "Generate with AI",
                        ),
                )
              : null,
        ),
      ),
    );
  }
}
