// Enums
enum UserRole { customer, serviceProvider, admin }

enum BookingStatus { pending, accepted, inProgress, completed, cancelled }

enum PaymentStatus { pending, completed, failed, refunded }

enum ServiceCategory {
  homeCleaning,
  plumbing,
  electrical,
  carpentry,
  painting,
  appliances,
  tutoring,
  other,
}

// User Entity
class UserEntity {
  final String id;
  final String email;
  final String displayName;
  final String? profileImageUrl;
  final String? phoneNumber;
  final String? address;
  final String? city;
  final String? state;
  final double? latitude;
  final double? longitude;
  final UserRole role;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final bool isEmailVerified;
  final bool isPhoneVerified;

  UserEntity({
    required this.id,
    required this.email,
    required this.displayName,
    this.profileImageUrl,
    this.phoneNumber,
    this.address,
    this.city,
    this.state,
    this.latitude,
    this.longitude,
    required this.role,
    required this.createdAt,
    this.updatedAt,
    this.isEmailVerified = false,
    this.isPhoneVerified = false,
  });

  UserEntity copyWith({
    String? id,
    String? email,
    String? displayName,
    String? profileImageUrl,
    String? phoneNumber,
    String? address,
    String? city,
    String? state,
    double? latitude,
    double? longitude,
    UserRole? role,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isEmailVerified,
    bool? isPhoneVerified,
  }) {
    return UserEntity(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      isPhoneVerified: isPhoneVerified ?? this.isPhoneVerified,
    );
  }
}

// Service Entity
class ServiceEntity {
  final String id;
  final String providerId;
  final String title;
  final String description;
  final ServiceCategory category;
  final double basePrice;
  final String? imageUrl;
  final double? rating;
  final int? reviewCount;
  final bool isAvailable;
  final DateTime createdAt;

  ServiceEntity({
    required this.id,
    required this.providerId,
    required this.title,
    required this.description,
    required this.category,
    required this.basePrice,
    this.imageUrl,
    this.rating,
    this.reviewCount,
    this.isAvailable = true,
    required this.createdAt,
  });

  ServiceEntity copyWith({
    String? id,
    String? providerId,
    String? title,
    String? description,
    ServiceCategory? category,
    double? basePrice,
    String? imageUrl,
    double? rating,
    int? reviewCount,
    bool? isAvailable,
    DateTime? createdAt,
  }) {
    return ServiceEntity(
      id: id ?? this.id,
      providerId: providerId ?? this.providerId,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      basePrice: basePrice ?? this.basePrice,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      isAvailable: isAvailable ?? this.isAvailable,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

// Booking Entity
class BookingEntity {
  final String id;
  final String customerId;
  final String serviceProviderId;
  final String serviceId;
  final String serviceName;
  final double servicePrice;
  final BookingStatus status;
  final DateTime bookingDate;
  final String? customerAddress;
  final String? notes;
  final DateTime? scheduledDate;
  final DateTime? completedDate;
  final double? rating;
  final String? reviewText;
  final DateTime createdAt;

  BookingEntity({
    required this.id,
    required this.customerId,
    required this.serviceProviderId,
    required this.serviceId,
    required this.serviceName,
    required this.servicePrice,
    required this.status,
    required this.bookingDate,
    this.customerAddress,
    this.notes,
    this.scheduledDate,
    this.completedDate,
    this.rating,
    this.reviewText,
    required this.createdAt,
  });

  BookingEntity copyWith({
    String? id,
    String? customerId,
    String? serviceProviderId,
    String? serviceId,
    String? serviceName,
    double? servicePrice,
    BookingStatus? status,
    DateTime? bookingDate,
    String? customerAddress,
    String? notes,
    DateTime? scheduledDate,
    DateTime? completedDate,
    double? rating,
    String? reviewText,
    DateTime? createdAt,
  }) {
    return BookingEntity(
      id: id ?? this.id,
      customerId: customerId ?? this.customerId,
      serviceProviderId: serviceProviderId ?? this.serviceProviderId,
      serviceId: serviceId ?? this.serviceId,
      serviceName: serviceName ?? this.serviceName,
      servicePrice: servicePrice ?? this.servicePrice,
      status: status ?? this.status,
      bookingDate: bookingDate ?? this.bookingDate,
      customerAddress: customerAddress ?? this.customerAddress,
      notes: notes ?? this.notes,
      scheduledDate: scheduledDate ?? this.scheduledDate,
      completedDate: completedDate ?? this.completedDate,
      rating: rating ?? this.rating,
      reviewText: reviewText ?? this.reviewText,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

// Payment Entity
class PaymentEntity {
  final String id;
  final String bookingId;
  final String userId;
  final double amount;
  final PaymentStatus status;
  final String? transactionId;
  final String? paymentMethod;
  final DateTime createdAt;
  final DateTime? updatedAt;

  PaymentEntity({
    required this.id,
    required this.bookingId,
    required this.userId,
    required this.amount,
    required this.status,
    this.transactionId,
    this.paymentMethod,
    required this.createdAt,
    this.updatedAt,
  });

  PaymentEntity copyWith({
    String? id,
    String? bookingId,
    String? userId,
    double? amount,
    PaymentStatus? status,
    String? transactionId,
    String? paymentMethod,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PaymentEntity(
      id: id ?? this.id,
      bookingId: bookingId ?? this.bookingId,
      userId: userId ?? this.userId,
      amount: amount ?? this.amount,
      status: status ?? this.status,
      transactionId: transactionId ?? this.transactionId,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

// Message Entity
class MessageEntity {
  final String id;
  final String senderId;
  final String receiverId;
  final String text;
  final DateTime timestamp;
  final bool isRead;

  MessageEntity({
    required this.id,
    required this.senderId,
    required this.receiverId,
    required this.text,
    required this.timestamp,
    this.isRead = false,
  });

  MessageEntity copyWith({
    String? id,
    String? senderId,
    String? receiverId,
    String? text,
    DateTime? timestamp,
    bool? isRead,
  }) {
    return MessageEntity(
      id: id ?? this.id,
      senderId: senderId ?? this.senderId,
      receiverId: receiverId ?? this.receiverId,
      text: text ?? this.text,
      timestamp: timestamp ?? this.timestamp,
      isRead: isRead ?? this.isRead,
    );
  }
}
