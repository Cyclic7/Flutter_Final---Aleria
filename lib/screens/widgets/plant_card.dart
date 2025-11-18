import 'package:flutter/material.dart';
import '../../models/plant.dart';

class PlantCard extends StatelessWidget {
  final Plant plant;
  final Function(String) onToggleFavorite;
  final VoidCallback onTap;

  const PlantCard({
    Key? key,
    required this.plant,
    required this.onToggleFavorite,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              // Plant Image Container
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.green[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    plant.imagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(
                        Icons.local_florist,
                        size: 40,
                        color: Colors.green[600],
                      );
                    },
                  ),
                ),
              ),
              SizedBox(width: 16),

              // Plant Information - Using Expanded
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      plant.name,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      plant.species,
                      style: TextStyle(
                        color: Colors.grey[600],
                      ),
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.water_drop, size: 16, color: Colors.blue),
                        SizedBox(width: 4),
                        Text(plant.wateringSchedule),
                        SizedBox(width: 16),
                        Icon(Icons.wb_sunny, size: 16, color: Colors.orange),
                        SizedBox(width: 4),
                        Text(plant.lightRequirements),
                      ],
                    ),
                  ],
                ),
              ),

              // Favorite Button
              IconButton(
                icon: Icon(
                  plant.isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: plant.isFavorite ? Colors.red : Colors.grey,
                ),
                onPressed: () => onToggleFavorite(plant.id),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
