import 'package:dartz/dartz.dart';
import '../entities/service_entity.dart';
import '../repositories/service_repository.dart';

class GetAllServicesUseCase {
  final ServiceRepository repository;
  
  GetAllServicesUseCase({required this.repository});
  
  Future<Either<Exception, List<ServiceEntity>>> call() async {
    return repository.getAllServices();
  }
}

class GetServicesByCategoryUseCase {
  final ServiceRepository repository;
  
  GetServicesByCategoryUseCase({required this.repository});
  
  Future<Either<Exception, List<ServiceEntity>>> call(String category) async {
    return repository.getServicesByCategory(category);
  }
}

class GetServiceDetailsUseCase {
  final ServiceRepository repository;
  
  GetServiceDetailsUseCase({required this.repository});
  
  Future<Either<Exception, ServiceEntity>> call(String serviceId) async {
    return repository.getServiceDetails(serviceId);
  }
}

class SearchServicesUseCase {
  final ServiceRepository repository;
  
  SearchServicesUseCase({required this.repository});
  
  Future<Either<Exception, List<ServiceEntity>>> call(String query) async {
    return repository.searchServices(query);
  }
}

class GetServicesByProviderUseCase {
  final ServiceRepository repository;
  
  GetServicesByProviderUseCase({required this.repository});
  
  Future<Either<Exception, List<ServiceEntity>>> call(String providerId) async {
    return repository.getServicesByProvider(providerId);
  }
}
