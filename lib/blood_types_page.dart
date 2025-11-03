import 'package:flutter/material.dart';

class BloodTypesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Blood Types Guide'),
        backgroundColor: Color(0xFFD32F2F),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.white, Color(0xFFFFEBEE)],
          ),
        ),
        child: ListView(
          padding: EdgeInsets.all(16),
          children: [
            _buildBloodTypeCard(
              'A+',
              'Can receive from: A+, A-, O+, O-\nCan donate to: A+, AB+',
              Colors.red[700]!,
            ),
            _buildBloodTypeCard(
              'A-',
              'Can receive from: A-, O-\nCan donate to: A+, A-, AB+, AB-',
              Colors.red[600]!,
            ),
            _buildBloodTypeCard(
              'B+',
              'Can receive from: B+, B-, O+, O-\nCan donate to: B+, AB+',
              Colors.red[500]!,
            ),
            _buildBloodTypeCard(
              'B-',
              'Can receive from: B-, O-\nCan donate to: B+, B-, AB+, AB-',
              Colors.red[400]!,
            ),
            _buildBloodTypeCard(
              'AB+',
              'Can receive from: All blood types\nCan donate to: AB+ only',
              Colors.red[300]!,
            ),
            _buildBloodTypeCard(
              'AB-',
              'Can receive from: A-, B-, AB-, O-\nCan donate to: AB+, AB-',
              Colors.red[200]!,
            ),
            _buildBloodTypeCard(
              'O+',
              'Can receive from: O+, O-\nCan donate to: A+, B+, AB+, O+',
              Colors.red[100]!,
            ),
            _buildBloodTypeCard(
              'O-',
              'Can receive from: O- only\nCan donate to: All blood types',
              Colors.red[50]!,
            ),
            SizedBox(height: 24),
            _buildInfoCard(
              'Universal Donor',
              'O- is the universal donor blood type, meaning it can be given to patients of any blood type.',
              Icons.favorite,
            ),
            SizedBox(height: 16),
            _buildInfoCard(
              'Universal Recipient',
              'AB+ is the universal recipient blood type, meaning they can receive blood from any blood type.',
              Icons.bloodtype,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBloodTypeCard(String type, String info, Color color) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [color, color.withOpacity(0.7)],
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                type,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 8),
              Text(
                info,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(String title, String info, IconData icon) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, size: 40, color: Color(0xFFD32F2F)),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFD32F2F),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    info,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
} 