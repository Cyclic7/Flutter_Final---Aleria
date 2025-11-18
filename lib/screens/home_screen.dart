import 'package:flutter/material.dart';
import '../models/plant.dart';
import 'widgets/plant_card.dart';
import 'care_tips_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Plant> _plants = PlantData.plants;
  int _selectedIndex = 0;

  void _toggleFavorite(String plantId) {
    setState(() {
      final plantIndex = _plants.indexWhere((plant) => plant.id == plantId);
      if (plantIndex >= 0) {
        _plants[plantIndex].isFavorite = !_plants[plantIndex].isFavorite;
      }
    });
  }

  void _navigateToCareTips() {
    Navigator.pushNamed(context, '/care_tips');
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    if (index == 2) {
      Navigator.pushNamed(context, '/settings');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Plant Care Guide',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.green[700],
        actions: [
          IconButton(
            icon: Icon(Icons.help_outline),
            onPressed: _navigateToCareTips,
          ),
        ],
      ),
      body: _selectedIndex == 0
          ? ListView.builder(
              itemCount: _plants.length,
              itemBuilder: (context, index) {
                return PlantCard(
                  plant: _plants[index],
                  onToggleFavorite: _toggleFavorite,
                  onTap: () {
                    _showPlantDetails(context, _plants[index]);
                  },
                );
              },
            )
          : _selectedIndex == 1
              ? ListView.builder(
                  itemCount: _plants.where((plant) => plant.isFavorite).length,
                  itemBuilder: (context, index) {
                    final favoritePlants =
                        _plants.where((plant) => plant.isFavorite).toList();
                    return PlantCard(
                      plant: favoritePlants[index],
                      onToggleFavorite: _toggleFavorite,
                      onTap: () {
                        _showPlantDetails(context, favoritePlants[index]);
                      },
                    );
                  },
                )
              : Container(), // Empty for settings, handled by navigation
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.green[700],
      ),
    );
  }

  void _showPlantDetails(BuildContext context, Plant plant) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(plant.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Species: ${plant.species}'),
            Text('Care Level: ${plant.careLevel}'),
            Text('Watering: ${plant.wateringSchedule}'),
            Text('Light: ${plant.lightRequirements}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }
}
