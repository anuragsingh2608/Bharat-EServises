# 📱 Urban Clap App - Visual Architecture & Flow

## System Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                    FLUTTER APP (Frontend)                        │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │              Presentation Layer                          │   │
│  │  - Screens, Widgets, UI Components                      │   │
│  │  - Riverpod State Management                            │   │
│  └────────────────────┬─────────────────────────────────────┘   │
│                       │                                          │
│  ┌────────────────────▼─────────────────────────────────────┐   │
│  │              Domain Layer                                │   │
│  │  - Entities (User, Service, Booking, Payment)           │   │
│  │  - Repositories (Abstract)                              │   │
│  │  - Use Cases (Business Logic)                           │   │
│  └────────────────────┬─────────────────────────────────────┘   │
│                       │                                          │
│  ┌────────────────────▼─────────────────────────────────────┐   │
│  │              Data Layer                                  │   │
│  │  - Models (JSON serialization)                          │   │
│  │  - Remote Data Sources (Firestore, APIs)                │   │
│  │  - Repository Implementation                            │   │
│  └────────────────────┬─────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────┘
                       │
                       │ (Network Requests)
                       │
┌─────────────────────────────────────────────────────────────────┐
│                   BACKEND SERVICES                               │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │              Firebase                                     │   │
│  │  - Authentication (Email/Password, Google)              │   │
│  │  - Firestore (NoSQL Database)                           │   │
│  │  - Cloud Storage (Images, Documents)                    │   │
│  │  - Cloud Messaging (Push Notifications)                 │   │
│  │  - Cloud Functions (Backend Logic)                      │   │
│  └──────────────────────────────────────────────────────────┘   │
│                                                                   │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │         Third-Party Integrations                         │   │
│  │  - Google Maps API (Location Services)                   │   │
│  │  - Razorpay (Payment Gateway)                           │   │
│  │  - SMS Gateway (OTP Verification)                        │   │
│  └──────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────┘
```

---

## User Flow Diagram

### Customer Journey

```
┌─────────────┐
│   Start     │
└──────┬──────┘
       │
       ▼
┌─────────────────────────┐
│  Login / Sign Up        │ ← Firebase Auth
└──────┬──────────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│  Select Role: Customer               │
└──────┬──────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│  Home Screen                         │
│  - Browse Service Categories         │
│  - Recent Services                  │
│  - Recommendations                  │
└──────┬──────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│  Search / Browse Services            │
│  - Filter by category, price, rating │
│  - View provider info                │
└──────┬──────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│  Service Detail Page                 │
│  - Provider profile                  │
│  - Ratings & reviews                │
│  - Pricing & availability            │
└──────┬──────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│  Book Service                        │
│  - Select date/time                 │
│  - Confirm address                  │
│  - Add notes/requirements            │
└──────┬──────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│  Payment                             │ ← Razorpay
│  - Enter payment details            │
│  - Confirm payment                  │
└──────┬──────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│  Booking Confirmation                │
│  - Booking ID                        │
│  - Provider assigned                 │
│  - Expected arrival time             │
└──────┬──────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│  Track Booking                       │ ← Real-time Updates
│  - Pending                           │
│  - Accepted by provider              │
│  - In Progress                       │
│  - Completed                         │
└──────┬──────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│  Rate & Review                       │
│  - Give rating (1-5 stars)          │
│  - Write feedback                    │
│  - Submit review                     │
└──────┬──────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│  Chat with Provider                  │
│  - Ask questions                     │
│  - Provide feedback                  │
│  - Schedule follow-up                │
└─────────────────────────────────────┘
```

### Service Provider Journey

```
┌─────────────┐
│   Start     │
└──────┬──────┘
       │
       ▼
