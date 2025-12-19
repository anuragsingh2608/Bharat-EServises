import '../../../../core/entities/app_entities.dart';

class BookingModel extends BookingEntity {
  BookingModel({
    required super.id,
    required super.customerId,
    required super.serviceProviderId,
    required super.serviceId,
    required super.serviceName,
    required super.servicePrice,
    required super.status,
    required super.bookingDate,
    super.customerAddress,
    super.notes,
    super.scheduledDate,
    super.completedDate,
    super.rating,
    super.reviewText,
    required super.createdAt,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'] as String,
      customerId: json['customerId'] as String,
      serviceProviderId: json['serviceProviderId'] as String,
      serviceId: json['serviceId'] as String,
      serviceName: json['serviceName'] as String,
      servicePrice: (json['servicePrice'] as num).toDouble(),
      status: _parseBookingStatusFromString(json['status'] as String),
      bookingDate: DateTime.parse(json['bookingDate'] as String),
      customerAddress: json['customerAddress'] as String?,
      notes: json['notes'] as String?,
      scheduledDate: json['scheduledDate'] != null
          ? DateTime.parse(json['scheduledDate'] as String)
          : null,
      completedDate: json['completedDate'] != null
          ? DateTime.parse(json['completedDate'] as String)
          : null,
      rating: json['rating'] != null ? (json['rating'] as num).toDouble() : null,
      reviewText: json['reviewText'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  factory BookingModel.fromEntity(BookingEntity entity) {
    return BookingModel(
      id: entity.id,
      customerId: entity.customerId,
      serviceProviderId: entity.serviceProviderId,
      serviceId: entity.serviceId,
      serviceName: entity.serviceName,
      servicePrice: entity.servicePrice,
      status: entity.status,
      bookingDate: entity.bookingDate,
      customerAddress: entity.customerAddress,
      notes: entity.notes,
      scheduledDate: entity.scheduledDate,
      completedDate: entity.completedDate,
      rating: entity.rating,
      reviewText: entity.reviewText,
      createdAt: entity.createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customerId': customerId,
      'serviceProviderId': serviceProviderId,
      'serviceId': serviceId,
      'serviceName': serviceName,
      'servicePrice': servicePrice,
      'status': status.toString().split('.').last,
      'bookingDate': bookingDate.toIso8601String(),
      'customerAddress': customerAddress,
      'notes': notes,
      'scheduledDate': scheduledDate?.toIso8601String(),
      'completedDate': completedDate?.toIso8601String(),
      'rating': rating,
      'reviewText': reviewText,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  static BookingStatus _parseBookingStatusFromString(String statusString) {
    switch (statusString) {
      case 'pending':
        return BookingStatus.pending;
      case 'accepted':
        return BookingStatus.accepted;
      case 'inProgress':
        return BookingStatus.inProgress;
      case 'completed':
        return BookingStatus.completed;
      case 'cancelled':
        return BookingStatus.cancelled;
      default:
        return BookingStatus.pending;
    }
  }
}
