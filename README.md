# 🛍️ DummyShop

A cross platform Flutter E Commerce Application built using the DummyJSON API. The project includes authentication, product browsing, shopping cart, recipes, posts, comments, profile management, and a responsive Flutter Web admin dashboard.

## 📱 Features
- 🔐 User Authentication
- 🔍 Product Browsing & Selection
- 🍳 Recipe Browser & Details
- 💬 Community Posts
- 💻 Admin Dashboard

## 🏛️ Architecture

This project follows Uncle Bob's Clean Code Architecture, separating UI, business logic, and data access dividing the application into three layers for each feature

### 🎨 Presentation
- Screens
- Widgets
- Providers

### 🧠 Domain
- Entities
- Repository Interfaces
- Use Cases
  
### 💾 Data
- Models
- Data Sources
- Repository Implementations

## 🌊 State Management

This project uses Riverpod for state management due to its Compile time safety, Separation of business logic, Easy state sharing and Scalable architecture. 

## 🚀 Setup Instructions

1️⃣ Clone the repository
git clone <repository-url>

2️⃣ Navigate into the project
cd dummy_shop

3️⃣ Install dependencies
flutter pub get

4️⃣ Run the mobile application
flutter run

5️⃣ Run Flutter Web (Admin Dashboard)
flutter run -d chrome
