# 🎯 Next Steps - Phase 2: Services Marketplace Implementation

## Overview
You now need to implement the Services Marketplace feature (Phase 2) to make your app functional.

This is the **most critical next step** because:
1. Gives users something to see when they log in
2. Establishes the core business logic
3. Foundation for booking system
4. Can be deployed as MVP

---

## What You'll Build

```
Services Home Screen
│
├── Category Bar (Horizontal Scroll)
│   └── Cleaning, Plumbing, Electrical, Carpentry, etc.
│
├── Search Bar + Filter
│   └── Filter by price, rating, distance
│
└── Services Grid
    ├── Service Card 1
    ├── Service Card 2
    ├── Service Card 3
    └── Service Card 4...
```

When user taps a service:
```
Service Detail Screen
│
├── Service Image (large)
├── Title & Category
├── Provider Info (with profile pic)
├── Rating & Reviews
├── Price & Availability
├── Description
└── [Book Service Button]
```

---

## Implementation Roadmap

### Step 1: Create Service Repository (Data Layer)

Create file: `lib/features/services/domain/repositories/service_repository.dart`

```dart
import 'package:dartz/dartz.dart';
import '../entities/service_entity.dart';

abstract class ServiceRepository {
  Future<Either<Exception, List<ServiceEntity>>> getAllServices();
  Future<Either<Exception, List<ServiceEntity>>> getServicesByCategory(String category);
  Future<Either<Exception, ServiceEntity>> getServiceDetails(String serviceId);
  Future<Either<Exception, List<ServiceEntity>>> searchServices(String query);
  Future<Either<Exception, List<ServiceEntity>>> getServicesByProvider(String providerId);
}
```

### Step 2: Create Service Use Cases (Domain Layer)

Create file: `lib/features/services/domain/usecases/service_usecases.dart`

```dart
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
```

### Step 3: Create Firestore Data Source (Data Layer)

Create file: `lib/features/services/data/datasources/service_remote_datasource.dart`

```dart
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/service_model.dart';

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
      final querySnapshot = await _firestore
          .collection('services')
          .where('isAvailable', isEqualTo: true)
          .limit(50)
          .get();

      return querySnapshot.docs
          .map((doc) => ServiceModel.fromJson({
                ...doc.data(),
                'id': doc.id,
              }))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch services: $e');
    }
  }

  @override
  Future<List<ServiceModel>> getServicesByCategory(String category) async {
    try {
      final querySnapshot = await _firestore
          .collection('services')
          .where('category', isEqualTo: category)
          .where('isAvailable', isEqualTo: true)
          .get();

      return querySnapshot.docs
          .map((doc) => ServiceModel.fromJson({
                ...doc.data(),
                'id': doc.id,
              }))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch services by category: $e');
    }
  }

  @override
  Future<ServiceModel> getServiceDetails(String serviceId) async {
    try {
      final doc = await _firestore
          .collection('services')
          .doc(serviceId)
          .get();

      if (!doc.exists) {
        throw Exception('Service not found');
      }

      return ServiceModel.fromJson({
        ...doc.data() as Map<String, dynamic>,
        'id': doc.id,
      });
    } catch (e) {
      throw Exception('Failed to fetch service details: $e');
    }
  }

  @override
  Future<List<ServiceModel>> searchServices(String query) async {
    try {
      // Basic search by title (Firestore doesn't support full-text search)
      final querySnapshot = await _firestore
          .collection('services')
          .where('isAvailable', isEqualTo: true)
          .get();

      return querySnapshot.docs
          .map((doc) => ServiceModel.fromJson({
                ...doc.data(),
                'id': doc.id,
              }))
          .where((service) =>
              service.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    } catch (e) {
      throw Exception('Failed to search services: $e');
    }
  }

  @override
  Future<List<ServiceModel>> getServicesByProvider(String providerId) async {
    try {
      final querySnapshot = await _firestore
          .collection('services')
          .where('providerId', isEqualTo: providerId)
          .get();

      return querySnapshot.docs
          .map((doc) => ServiceModel.fromJson({
                ...doc.data(),
                'id': doc.id,
              }))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch provider services: $e');
    }
  }
}
```

### Step 4: Create Service Repository Implementation

Create file: `lib/features/services/data/repositories/service_repository_impl.dart`

```dart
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
    String category,
  ) async {
    try {
      final services = await remoteDataSource.getServicesByCategory(category);
      return Right(services.cast<ServiceEntity>());
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, ServiceEntity>> getServiceDetails(
    String serviceId,
  ) async {
    try {
      final service = await remoteDataSource.getServiceDetails(serviceId);
      return Right(service);
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, List<ServiceEntity>>> searchServices(
    String query,
  ) async {
    try {
      final services = await remoteDataSource.searchServices(query);
      return Right(services.cast<ServiceEntity>());
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }

  @override
  Future<Either<Exception, List<ServiceEntity>>> getServicesByProvider(
    String providerId,
  ) async {
    try {
      final services = await remoteDataSource.getServicesByProvider(providerId);
      return Right(services.cast<ServiceEntity>());
    } catch (e) {
      return Left(Exception(e.toString()));
    }
  }
}
```

