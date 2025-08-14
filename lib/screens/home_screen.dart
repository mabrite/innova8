import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top bar with search and icons
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search, color: Colors.grey),
                        hintText: 'Search...',
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 10),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                const Icon(Icons.notifications_none, size: 24),
                const SizedBox(width: 16),
                const CircleAvatar(
                  radius: 16,
                  backgroundImage: NetworkImage('https://via.placeholder.com/32'),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Greeting section
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello, Sarah',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Let\'s find your next opportunity.',
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF6B7280), // Gray-500
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Stats row with colored cards
            Row(
              children: [
                _buildStatCard(
                  'Total Application',
                  '12',
                  Icons.file_copy_outlined,
                  cardColor: const Color(0xFF058DEB), // Light blue
                  iconColor: const Color(0xFF020109), // Dark blue
                ),
                const SizedBox(width: 12),
                _buildStatCard(
                  'Saved Jobs',
                  '5',
                  Icons.bookmark_border,
                  cardColor: const Color(0xFFEEEE03), // Light pink
                  iconColor: const Color(0xFFDB2777), // Dark pink
                ),
                const SizedBox(width: 12),
                _buildStatCard(
                  'Saved Co',
                  '3',
                  Icons.business_outlined,
                  cardColor: const Color(0xFFD1FAE5), // Light green
                  iconColor: const Color(0xFF059669), // Dark green
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Internship Opportunities section
            _buildSectionHeader('Internship Opportunities', 'View all'),
            const SizedBox(height: 12),
            _buildJobCard(
              company: 'Airtel Africa',
              location: 'Lagos',
              title: 'Information Security Network Engineer',
              tags: 'LT In-Office 5 Months',
              timePosted: '1 day ago',
              rating: 5.0,
            ),
            const SizedBox(height: 32),

            // Recommended Jobs section
            _buildSectionHeader('Recommended Jobs', 'View all'),
            const SizedBox(height: 12),
            _buildJobCard(
              company: 'Airtel Africa',
              location: 'Lagos',
              title: 'Information Security Network Engineer',
              tags: 'LT In-Office 5 Months',
              timePosted: '1 day ago',
              rating: 5.0,
            ),
            const SizedBox(height: 32),

            // Recent Applications section
            _buildSectionHeader('Recent Applications', ''),
            const SizedBox(height: 12),
            _buildRecentApplicationCard(
              title: 'Sheldon Company Studio Architect',
              status: 'Accepted',
              statusColor: const Color(0xFF16A34A), // Green-600
              bgColor: const Color(0xFFDCFCE7), // Green-100
            ),
            const SizedBox(height: 8),
            _buildRecentApplicationCard(
              title: 'Frontend Dev...',
              status: 'Pending',
              statusColor: const Color(0xFF2563EB), // Blue-600
              bgColor: const Color(0xFFDBEAFE), // Blue-100
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, {
    required Color cardColor,
    required Color iconColor,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: iconColor, size: 20),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF6B7280), // Gray-500
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, String actionText) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        if (actionText.isNotEmpty)
          TextButton(
            onPressed: () {},
            child: Text(
              actionText,
              style: const TextStyle(
                color: Color(0xFF4F46E5), // Indigo-600
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildJobCard({
    required String company,
    required String location,
    required String title,
    required String tags,
    required String timePosted,
    required double rating,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '$company | $location',
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF6B7280), // Gray-500
            ),
          ),
          const SizedBox(height: 12),
          Text(
            tags,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF374151), // Gray-700
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                timePosted,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF9CA3AF), // Gray-400
                ),
              ),
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.amber, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    rating.toString(),
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF6B7280), // Gray-500
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRecentApplicationCard({
    required String title,
    required String status,
    required Color statusColor,
    required Color bgColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              status,
              style: TextStyle(
                color: statusColor,
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}