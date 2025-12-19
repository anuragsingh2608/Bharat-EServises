import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:logger/logger.dart';
import '../models/service_model.dart';

final logger = Logger();

abstract class ServiceRemoteDataSource {
  Future<List<ServiceModel>> getAllServices();
  Future<List<ServiceModel>> getServicesByCategory(String category);
  Future<ServiceModel> getServiceDetails(String serviceId);
  Future<List<ServiceModel>> searchServices(String query);
  Future<List<ServiceModel>> getServicesByProvider(String providerId);
}

class ServiceRemoteDataSourceImpl implements ServiceRemoteDataSource {
  final FirebaseFirestore _firestore;

  ServiceRemoteDataSourceImpl({required FirebaseFirestore firestore})
      : _firestore = firestore;

  @override
  Future<List<ServiceModel>> getAllServices() async {
    try {
      logger.i('Fetching all services from Firestore');
      final querySnapshot = await _firestore
          .collection('services')
          .where('isAvailable', isEqualTo: true)
          .limit(50)
          .get();

      final services = querySnapshot.docs
          .map((doc) => ServiceModel.fromJson({
                ...doc.data(),
                'id': doc.id,
              }))
          .toList();

      logger.i('Successfully fetched ${services.length} services');
      return services;
    } catch (e) {
      logger.e('Error fetching all services: $e');
      throw Exception('Failed to fetch services: $e');
    }
  }

  @override
  Future<List<ServiceModel>> getServicesByCategory(String category) async {
    try {
      logger.i('Fetching services for category: $category');
      final querySnapshot = await _firestore
          .collection('services')
          .where('category', isEqualTo: category)
          .where('isAvailable', isEqualTo: true)
          .get();

      final services = querySnapshot.docs
          .map((doc) => ServiceModel.fromJson({
                ...doc.data(),
                'id': doc.id,
              }))
          .toList();

      logger.i('Successfully fetched ${services.length} services for category: $category');
      return services;
    } catch (e) {
      logger.e('Error fetching services by category: $e');
      throw Exception('Failed to fetch services by category: $e');
    }
  }

  @override
  Future<ServiceModel> getServiceDetails(String serviceId) async {
    try {
      logger.i('Fetching service details for ID: $serviceId');
      final doc = await _firestore
          .collection('services')
          .doc(serviceId)
          .get();

      if (!doc.exists) {
        logger.w('Service not found: $serviceId');
        throw Exception('Service not found');
      }

      final service = ServiceModel.fromJson({
        ...doc.data() as Map<String, dynamic>,
        'id': doc.id,
      });

      logger.i('Successfully fetched service details: $serviceId');
      return service;
    } catch (e) {
      logger.e('Error fetching service details: $e');
      throw Exception('Failed to fetch service details: $e');
    }
  }

  @override
  Future<List<ServiceModel>> searchServices(String query) async {
    try {
      logger.i('Searching services with query: $query');
      final querySnapshot = await _firestore
          .collection('services')
          .where('isAvailable', isEqualTo: true)
          .get();

      final services = querySnapshot.docs
          .map((doc) => ServiceModel.fromJson({
                ...doc.data(),
                'id': doc.id,
              }))
          .where((service) =>
              service.title.toLowerCase().contains(query.toLowerCase()) ||
              service.description.toLowerCase().contains(query.toLowerCase()))
          .toList();

      logger.i('Search found ${services.length} services for query: $query');
      return services;
    } catch (e) {
      logger.e('Error searching services: $e');
      throw Exception('Failed to search services: $e');
    }
  }

  @override
  Future<List<ServiceModel>> getServicesByProvider(String providerId) async {
    try {
      logger.i('Fetching services for provider: $providerId');
      final querySnapshot = await _firestore
          .collection('services')
          .where('providerId', isEqualTo: providerId)
          .get();

      final services = querySnapshot.docs
          .map((doc) => ServiceModel.fromJson({
                ...doc.data(),
                'id': doc.id,
              }))
          .toList();

      logger.i('Successfully fetched ${services.length} services for provider: $providerId');
      return services;
    } catch (e) {
      logger.e('Error fetching provider services: $e');
      throw Exception('Failed to fetch provider services: $e');
    }
  }
}
