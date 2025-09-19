import 'package:hive/hive.dart';

part 'farmer_model.g.dart'; // Hive generates this file

@HiveType(typeId: 0)
class Farmer extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  String village;

  @HiveField(2)
  String phone;

  @HiveField(3)
  String? avatarPath;

  Farmer({
    required this.name,
    required this.village,
    required this.phone,
    this.avatarPath,
  });
}
