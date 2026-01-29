import 'package:flutter/material.dart';
import 'package:freelance_connect_fyp/Jobt/Job_Model.dart';

class JobDetailScreen extends StatelessWidget {
  final JobModel job;

  const JobDetailScreen({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Job Details'),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
        elevation: 0,
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Saved to favorites')),
                    );
                  },
                  icon: const Icon(Icons.bookmark_border),
                  label: const Text('Save'),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.grey.shade300),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    foregroundColor: Colors.deepPurple,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: ElevatedButton.icon(
                  onPressed: () {
                    // placeholder for apply flow
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Application submitted!')),
                    );
                  },
                  icon: const Icon(Icons.send),
                  label: const Text('Apply Now'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade50,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              child: Column(
                children: [
                  Container(
                    width: 88,
                    height: 88,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.deepPurple.withOpacity(0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        job.companyName.isNotEmpty
                            ? job.companyName[0].toUpperCase()
                            : 'C',
                        style: TextStyle(
                          fontSize: 40,
                          color: Colors.deepPurple.shade700,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    job.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    job.companyName,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16, color: Colors.black87),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _buildSmallChip(
                        job.jobType,
                        color: Colors.white,
                        textColor: Colors.deepPurple,
                      ),
                      if (job.location.isNotEmpty)
                        _buildSmallChip(
                          job.location,
                          color: Colors.white,
                          textColor: Colors.black87,
                        ),
                      if (job.minSalary.isNotEmpty || job.maxSalary.isNotEmpty)
                        _buildSmallChip(
                          '${job.minSalary}-${job.maxSalary}',
                          color: Colors.white,
                          textColor: Colors.black87,
                        ),
                    ],
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Quick Info
                  _buildQuickInfo(),

                  const SizedBox(height: 24),

                  // Overview
                  _buildInfoCard(
                    title: 'Overview',
                    icon: Icons.info_outline,
                    children: [
                      _infoRow('Category', job.category),
                      _infoRow('Experience', job.experienceLevel),
                      _infoRow('Posted', _getTimeAgo(job.postedDate)),
                      _infoRow('Deadline', _formatDate(job.deadline)),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Description
                  _buildInfoCard(
                    title: 'Job Description',
                    icon: Icons.description_outlined,
                    children: [
                      Text(
                        job.description,
                        style: const TextStyle(
                          fontSize: 15,
                          height: 1.5,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Responsibilities
            _buildInfoCard(
              title: 'Key Responsibilities',
              icon: Icons.assignment_outlined,
              children: [
                Text(
                  job.responsibilities,
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.5,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Skills
            _buildInfoCard(
              title: 'Required Skills',
              icon: Icons.psychology_outlined,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: job.requiredSkills
                      .split(',')
                      .map((s) => s.trim())
                      .where((s) => s.isNotEmpty)
                      .map(
                        (skill) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.deepPurple.shade50,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            skill,
                            style: TextStyle(
                              color: Colors.deepPurple.shade700,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Requirements
            _buildInfoCard(
              title: 'Requirements',
              icon: Icons.school_outlined,
              children: [
                _infoRow('Education', job.education),
                _infoRow('Experience', job.experienceLevel),
                if (job.requiredSkills.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Skills needed:',
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    job.requiredSkills,
                    style: const TextStyle(fontSize: 15, height: 1.5),
                  ),
                ],
              ],
            ),

            const SizedBox(height: 16),

            // Contact
            _buildInfoCard(
              title: 'Contact Information',
              icon: Icons.contact_mail_outlined,
              children: [
                _buildContactInfo(
                  icon: Icons.person_outline,
                  label: 'Recruiter',
                  value: job.recruiterName,
                ),
                const SizedBox(height: 8),
                _buildContactInfo(
                  icon: Icons.email_outlined,
                  label: 'Email',
                  value: job.contactEmail,
                ),
                if (job.contactNumber.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  _buildContactInfo(
                    icon: Icons.phone_outlined,
                    label: 'Phone',
                    value: job.contactNumber,
                  ),
                ],
              ],
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) => '${date.day}/${date.month}/${date.year}';

  Widget _buildSmallChip(String label, {Color? color, Color? textColor}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: color ?? Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(color: textColor ?? Colors.black87, fontSize: 13),
      ),
    );
  }

  Widget _buildQuickInfo() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildQuickInfoItem(
          icon: Icons.business,
          label: 'Company',
          value: job.companyName,
        ),
        _buildQuickInfoItem(
          icon: Icons.location_on_outlined,
          label: 'Location',
          value: job.location,
        ),
        _buildQuickInfoItem(
          icon: Icons.work_outline,
          label: 'Type',
          value: job.jobType,
        ),
      ],
    );
  }

  Widget _buildQuickInfoItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Column(
      children: [
        Icon(icon, color: Colors.deepPurple, size: 28),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13),
        ),
      ],
    );
  }

  String _getTimeAgo(DateTime dateTime) {
    final difference = DateTime.now().difference(dateTime);

    if (difference.inDays >= 365) {
      return '${(difference.inDays / 365).floor()}y';
    } else if (difference.inDays >= 30) {
      return '${(difference.inDays / 30).floor()}mo';
    } else if (difference.inDays > 0) {
      return '${difference.inDays}d';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m';
    } else {
      return 'now';
    }
  }

  Widget _buildInfoCard({
    required String title,
    required List<Widget> children,
    IconData? icon,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade100,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, color: Colors.deepPurple, size: 20),
                const SizedBox(width: 8),
              ],
              Text(
                title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(label, style: TextStyle(color: Colors.grey.shade600)),
          ),
          Expanded(
            child: Text(
              value.isNotEmpty ? value : 'Not specified',
              style: TextStyle(
                fontSize: 15,
                color: value.isNotEmpty ? Colors.black87 : Colors.grey,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactInfo({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.deepPurple),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 2),
            Text(
              value.isNotEmpty ? value : 'Not available',
              style: TextStyle(
                fontSize: 15,
                color: value.isNotEmpty ? Colors.black87 : Colors.grey,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
