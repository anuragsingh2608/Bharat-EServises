import 'package:bharat_eservices/core/entities/app_entities.dart';

class ServiceModel extends ServiceEntity {
  ServiceModel({
    required super.id,
    required super.providerId,
    required super.title,
    required super.description,
    required super.category,
    required super.basePrice,
    super.imageUrl,
    super.rating,
    super.reviewCount,
    super.isAvailable,
    required super.createdAt,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['id'] as String,
      providerId: json['providerId'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      category: _parseCategoryFromString(json['category'] as String),
      basePrice: (json['basePrice'] as num).toDouble(),
      imageUrl: json['imageUrl'] as String?,
      rating: json['rating'] != null ? (json['rating'] as num).toDouble() : 0.0,
      reviewCount: json['reviewCount'] as int? ?? 0,
      isAvailable: json['isAvailable'] as bool? ?? true,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  factory ServiceModel.fromEntity(ServiceEntity entity) {
    return ServiceModel(
      id: entity.id,
      providerId: entity.providerId,
      title: entity.title,
      description: entity.description,
      category: entity.category,
      basePrice: entity.basePrice,
      imageUrl: entity.imageUrl,
      rating: entity.rating,
      reviewCount: entity.reviewCount,
      isAvailable: entity.isAvailable,
      createdAt: entity.createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'providerId': providerId,
      'title': title,
      'description': description,
      'category': _categoryToString(category),
      'basePrice': basePrice,
      'imageUrl': imageUrl,
      'rating': rating,
      'reviewCount': reviewCount,
      'isAvailable': isAvailable,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  static ServiceCategory _parseCategoryFromString(String categoryString) {
    switch (categoryString.toLowerCase()) {
      case 'homecleaning':
      case 'home cleaning':
        return ServiceCategory.homeCleaning;
      case 'plumbing':
        return ServiceCategory.plumbing;
      case 'electrical':
        return ServiceCategory.electrical;
      case 'carpentry':
        return ServiceCategory.carpentry;
      case 'painting':
        return ServiceCategory.painting;
      case 'appliances':
        return ServiceCategory.appliances;
      case 'tutoring':
        return ServiceCategory.tutoring;
      default:
        return ServiceCategory.other;
    }
  }

  static String _categoryToString(ServiceCategory category) {
    switch (category) {
      case ServiceCategory.homeCleaning:
        return 'homeCleaning';
      case ServiceCategory.plumbing:
        return 'plumbing';
      case ServiceCategory.electrical:
        return 'electrical';
      case ServiceCategory.carpentry:
        return 'carpentry';
      case ServiceCategory.painting:
        return 'painting';
      case ServiceCategory.appliances:
        return 'appliances';
      case ServiceCategory.tutoring:
        return 'tutoring';
      case ServiceCategory.other:
        return 'other';
    }
  }
}