┌─────────────────────────┐
│  Login / Sign Up        │ ← Firebase Auth
└──────┬──────────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│  Select Role: Service Provider       │
└──────┬──────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│  Setup Profile                       │
│  - Upload photo                     │
│  - Add experience                   │
│  - Set service areas                │
│  - Add certifications/docs          │
└──────┬──────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│  Create Services                     │
│  - Select category                  │
│  - Add title & description          │
│  - Set pricing                      │
│  - Upload images                    │
└──────┬──────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│  Provider Dashboard                  │
│  - Active services                  │
│  - Pending bookings                 │
│  - Earnings                         │
│  - Ratings                          │
└──────┬──────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│  Receive Booking Request             │ ← Notification
│  - Customer details                 │
│  - Service required                 │
│  - Scheduled time                   │
└──────┬──────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│  Accept/Reject Booking               │
│  - Review customer info             │
│  - Check schedule                   │
└──────┬──────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│  Chat with Customer                  │
│  - Confirm details                  │
│  - Give ETA                         │
└──────┬──────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│  Provide Service                     │
│  - Mark as in-progress              │
│  - Update location (if enabled)     │
│  - Communicate status               │
└──────┬──────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│  Complete Service                    │
│  - Mark as completed                │
│  - Get payment                      │ ← Razorpay
└──────┬──────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│  Receive Review & Rating             │
│  - View customer feedback           │
│  - Update rating score              │
└──────┬──────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────┐
│  Withdraw Earnings                   │
│  - View transaction history         │
│  - Request withdrawal               │
│  - Payment to bank account          │
└─────────────────────────────────────┘
```

---

## Feature Components

### Services Marketplace Feature

```
┌─────────────────────────────────────────────────┐
│           Services Marketplace                   │
├─────────────────────────────────────────────────┤
│                                                 │
│  ┌─────────────────────────────────────────┐   │
│  │  Category Horizontal Scroll              │   │
│  │  [Cleaning] [Plumb] [Electric] [Paint..] │   │
│  └─────────────────────────────────────────┘   │
│                                                 │
│  ┌─────────────────────────────────────────┐   │
│  │  Search Bar + Filter                     │   │
│  │  🔍 Search services...    ☰ Filter      │   │
│  └─────────────────────────────────────────┘   │
│                                                 │
│  ┌─────────────────────────────────────────┐   │
│  │  Service Grid                            │   │
│  │  ┌──────────┐  ┌──────────┐             │   │
│  │  │ Service  │  │ Service  │             │   │
│  │  │ Image    │  │ Image    │             │   │
│  │  │ ⭐⭐⭐⭐⭐ │  │ ⭐⭐⭐⭐  │             │   │
│  │  │ $50      │  │ $75      │             │   │
│  │  └──────────┘  └──────────┘             │   │
│  │                                         │   │
│  │  ┌──────────┐  ┌──────────┐             │   │
│  │  │ Service  │  │ Service  │             │   │
│  │  │ Image    │  │ Image    │             │   │
│  │  │ ⭐⭐⭐   │  │ ⭐⭐⭐⭐⭐ │             │   │
│  │  │ $30      │  │ $100     │             │   │
│  │  └──────────┘  └──────────┘             │   │
│  └─────────────────────────────────────────┘   │
│                                                 │
└─────────────────────────────────────────────────┘
```

### Booking Flow

```
Step 1: Service Selected        Step 2: Date/Time Selection
┌──────────────────┐           ┌──────────────────┐
│ Home Cleaning    │           │ Select Date:     │
│ by John Cleaner  │    →       │ 📅 Dec 25, 2025  │
│ $50/hour         │           │ Select Time:     │
│ ⭐⭐⭐⭐⭐         │           │ ⏰ 10:00 AM - 2:00PM
└──────────────────┘           └──────────────────┘
        │                              │
        ▼                              ▼
Step 3: Address       Step 4: Review & Pay   Step 5: Confirm
┌──────────────────┐  ┌──────────────────┐  ┌──────────────────┐
│ Confirm Address  │  │ Summary:         │  │ ✓ Booking        │
│ 📍 123 Main St   │→ │ Service: $50     │→ │ Confirmed!       │
│ Change Address   │  │ Tax: $5          │  │ ID: BC12345      │
└──────────────────┘  │ Total: $55       │  │ John arriving    │
                      │ 💳 Pay Now       │  │ in 2 hours       │
                      └──────────────────┘  └──────────────────┘
