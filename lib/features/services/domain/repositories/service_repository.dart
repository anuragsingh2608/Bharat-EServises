import 'package:dartz/dartz.dart';
import '../entities/service_entity.dart';

abstract class ServiceRepository {
  Future<Either<Exception, List<ServiceEntity>>> getAllServices();
  Future<Either<Exception, List<ServiceEntity>>> getServicesByCategory(String category);
  Future<Either<Exception, ServiceEntity>> getServiceDetails(String serviceId);
  Future<Either<Exception, List<ServiceEntity>>> searchServices(String query);
  Future<Either<Exception, List<ServiceEntity>>> getServicesByProvider(String providerId);
}
