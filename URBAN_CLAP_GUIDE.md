# Urban Clap-like App: Implementation Guide

## Project Overview
This is a service marketplace platform where customers can book various services from verified service providers, similar to Urban Clap, TaskRabbit, or Handyman apps.

## Key Features

### 1. Authentication & User Roles
- **Customers**: Browse services, book providers, make payments, leave reviews
- **Service Providers**: Offer services, manage bookings, receive payments
- **Admin**: Dashboard to manage users, services, and disputes

### 2. Marketplace
- **Service Categories**: Home Cleaning, Plumbing, Electrical, Carpentry, Painting, Appliances, Tutoring, etc.
- **Service Listings**: Browse services with ratings and pricing
- **Search & Filter**: Find services by location, category, rating

### 3. Booking System
- **Request Booking**: Customers request services with date/time
- **Booking Status**: Pending → Accepted → In Progress → Completed
- **Real-time Updates**: Notifications for booking status changes

### 4. Payment Integration
- **Multiple Payment Methods**: Credit Card, UPI, Wallet
- **Secure Transactions**: Razorpay/Stripe integration
- **Payment Tracking**: Invoice and payment history

### 5. Ratings & Reviews
- **Post-Service Reviews**: Customers rate providers (1-5 stars)
- **Review Text**: Detailed feedback
- **Provider Rating**: Average rating displayed on profile

### 6. Location Services
- **Service Area**: Providers define service areas
- **Maps Integration**: Google Maps for location tracking
- **Distance Calculation**: Show nearest providers

### 7. Messaging
- **In-app Chat**: Direct communication between customer and provider
- **Real-time Messages**: Firestore listeners for instant updates
- **Message History**: Persistent chat history

### 8. Notifications
- **Push Notifications**: Firebase Cloud Messaging
- **Booking Updates**: Acceptance, start, completion notifications
- **Payment Alerts**: Payment confirmation notifications

---

## Firestore Database Structure

```
users/
  {userId}/
    - email: string
    - displayName: string
    - role: "customer" | "serviceProvider" | "admin"
    - profileImageUrl: string
    - phoneNumber: string
    - address: string
    - city: string
    - latitude: number
    - longitude: number
    - rating: number
    - reviewCount: number
    - createdAt: timestamp

services/
  {serviceId}/
    - providerId: string
    - title: string
    - description: string
    - category: string
    - basePrice: number
    - imageUrl: string
    - rating: number
    - reviewCount: number
    - isAvailable: boolean
    - createdAt: timestamp

bookings/
  {bookingId}/
    - customerId: string
    - serviceProviderId: string
    - serviceId: string
    - serviceName: string
    - servicePrice: number
    - status: "pending" | "accepted" | "inProgress" | "completed" | "cancelled"
    - bookingDate: timestamp
    - scheduledDate: timestamp
    - customerAddress: string
    - notes: string
    - completedDate: timestamp
    - rating: number
    - reviewText: string
    - createdAt: timestamp

payments/
  {paymentId}/
    - bookingId: string
    - userId: string
    - amount: number
    - status: "pending" | "completed" | "failed" | "refunded"
    - transactionId: string
    - paymentMethod: string
    - createdAt: timestamp
    - updatedAt: timestamp

messages/
  {conversationId}/
    - messages/
      {messageId}/
        - senderId: string
        - receiverId: string
        - text: string
        - timestamp: timestamp
        - isRead: boolean

reviews/
  {reviewId}/
    - bookingId: string
    - serviceProviderId: string
    - customerId: string
    - rating: number
    - text: string
    - createdAt: timestamp
```

---

## Implementation Phases

### Phase 1: User Management (Complete ✓)
- ✓ User authentication (email/password)
- ✓ User roles (customer/provider)
- ✓ Profile management
- ✓ Location storage

### Phase 2: Services Marketplace
- [ ] Service CRUD operations
- [ ] Service categories
- [ ] Search and filter
- [ ] Service provider profiles

### Phase 3: Booking System
- [ ] Create booking request
- [ ] Accept/reject bookings
- [ ] Booking status tracking
- [ ] Real-time updates

### Phase 4: Payment Integration
- [ ] Razorpay/Stripe integration
- [ ] Payment processing
- [ ] Invoice generation
- [ ] Payment history

### Phase 5: Ratings & Reviews
- [ ] Post-service review
- [ ] Rating calculation
- [ ] Review display on profile

### Phase 6: Messaging System
- [ ] Create conversation
- [ ] Send/receive messages
- [ ] Real-time message updates
- [ ] Message notifications

### Phase 7: Notifications
- [ ] Firebase Cloud Messaging setup
- [ ] Booking notifications
- [ ] Payment notifications
- [ ] Message notifications

### Phase 8: Optimization
- [ ] Performance optimization
- [ ] Testing (Unit, Widget, Integration)
- [ ] Deployment to Play Store

---

## Dependencies (Already in pubspec.yaml)
- **State Management**: Riverpod
- **Firebase**: Core, Auth, Firestore, Storage, Messaging
- **Maps**: google_maps_flutter
- **Payment**: razorpay_flutter
- **UI**: Material 3, Google Fonts
- **Utilities**: get_it, logger, dartz

---

## Folder Structure
```
lib/
├── core/
│   ├── constants/
│   ├── theme/
│   ├── utils/
│   ├── entities/          ← Core domain entities
│   └── di/
├── features/
│   ├── auth/              ← User authentication (Complete)
│   ├── services/          ← Service marketplace
│   │   ├── domain/
│   │   ├── data/
│   │   └── presentation/
│   ├── bookings/          ← Booking system
│   │   ├── domain/
│   │   ├── data/
│   │   └── presentation/
│   ├── payments/          ← Payment integration
│   ├── profile/           ← User profile
│   ├── messages/          ← Messaging system
│   ├── home/              ← Home screen
│   └── admin/             ← Admin dashboard
└── widgets/               ← Shared UI components
```

---

## Next Steps

1. **Update pubspec.yaml** with additional dependencies:
   ```yaml
   google_maps_flutter: ^2.5.0
   razorpay_flutter: ^1.3.7
   firebase_messaging: ^14.7.0
   ```

2. **Implement Phase 2: Services Marketplace**
   - Create service entities and models
   - Build service repository
   - Create services screen with grid/list view

3. **Implement booking flow**
   - Create booking request UI
   - Add booking status tracking
   - Real-time updates

4. **Integrate payments**
   - Setup Razorpay/Stripe
   - Create payment flow

5. **Add messaging & notifications**
   - Implement chat UI
   - Setup Firebase Cloud Messaging

---

## Configuration Required

### Firebase Setup
```bash
flutterfire configure
```

### Google Maps API
1. Get API key from Google Cloud Console
2. Add to `android/app/src/main/AndroidManifest.xml`
3. Configure `ios/Runner/Info.plist`

### Razorpay Setup
1. Create Razorpay account
2. Get API keys
3. Add to `lib/core/constants/app_constants.dart`

---

## Testing & Deployment

### Testing Providers
- Unit tests for repositories and use cases
- Widget tests for UI components
- Integration tests for complete flows

### Deployment
- Build APK: `flutter build apk`
- Build Play Store bundle: `flutter build appbundle`
- App signing and Play Store submission

---

## Additional Features (Future)
- Push notifications for booking updates
- In-app payment wallet
- Provider verification system
- Support/complaint management
- Analytics dashboard
- Referral system
- Subscription plans
