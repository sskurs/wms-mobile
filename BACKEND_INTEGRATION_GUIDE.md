# Backend Integration Guide

## 🔌 API Configuration

**Base URL:** `https://dev.wmsapi.propixtech.in/api`

The application is now configured to connect to your backend API. All API calls will use this base URL.

---

## 📋 Expected API Endpoints

Your backend should provide the following endpoints:

### 1. **Authentication Endpoints**

#### Login
- **Method:** `POST`
- **Endpoint:** `/auth/login`
- **Request Body:**
  ```json
  {
    "email": "user@example.com",
    "password": "password123"
  }
  ```
- **Expected Response (Success - 200/201):**
  ```json
  {
    "token": "jwt_token_here",
    "user": {
      "id": "user_id",
      "name": "John Doe",
      "email": "user@example.com",
      "phone": "+1234567890",
      "role": "admin",
      "isActive": true,
      "createdAt": "2024-01-01T00:00:00Z",
      "lastLogin": "2024-01-15T10:30:00Z"
    }
  }
  ```
- **Error Response (400+):**
  ```json
  {
    "message": "Invalid credentials"
  }
  ```

#### Register
- **Method:** `POST`
- **Endpoint:** `/auth/register`
- **Request Body:**
  ```json
  {
    "name": "John Doe",
    "email": "user@example.com",
    "password": "password123"
  }
  ```

#### Logout
- **Method:** `POST`
- **Endpoint:** `/auth/logout`
- **Headers:** `Authorization: Bearer {token}`
- **Response:** `{ "message": "Logged out successfully" }`

#### Refresh Token
- **Method:** `POST`
- **Endpoint:** `/auth/refresh`
- **Headers:** `Authorization: Bearer {token}`
- **Response:** `{ "token": "new_jwt_token" }`

---

### 2. **User Profile Endpoints**

#### Get Current User Profile
- **Method:** `GET`
- **Endpoint:** `/user/profile`
- **Headers:** `Authorization: Bearer {token}`
- **Response:** User object (same as login response)

#### Update User Profile
- **Method:** `PUT`
- **Endpoint:** `/user/profile`
- **Headers:** `Authorization: Bearer {token}`
- **Request Body:**
  ```json
  {
    "name": "Updated Name",
    "phone": "+1234567890"
  }
  ```

---

### 3. **Inventory Endpoints**

#### Get Inventory Items (with pagination)
- **Method:** `GET`
- **Endpoint:** `/inventory`
- **Query Parameters:**
  - `page`: Page number (default: 1)
  - `pageSize`: Items per page (default: 20)
  - `search`: Search query (optional)
- **Headers:** `Authorization: Bearer {token}`
- **Expected Response (200):**
  ```json
  {
    "data": [
      {
        "id": "item_id",
        "sku": "SKU001",
        "name": "Product Name",
        "description": "Product description",
        "quantity": 100,
        "reorderLevel": 20,
        "unit": "pieces",
        "price": 99.99,
        "location": "A1-01",
        "lastUpdated": "2024-01-15T10:30:00Z"
      }
    ],
    "currentPage": 1,
    "totalPages": 5,
    "totalItems": 95,
    "pageSize": 20
  }
  ```

#### Get Single Item
- **Method:** `GET`
- **Endpoint:** `/inventory/{id}`
- **Headers:** `Authorization: Bearer {token}`

#### Create Item
- **Method:** `POST`
- **Endpoint:** `/inventory`
- **Headers:** `Authorization: Bearer {token}`
- **Request Body:**
  ```json
  {
    "sku": "SKU002",
    "name": "New Product",
    "description": "Description",
    "quantity": 50,
    "reorderLevel": 10,
    "unit": "pieces",
    "price": 49.99,
    "location": "A2-01"
  }
  ```

#### Update Item
- **Method:** `PUT`
- **Endpoint:** `/inventory/{id}`
- **Headers:** `Authorization: Bearer {token}`

#### Delete Item
- **Method:** `DELETE`
- **Endpoint:** `/inventory/{id}`
- **Headers:** `Authorization: Bearer {token}`
- **Response:** `{ "message": "Item deleted successfully" }`

#### Update Quantity
- **Method:** `PATCH`
- **Endpoint:** `/inventory/{id}/quantity`
- **Headers:** `Authorization: Bearer {token}`
- **Request Body:**
  ```json
  {
    "quantity": 75
  }
  ```

---

## 🧪 Testing the Connection

### Option 1: Using cURL (Command Line)

Test login endpoint:
```bash
curl -X POST https://dev.wmsapi.propixtech.in/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "password123"
  }'
```

### Option 2: Using Postman

1. Create new POST request to `https://dev.wmsapi.propixtech.in/api/auth/login`
2. Set Content-Type header to `application/json`
3. Set body to:
   ```json
   {
     "email": "test@example.com",
     "password": "password123"
   }
   ```
4. Click Send and verify response

### Option 3: Run the Flutter App

1. Open `login_screen.dart` in VS Code
2. Run the app: `flutter run`
3. Enter credentials and tap Login
4. Check Logcat/Console for API response logs

---

## 🔐 Authentication Flow

1. **User enters credentials** on login screen
2. **POST request sent** to `/auth/login` with email and password
3. **Backend validates** credentials
4. **Response includes:**
   - JWT token (stored in device local storage via Hive)
   - User object (stored in device local storage)
5. **Token automatically added** to all future API requests
6. **User navigated to home screen** on success
7. **Error dialog shown** if login fails

---

## 📝 Headers

All authenticated endpoints require the authorization header:

```
Authorization: Bearer {jwt_token}
```

This is **automatically added** by the `HttpService` after successful login.

---

## 🔍 Debugging

### Check API URL Configuration
File: `lib/constants/app_constants.dart`
```dart
static const String baseUrl = 'https://dev.wmsapi.propixtech.in/api';
```

### View Network Logs
The `HttpService` logs all requests and responses. Check the terminal/console output for:
- Request URL and method
- Request body
- Response status
- Response body

### Common Issues

| Issue | Solution |
|-------|----------|
| "Connection refused" | Verify backend is running at the correct URL |
| "Invalid credentials" | Check email/password are correct in test account |
| "Token not found" | Ensure login API returns `token` and `user` fields |
| "CORS error" | Backend must allow requests from Flutter app origin |
| "SSL certificate error" | Check HTTPS certificate is valid (dev env acceptable) |

---

## 🚀 Next Steps

1. **Verify API endpoints** exist on your backend
2. **Test login** with valid credentials
3. **Connect HomeScreen** to inventory API (see `QUICK_START.md`)
4. **Implement remaining repositories** for full CRUD
5. **Add error handling** for specific API errors

---

## 📚 Related Files

- `lib/main.dart` - AuthProvider initialization
- `lib/screens/login_screen.dart` - Login UI connected to provider
- `lib/providers/auth_provider.dart` - State management for auth
- `lib/repositories/auth_repository.dart` - API calls for auth
- `lib/services/http_service.dart` - HTTP client with Dio
- `lib/constants/app_constants.dart` - API configuration

---

**Last Updated:** November 12, 2025
