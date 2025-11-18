class Plant {
  final String id;
  final String name;
  final String species;
  final String careLevel;
  final String wateringSchedule;
  final String lightRequirements;
  final String imagePath;
  bool isFavorite;

  Plant({
    required this.id,
    required this.name,
    required this.species,
    required this.careLevel,
    required this.wateringSchedule,
    required this.lightRequirements,
    required this.imagePath,
    this.isFavorite = false,
  });
}

class PlantData {
  static List<Plant> plants = [
    Plant(
      id: '1',
      name: 'Snake Plant',
      species: 'Sansevieria',
      careLevel: 'Very Easy',
      wateringSchedule: 'Bi-weekly',
      lightRequirements: 'Low to Bright Light',
      imagePath: 'assets/images/snake_plant.jpg',
    ),
    Plant(
      id: '2',
      name: 'Fiddle Leaf Fig',
      species: 'Ficus',
      careLevel: 'Moderate',
      wateringSchedule: 'Weekly',
      lightRequirements: 'Bright Indirect Light',
      imagePath: 'assets/images/fiddle_leaf.jpg',
    ),
    Plant(
      id: '3',
      name: 'Peace Lily',
      species: 'Spathiphyllum',
      careLevel: 'Easy',
      wateringSchedule: 'Weekly',
      lightRequirements: 'Low to Medium Light',
      imagePath: 'assets/images/peace_lily.jpg',
    ),
    Plant(
      id: '4',
      name: 'ZZ Plant',
      species: 'Zamioculcas',
      careLevel: 'Very Easy',
      wateringSchedule: 'Every 2-3 weeks',
      lightRequirements: 'Low to Bright Light',
      imagePath: 'assets/images/zz_plant.jpg',
    ),
  ];
}
