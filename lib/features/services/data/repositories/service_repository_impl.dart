import 'package:dartz/dartz.dart';
import '../../domain/entities/service_entity.dart';
import '../../domain/repositories/service_repository.dart';
import '../datasources/service_remote_datasource.dart';

class ServiceRepositoryImpl implements ServiceRepository {
  final ServiceRemoteDataSource remoteDataSource;

  ServiceRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Exception, List<ServiceEntity>>> getAllServices() async {
    try {
      final services = await remoteDataSource.getAllServices();
      return Right(services.cast<ServiceEntity>());
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, List<ServiceEntity>>> getServicesByCategory(
      String category) async {
    try {
      final services = await remoteDataSource.getServicesByCategory(category);
      return Right(services.cast<ServiceEntity>());
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, ServiceEntity>> getServiceDetails(
      String serviceId) async {
    try {
      final service = await remoteDataSource.getServiceDetails(serviceId);
      return Right(service);
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, List<ServiceEntity>>> searchServices(
      String query) async {
    try {
      final services = await remoteDataSource.searchServices(query);
      return Right(services.cast<ServiceEntity>());
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, List<ServiceEntity>>> getServicesByProvider(
      String providerId) async {
    try {
      final services = await remoteDataSource.getServicesByProvider(providerId);
      return Right(services.cast<ServiceEntity>());
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }
}