### Step 5: Create Service Providers (State Management)

Create file: `lib/features/services/presentation/providers/services_provider.dart`

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/service_entity.dart';
import '../../domain/repositories/service_repository.dart';
import '../../domain/usecases/service_usecases.dart';
import '../../data/datasources/service_remote_datasource.dart';
import '../../data/repositories/service_repository_impl.dart';

// Providers
final firestoreProvider = Provider<FirebaseFirestore>((ref) {
  return FirebaseFirestore.instance;
});

final serviceRemoteDataSourceProvider =
    Provider<ServiceRemoteDataSource>((ref) {
  return ServiceRemoteDataSourceImpl(
    firestore: ref.watch(firestoreProvider),
  );
});

final serviceRepositoryProvider = Provider<ServiceRepository>((ref) {
  return ServiceRepositoryImpl(
    remoteDataSource: ref.watch(serviceRemoteDataSourceProvider),
  );
});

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

// State for services list
final servicesListProvider =
    FutureProvider<List<ServiceEntity>>((ref) async {
  final useCase = ref.watch(getAllServicesUseCaseProvider);
  final result = await useCase();

  return result.fold(
    (exception) => throw exception,
    (services) => services,
  );
});

// State for category filter
final selectedCategoryProvider = StateProvider<String?>((ref) => null);

// State for search query
final searchQueryProvider = StateProvider<String>((ref) => '');

// Filtered services based on category
final filteredServicesProvider =
    FutureProvider<List<ServiceEntity>>((ref) async {
  final category = ref.watch(selectedCategoryProvider);
  
  if (category == null) {
    return ref.watch(servicesListProvider);
  }

  final useCase = ref.watch(getServicesByCategoryUseCaseProvider);
  final result = await useCase(category);

  return result.fold(
    (exception) => throw exception,
    (services) => services,
  );
});

// Search results
final searchResultsProvider =
    FutureProvider<List<ServiceEntity>>((ref) async {
  final query = ref.watch(searchQueryProvider);

  if (query.isEmpty) {
    return ref.watch(filteredServicesProvider);
  }

  final useCase = ref.watch(searchServicesUseCaseProvider);
  final result = await useCase(query);

  return result.fold(
    (exception) => throw exception,
    (services) => services,
  );
});
```

### Step 6: Create UI Widgets

Now you need to create the presentation layer with screens and widgets.

**Create files:**
- `lib/features/services/presentation/screens/services_home_screen.dart`
- `lib/features/services/presentation/screens/service_detail_screen.dart`
- `lib/features/services/presentation/widgets/service_card.dart`
- `lib/features/services/presentation/widgets/category_chip.dart`

---

## Commands to Run

After you've created the above files:

```bash
cd C:\Users\Anurag\My_Application_VSCODE
$env:PATH = "C:\Program Files\Git\bin;C:\Users\Anurag\flutter\flutter\bin;$env:PATH"
flutter pub get
flutter run
```

---

## Testing Your Implementation

1. **Add test services to Firestore:**
   - Login to Firebase Console
   - Create `services` collection
   - Add sample services with all required fields

2. **Run the app**
   - Login with your test account
   - You should see services on the home screen

3. **Test features:**
   - Browse services
   - Filter by category
   - Search for services
   - Tap service to view details

---

## Common Issues & Solutions

### Issue: Services not showing
- ✓ Make sure `services` collection exists in Firestore
- ✓ Check if documents have correct fields
- ✓ Verify Firestore security rules allow reading

### Issue: Images not loading
- ✓ Upload images to Firebase Storage
- ✓ Update imageUrl in service documents
- ✓ Check image URLs are correct

### Issue: Slow loading
- ✓ Limit queries to 50 documents
- ✓ Add proper indexing in Firestore
- ✓ Cache images locally

---

## Next Phase After This

Once services marketplace is complete:

1. **Implement Booking System** - Let users book services
2. **Add Payment Integration** - Process payments
3. **Create Chat** - Real-time messaging
4. **Add Notifications** - Keep users updated

---

## Documentation References

- Firestore: https://firebase.flutter.dev/docs/firestore/start
- Riverpod: https://riverpod.dev
- Clean Architecture: https://resocoder.com/flutter-clean-architecture

---

## Timeline

- **Phase 2 (Services Marketplace)**: ~2 weeks
- **Phase 3 (Booking System)**: ~2 weeks  
- **Phase 4 (Payments)**: ~1.5 weeks
- **Phase 5 onwards**: 1 week each

**Total MVP time**: ~6-7 weeks

---

## Ready to Start? ✨

You have everything you need:
- ✅ Architecture setup
- ✅ Authentication
- ✅ Clean code structure
- ✅ State management
- ✅ Backend (Firebase)

**Next step**: Create the Service Repository files above, then build the UI screens!

Would you like me to create these files for you? 🚀
