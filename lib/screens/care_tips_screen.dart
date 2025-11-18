import 'package:flutter/material.dart';

class CareTipsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Plant Care Tips'),
        backgroundColor: Colors.green[700],
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          _buildTipCard(
            'Watering',
            'Water when the top inch of soil is dry. Avoid overwatering!',
            Icons.water_drop,
          ),
          _buildTipCard(
            'Light',
            'Most plants prefer bright, indirect sunlight.',
            Icons.wb_sunny,
          ),
          _buildTipCard(
            'Humidity',
            'Tropical plants love humidity. Mist them regularly.',
            Icons.ac_unit,
          ),
          _buildTipCard(
            'Soil',
            'Use well-draining soil to prevent root rot.',
            Icons.landscape,
          ),
          _buildTipCard(
            'Fertilizing',
            'Fertilize during growing season (spring and summer).',
            Icons.eco,
          ),
        ],
      ),
    );
  }

  Widget _buildTipCard(String title, String description, IconData icon) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      child: ListTile(
        leading: Icon(icon, color: Colors.green),
        title: Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(description),
      ),
    );
  }
}
