# 📋 Sample Data - Ready to Copy/Paste to Firestore

## How to Add Services to Firestore

### Method 1: Firebase Console (Easiest)

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Select Your Project
3. Navigate to **Firestore Database**
4. Click **Create Collection** → Name: `services`
5. Click **Add Document**
6. Copy-paste the JSON below into the document

---

## 📝 Sample Services (Copy-Paste)

### Service 1: Home Cleaning

```json
{
  "providerId": "provider001",
  "title": "Professional Home Cleaning",
  "description": "Complete home cleaning service. Includes dusting, vacuuming, mopping, bathroom cleaning, kitchen cleaning. All eco-friendly products used.",
  "category": "homeCleaning",
  "basePrice": 499.99,
  "imageUrl": "https://images.unsplash.com/photo-1527857050613-fd1b2b479ee5?w=400",
  "rating": 4.8,
  "reviewCount": 150,
  "isAvailable": true,
  "createdAt": "2025-01-10T10:00:00Z"
}
```

**Settings**:
- Document ID: `service001`
- providerID: string
- title: string
- description: string
- category: string
- basePrice: number
- imageUrl: string
- rating: number
- reviewCount: number
- isAvailable: boolean
- createdAt: timestamp

---

### Service 2: Plumbing

```json
{
  "providerId": "provider002",
  "title": "24/7 Emergency Plumbing",
  "description": "Fast and reliable plumbing services. Leak detection, pipe replacement, toilet repair, water heater installation. Licensed and insured.",
  "category": "plumbing",
  "basePrice": 399.99,
  "imageUrl": "https://images.unsplash.com/photo-1581092918056-0c4c3acd3789?w=400",
  "rating": 4.6,
  "reviewCount": 120,
  "isAvailable": true,
  "createdAt": "2025-01-12T11:00:00Z"
}
```

**Document ID**: `service002`

---

### Service 3: Electrical Work

```json
{
  "providerId": "provider003",
  "title": "Professional Electrical Services",
  "description": "Expert electrical installation and repair. Wiring, circuit breaker installation, electrical appliance repair. Safety certified technician.",
  "category": "electrical",
  "basePrice": 599.99,
  "imageUrl": "https://images.unsplash.com/photo-1621905167918-48416bd8575a?w=400",
  "rating": 4.7,
  "reviewCount": 98,
  "isAvailable": true,
  "createdAt": "2025-01-11T12:00:00Z"
}
```

**Document ID**: `service003`

---

### Service 4: Carpentry

```json
{
  "providerId": "provider004",
  "title": "Custom Carpentry & Furniture",
  "description": "Custom furniture making and carpentry services. Wardrobes, shelves, cabinets, door repairs. Premium quality wood and craftsmanship.",
  "category": "carpentry",
  "basePrice": 699.99,
  "imageUrl": "https://images.unsplash.com/photo-1503387762-592deb58ef4e?w=400",
  "rating": 4.9,
  "reviewCount": 87,
  "isAvailable": true,
  "createdAt": "2025-01-13T13:00:00Z"
}
```

**Document ID**: `service004`

---

### Service 5: Painting

```json
{
  "providerId": "provider005",
  "title": "Interior & Exterior Painting",
  "description": "Professional painting service for homes and offices. Wall painting, door/window painting, texture painting. High-quality paint brands used.",
  "category": "painting",
  "basePrice": 349.99,
  "imageUrl": "https://images.unsplash.com/photo-1562259949-260bbb08126f?w=400",
  "rating": 4.5,
  "reviewCount": 110,
  "isAvailable": true,
  "createdAt": "2025-01-14T14:00:00Z"
}
```

**Document ID**: `service005`

---

### Service 6: Appliance Repair

```json
{
  "providerId": "provider006",
  "title": "Home Appliance Repair",
  "description": "Repair services for all home appliances. Washing machine, refrigerator, microwave, AC, water heater. Same-day service available.",
  "category": "appliances",
  "basePrice": 449.99,
  "imageUrl": "https://images.unsplash.com/photo-1552321554-5fefe8c9ef14?w=400",
  "rating": 4.4,
  "reviewCount": 95,
  "isAvailable": true,
  "createdAt": "2025-01-15T15:00:00Z"
}
```

**Document ID**: `service006`

---

### Service 7: Online Tutoring

```json
{
  "providerId": "provider007",
  "title": "Math & Science Tutoring",
  "description": "Expert online tutoring for students. Mathematics, Physics, Chemistry coaching. Personalized lessons and study materials provided.",
  "category": "tutoring",
  "basePrice": 299.99,
  "imageUrl": "https://images.unsplash.com/photo-1516534775068-bb57c311cc53?w=400",
  "rating": 4.8,
  "reviewCount": 156,
  "isAvailable": true,
  "createdAt": "2025-01-16T16:00:00Z"
}
```

**Document ID**: `service007`

---

### Service 8: General Services

```json
{
  "providerId": "provider008",
  "title": "Handyman Services",
  "description": "General handyman services for all household needs. Fixture installation, hole drilling, shelving, and more.",
  "category": "other",
  "basePrice": 249.99,
  "imageUrl": "https://images.unsplash.com/photo-1503387762-592deb58ef4e?w=400",
  "rating": 4.3,
  "reviewCount": 67,
  "isAvailable": true,
  "createdAt": "2025-01-17T17:00:00Z"
}
```

