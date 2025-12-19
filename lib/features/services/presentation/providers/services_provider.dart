import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/service_entity.dart';
import '../../domain/repositories/service_repository.dart';
import '../../domain/usecases/service_usecases.dart';
import '../../data/datasources/service_remote_datasource.dart';
import '../../data/repositories/service_repository_impl.dart';

// Firebase Firestore Provider
final firestoreProvider = Provider<FirebaseFirestore>((ref) {
  return FirebaseFirestore.instance;
});

// Service Remote Data Source Provider
final serviceRemoteDataSourceProvider =
    Provider<ServiceRemoteDataSource>((ref) {
  return ServiceRemoteDataSourceImpl(
    firestore: ref.watch(firestoreProvider),
  );
});

// Service Repository Provider
final serviceRepositoryProvider = Provider<ServiceRepository>((ref) {
  return ServiceRepositoryImpl(
    remoteDataSource: ref.watch(serviceRemoteDataSourceProvider),
  );
});

// Use Case Providers
final getAllServicesUseCaseProvider = Provider<GetAllServicesUseCase>((ref) {
  return GetAllServicesUseCase(
    repository: ref.watch(serviceRepositoryProvider),
  );
});

final getServicesByCategoryUseCaseProvider =
    Provider<GetServicesByCategoryUseCase>((ref) {
  return GetServicesByCategoryUseCase(
    repository: ref.watch(serviceRepositoryProvider),
  );
});

final getServiceDetailsUseCaseProvider =
    Provider<GetServiceDetailsUseCase>((ref) {
  return GetServiceDetailsUseCase(
    repository: ref.watch(serviceRepositoryProvider),
  );
});

final searchServicesUseCaseProvider = Provider<SearchServicesUseCase>((ref) {
  return SearchServicesUseCase(
    repository: ref.watch(serviceRepositoryProvider),
  );
});

final getServicesByProviderUseCaseProvider =
    Provider<GetServicesByProviderUseCase>((ref) {
  return GetServicesByProviderUseCase(
    repository: ref.watch(serviceRepositoryProvider),
  );
});

// State Providers for UI
final selectedCategoryProvider = StateProvider<String?>((ref) => null);
final searchQueryProvider = StateProvider<String>((ref) => '');

// All Services Future Provider
final allServicesProvider =
    FutureProvider<List<ServiceEntity>>((ref) async {
  final useCase = ref.watch(getAllServicesUseCaseProvider);
  final result = await useCase();

  return result.fold(
    (exception) => throw exception,
    (services) => services,
  );
});

// Services by Category Future Provider
final servicesByCategoryProvider =
    FutureProvider<List<ServiceEntity>>((ref) async {
  final category = ref.watch(selectedCategoryProvider);

  if (category == null || category.isEmpty) {
    return ref.watch(allServicesProvider);
  }

  final useCase = ref.watch(getServicesByCategoryUseCaseProvider);
  final result = await useCase(category);

  return result.fold(
    (exception) => throw exception,
    (services) => services,
  );
});

// Search Results Future Provider
final searchResultsProvider =
    FutureProvider<List<ServiceEntity>>((ref) async {
  final query = ref.watch(searchQueryProvider);

  if (query.isEmpty) {
    return ref.watch(servicesByCategoryProvider);
  }

  final useCase = ref.watch(searchServicesUseCaseProvider);
  final result = await useCase(query);

  return result.fold(
    (exception) => throw exception,
    (services) => services,
  );
});

// Service Details Future Provider
final serviceDetailsProvider =
    FutureProvider.family<ServiceEntity, String>((ref, serviceId) async {
  final useCase = ref.watch(getServiceDetailsUseCaseProvider);
  final result = await useCase(serviceId);

  return result.fold(
    (exception) => throw exception,
    (service) => service,
  );
});

// Provider Services Future Provider
final providerServicesProvider =
    FutureProvider.family<List<ServiceEntity>, String>((ref, providerId) async {
  final useCase = ref.watch(getServicesByProviderUseCaseProvider);
  final result = await useCase(providerId);

  return result.fold(
    (exception) => throw exception,
    (services) => services,
  );
});