```

---

## Database Schema

### Users Collection
```
users/{userId}
{
  email: "user@example.com"
  displayName: "John Doe"
  role: "customer" | "serviceProvider"
  profileImageUrl: "..."
  phoneNumber: "+1234567890"
  address: "123 Main St, City"
  city: "New York"
  latitude: 40.7128
  longitude: -74.0060
  rating: 4.5
  reviewCount: 25
  createdAt: timestamp
  updatedAt: timestamp
}
```

### Services Collection
```
services/{serviceId}
{
  providerId: "provider123"
  title: "Home Cleaning"
  description: "Professional home cleaning..."
  category: "homeCleaning"
  basePrice: 50.00
  imageUrl: "..."
  rating: 4.8
  reviewCount: 120
  isAvailable: true
  createdAt: timestamp
}
```

### Bookings Collection
```
bookings/{bookingId}
{
  customerId: "customer123"
  serviceProviderId: "provider456"
  serviceId: "service789"
  serviceName: "Home Cleaning"
  servicePrice: 50.00
  status: "pending" | "accepted" | "inProgress" | "completed"
  bookingDate: timestamp
  scheduledDate: timestamp
  customerAddress: "456 Oak Ave, City"
  notes: "Please bring ladder..."
  completedDate: timestamp
  rating: 5.0
  reviewText: "Excellent service!"
  createdAt: timestamp
}
```

---

## Notification Flow

```
┌────────────────────────────────────────────┐
│  Firebase Cloud Messaging (FCM)            │
├────────────────────────────────────────────┤
│                                            │
│  Booking Events:                           │
│  - New booking request  →  [Notification] │
│  - Booking accepted     →  [Notification] │
│  - Provider on the way  →  [Notification] │
│  - Service completed    →  [Notification] │
│  - Review received      →  [Notification] │
│                                            │
│  Payment Events:                           │
│  - Payment successful   →  [Notification] │
│  - Payment failed       →  [Notification] │
│                                            │
│  Message Events:                           │
│  - New message          →  [Notification] │
│                                            │
└────────────────────────────────────────────┘
```

---

## Real-time Updates

```
┌──────────────┐
│  Firestore   │
│  Listeners   │
└────────┬─────┘
         │
    ┌────┴──────────────┬──────────────┐
    │                   │              │
    ▼                   ▼              ▼
┌─────────────┐  ┌─────────────┐  ┌──────────────┐
│ Booking     │  │ Message     │  │ Notification │
│ Status      │  │ Updates     │  │ State        │
│ Changes     │  │ (Real-time) │  │ Changes      │
└──────┬──────┘  └──────┬──────┘  └───────┬──────┘
       │                │                 │
       ▼                ▼                 ▼
   ┌────────────────────────────────────────────┐
   │     Riverpod State Management              │
   │   (Automatic UI Updates)                   │
   └────────────────────────────────────────────┘
       │
       ▼
   ┌────────────────────────────────────────────┐
   │     Flutter Widgets (Auto Rebuild)         │
   │   (User sees updates instantly)            │
   └────────────────────────────────────────────┘
```

---

## Payment Flow

```
┌─────────────────┐
│ User Initiates  │
│ Payment         │
└────────┬────────┘
         │
         ▼
┌───────────────────────────┐
│  Razorpay Payment Page    │
│  - Card Entry             │
│  - OTP Verification       │
│  - Payment Processing     │
└────────┬──────────────────┘
         │
    ┌────┴─────────┐
    │              │
    ▼              ▼
Success          Failure
    │              │
    ▼              ▼
┌──────────┐   ┌──────────┐
│ Payment  │   │ Payment  │
│ Captured │   │ Failed   │
│ Create   │   │ Retry    │
│ Booking  │   │ Option   │
└──────────┘   └──────────┘
    │
    ▼
┌──────────────────┐
│ Notification     │
│ Sent to Both     │
│ Customer &       │
│ Provider         │
└──────────────────┘
```

---

## You Now Have Complete Architecture For:

✅ **3-Tier Architecture**
- Presentation (UI)
- Domain (Business Logic)
- Data (Backend Integration)

✅ **Real-time Features**
- Firestore listeners
- WebSocket support
- Push notifications

✅ **State Management**
- Riverpod providers
- Automatic UI updates
- Error handling

✅ **Security**
- Firebase authentication
- Firestore security rules
- Encrypted communications

✅ **Scalability**
- Modular feature structure
- Easy to add new features
- Easy to maintain code

---

**Your app is architecturally ready for production!** 🎉