**Document ID**: `service008`

---

## ✅ Quick Setup Steps

### Step 1: Create Collection
```
Firestore → + Create Collection → "services"
```

### Step 2: Add First Document
```
Collection: services → + Add Document

Copy the JSON from Service 1 above
Paste it into the document editor
Set Document ID: service001
Save
```

### Step 3: Repeat for All Services
```
Repeat Step 2 for services 2-8
```

### Step 4: Verify in App
```
Run: flutter run
Login
Navigate to Services
You should see all 8 services!
```

---

## 🔍 Field Explanations

| Field | Type | Example | Notes |
|-------|------|---------|-------|
| `providerId` | String | "provider001" | Links to service provider |
| `title` | String | "Professional Home Cleaning" | Service name |
| `description` | String | "Complete home cleaning..." | Service details |
| `category` | String | "homeCleaning" | Must match enum values |
| `basePrice` | Number | 499.99 | Price in rupees |
| `imageUrl` | String | "https://..." | Image link (optional) |
| `rating` | Number | 4.8 | 0-5 star rating |
| `reviewCount` | Number | 150 | Number of reviews |
| `isAvailable` | Boolean | true | Service availability |
| `createdAt` | Timestamp | 2025-01-10T10:00:00Z | Creation date (ISO 8601) |

---

## 🎨 Category Values

Must use these exact values:

```
"homeCleaning"
"plumbing"
"electrical"
"carpentry"
"painting"
"appliances"
"tutoring"
"other"
```

---

## 🖼️ Image URLs (Optional)

You can use any image URL. Here are free options:

- **Unsplash**: https://unsplash.com/
- **Pexels**: https://www.pexels.com/
- **Firebase Storage**: Upload your own images

Leave `imageUrl` empty or null if you don't have images.

---

## 📱 Test in App

### After adding services:

1. **Open app** → `flutter run`
2. **Login** with your test account
3. **Navigate** to Services tab
4. **See all 8 services** in grid view
5. **Filter by category** using chips
6. **Search services** using search bar
7. **View details** by tapping a service card

---

## 🔒 Firestore Security Rules

Make sure these rules are set:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /services/{document=**} {
      allow read: if request.auth != null;
      allow write: if request.auth.uid == resource.data.providerId;
    }
  }
}
```

**This means:**
- ✅ Users can READ services (if logged in)
- ❌ Only the provider can WRITE/UPDATE their services

---

## 🚨 Common Mistakes

❌ **Don't do this:**
- `"category": "Home Cleaning"` → Should be `"homeCleaning"`
- `"createdAt": "2025-01-10"` → Should be `"2025-01-10T10:00:00Z"`
- `"basePrice": "499.99"` → Should be `499.99` (number, not string)
- `"rating": "4.8"` → Should be `4.8` (number, not string)

✅ **Do this:**
- `"category": "homeCleaning"`
- `"createdAt": "2025-01-10T10:00:00Z"`
- `"basePrice": 499.99`
- `"rating": 4.8`

---

## 🔗 Collection Structure

```
Firestore
├── users/
│   ├── user001/
│   ├── user002/
│   └── ...
└── services/  ← Add your services here
    ├── service001/ (Home Cleaning)
    ├── service002/ (Plumbing)
    ├── service003/ (Electrical)
    ├── service004/ (Carpentry)
    ├── service005/ (Painting)
    ├── service006/ (Appliances)
    ├── service007/ (Tutoring)
    └── service008/ (Handyman)
```

---

## 💡 Tips

1. **Start Simple**: Add 2-3 services first, then add more
2. **Test Categories**: Add services for each category to test filtering
3. **Test Search**: Use varied titles/descriptions to test search
4. **Test Images**: Some with images, some without
5. **Test Ratings**: Use different ratings (4.3, 4.5, 4.8, etc.)

---

## 📊 What You'll See

After adding services:

```
Home Screen
├── Search Bar [Search services...]
├── Categories: All | Home Cleaning | Plumbing | ...
└── Services Grid:
    ├─ Professional Home Cleaning (⭐4.8)
    ├─ 24/7 Emergency Plumbing (⭐4.6)
    ├─ Professional Electrical Services (⭐4.7)
    ├─ Custom Carpentry & Furniture (⭐4.9)
    ├─ Interior & Exterior Painting (⭐4.5)
    ├─ Home Appliance Repair (⭐4.4)
    ├─ Math & Science Tutoring (⭐4.8)
    └─ Handyman Services (⭐4.3)
```

---

## ✨ Next: Test Features

After adding services, test:

✅ Browse all services  
✅ Filter by "Home Cleaning" → Only shows home cleaning services  
✅ Filter by "Plumbing" → Only shows plumbing services  
✅ Search "cleaning" → Shows home cleaning service  
✅ Search "repair" → Shows appliance repair service  
✅ Tap a service → Opens detail screen  
✅ See rating, price, availability  
✅ Dark mode toggle → See both themes  

---

**Ready?** Add these services now and test your app! 🚀

