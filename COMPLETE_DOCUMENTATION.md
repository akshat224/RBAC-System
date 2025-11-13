# 📚 RBAC MERN Application - Complete Documentation

## 🛠️ Technology Stack

### Backend Technologies
- **Node.js** - JavaScript runtime environment
- **Express.js** - Web application framework
- **MongoDB** - NoSQL database
- **Mongoose** - MongoDB object modeling
- **JWT** - JSON Web Tokens for authentication
- **bcrypt** - Password hashing
- **Winston** - Logging library
- **Jest** - Testing framework

### Frontend Technologies
- **React.js** - UI library
- **Vite** - Build tool and dev server
- **React Router** - Client-side routing
- **CSS3** - Styling

### Security & Middleware
- **Helmet** - Security headers
- **CORS** - Cross-origin resource sharing
- **express-validator** - Input validation
- **express-rate-limit** - Rate limiting
- **cookie-parser** - Cookie handling

## 📁 Project Architecture

```
rbac-mern/
├── backend/                 # Express.js API Server
│   ├── config/             # Configuration files
│   ├── middleware/         # Custom middleware
│   ├── models/            # Database models
│   ├── routes/            # API routes
│   ├── utils/             # Utility functions
│   ├── scripts/           # Database scripts
│   └── tests/             # Test files
├── frontend/              # React.js Application
│   └── src/               # Source files
└── docs/                  # Documentation
```

## 🔐 RBAC (Role-Based Access Control) Theory

### What is RBAC?
RBAC is a security model that restricts system access based on user roles. Users are assigned roles, and roles have specific permissions.

### RBAC Components:
1. **Users** - Individual accounts
2. **Roles** - Job functions (Admin, Editor, Viewer)
3. **Permissions** - Specific actions (create, read, update, delete)
4. **Resources** - Protected data/endpoints

### Permission Matrix:
| Role   | Create Posts | Read Posts | Update Posts | Delete Posts | Manage Users |
|--------|-------------|------------|--------------|--------------|--------------|
| Admin  | ✅          | ✅         | ✅ (All)     | ✅           | ✅           |
| Editor | ✅          | ✅         | ✅ (Own)     | ❌           | ❌           |
| Viewer | ❌          | ✅         | ❌           | ❌           | ❌           |

## 📄 File-by-File Explanation

### Backend Files

#### `server.js` - Main Server File
```javascript
// Purpose: Entry point, sets up Express server
// Technologies: Express.js, middleware setup
// Theory: Creates HTTP server, applies middleware in order
```
- Initializes Express application
- Connects to MongoDB
- Sets up middleware (CORS, Helmet, Rate limiting)
- Defines API routes
- Starts server on specified port

#### `config/roles.js` - Role Configuration
```javascript
// Purpose: Defines role-permission matrix
// Theory: Centralized permission management
```
- Maps roles to permissions
- Used by authorization middleware
- Easy to modify permissions

#### `middleware/auth.js` - Authentication Middleware
```javascript
// Purpose: JWT token verification
// Technologies: jsonwebtoken, bcrypt
// Theory: Stateless authentication using tokens
```
- Verifies JWT access tokens
- Extracts user info from token
- Handles token expiration
- Protects routes requiring authentication

#### `middleware/authorize.js` - Authorization Middleware
```javascript
// Purpose: Permission checking
// Theory: RBAC enforcement at API level
```
- Checks if user has required permissions
- Implements ownership checks (users can only edit their own posts)
- Logs authorization attempts
- Returns 403 for unauthorized access

#### `middleware/validation.js` - Input Validation
```javascript
// Purpose: Request data validation
// Technologies: express-validator
// Theory: Prevent malicious/invalid data
```
- Validates request parameters
- Sanitizes input data
- Prevents SQL injection, XSS
- Returns validation errors

#### `models/User.js` - User Data Model
```javascript
// Purpose: User schema definition
// Technologies: Mongoose, bcrypt
// Theory: Data modeling and password security
```
- Defines user structure (username, password, role)
- Hashes passwords before saving
- Provides password comparison method
- Mongoose schema with validation

#### `models/Post.js` - Post Data Model
```javascript
// Purpose: Post schema definition
// Theory: Content management with ownership
```
- Defines post structure (title, content, author)
- Links posts to users (ownership)
- Timestamps for creation/updates

#### `models/Audit.js` - Audit Log Model
```javascript
// Purpose: Security audit logging
// Theory: Compliance and security monitoring
```
- Logs user actions
- Tracks authorization failures
- Compliance requirements
- Security incident investigation

#### `routes/auth.js` - Authentication Routes
```javascript
// Purpose: Login/logout endpoints
// Technologies: JWT, cookies
// Theory: Stateless authentication with refresh tokens
```
- `POST /login` - User authentication
- `POST /refresh` - Token renewal
- `POST /logout` - Session termination
- Uses httpOnly cookies for refresh tokens

#### `routes/posts.js` - Post Management Routes
```javascript
// Purpose: CRUD operations for posts
// Theory: Resource-based API with RBAC
```
- `GET /posts` - List posts (requires read permission)
- `POST /posts` - Create post (requires create permission)
- `PUT /posts/:id` - Update post (requires update + ownership)
- `DELETE /posts/:id` - Delete post (requires delete permission)

#### `routes/admin.js` - Admin Routes
```javascript
// Purpose: User management for admins
// Theory: Administrative functions with strict access control
```
- `GET /admin/users` - List all users
- `POST /admin/users` - Create new user
- Only accessible by Admin role

#### `utils/logger.js` - Logging Utility
```javascript
// Purpose: Structured logging
// Technologies: Winston
// Theory: Centralized logging for debugging and monitoring
```
- Different log levels (info, warn, error)
- Structured JSON logging
- File and console output
- Correlation IDs for request tracing

#### `utils/metrics.js` - Metrics Collection
```javascript
// Purpose: Application metrics
// Theory: Performance monitoring and analytics
```
- Tracks API usage
- Authorization success/failure rates
- System health metrics
- Performance monitoring

#### `scripts/seed.js` - Database Seeding
```javascript
// Purpose: Initialize database with test data
// Theory: Development and testing data setup
```
- Creates demo users with different roles
- Generates sample posts
- Ensures consistent test environment

### Frontend Files

#### `src/App.jsx` - Main Application Component
```javascript
// Purpose: Root component with routing
// Technologies: React Router, Context API
// Theory: Single Page Application (SPA) architecture
```
- Sets up React Router
- Manages global authentication state
- Provides authentication context
- Handles token refresh logic

#### `src/Login.jsx` - Login Component
```javascript
// Purpose: User authentication interface
// Theory: Form handling and API communication
```
- Login form with validation
- API calls to backend
- Error handling and loading states
- Redirects after successful login

#### `src/Posts.jsx` - Post Management Component
```javascript
// Purpose: CRUD interface for posts
// Theory: Dynamic UI based on user permissions
```
- Lists all posts
- Create/edit/delete functionality
- Permission-based UI (buttons show/hide based on role)
- Real-time updates

#### `src/AdminPanel.jsx` - Admin Interface
```javascript
// Purpose: User management for admins
// Theory: Role-based component access
```
- User creation form
- User list display
- Only accessible by Admin role
- Protected route implementation

#### `src/ProtectedRoute.jsx` - Route Guard Component
```javascript
// Purpose: Route-level access control
// Theory: Client-side route protection
```
- Checks authentication status
- Verifies user permissions
- Redirects unauthorized users
- Prevents direct URL access

#### `src/Navbar.jsx` - Navigation Component
```javascript
// Purpose: Application navigation
// Theory: Dynamic navigation based on user role
```
- Role-based menu items
- Logout functionality
- User info display
- Responsive design

#### `src/styles.css` - Application Styling
```css
/* Purpose: UI styling and responsive design */
/* Theory: Modern CSS with flexbox and grid */
```
- Responsive layout
- Role-based styling (badges, colors)
- Form styling and validation feedback
- Loading states and animations

#### `vite.config.js` - Build Configuration
```javascript
// Purpose: Development server and build setup
// Technologies: Vite, proxy configuration
// Theory: Modern build tooling with HMR
```
- Development server configuration
- API proxy to backend
- React plugin setup
- Hot module replacement

## 🔄 Application Flow

### 1. Authentication Flow
```
User Login → Validate Credentials → Generate JWT → Store in Context → Access Protected Routes
```

### 2. Authorization Flow
```
API Request → Extract JWT → Verify Token → Check Permissions → Allow/Deny Access
```

### 3. CRUD Operations Flow
```
User Action → Check Permissions → Validate Input → Database Operation → Update UI
```

## 🛡️ Security Features

### Authentication Security
- **Password Hashing**: bcrypt with salt rounds
- **JWT Tokens**: Short-lived access tokens (15 minutes)
- **Refresh Tokens**: Longer-lived, stored in httpOnly cookies
- **Token Rotation**: New tokens on refresh

### Authorization Security
- **Role-Based Access**: Permissions checked on every request
- **Ownership Checks**: Users can only modify their own content
- **API-Level Enforcement**: Backend validates all permissions
- **Route Guards**: Frontend prevents unauthorized navigation

### Input Security
- **Validation**: express-validator sanitizes input
- **Rate Limiting**: Prevents brute force attacks
- **CORS**: Controlled cross-origin requests
- **Security Headers**: Helmet.js adds security headers

### Data Security
- **MongoDB Injection Prevention**: Mongoose schema validation
- **XSS Prevention**: Input sanitization
- **CSRF Protection**: SameSite cookies
- **Audit Logging**: All actions logged for compliance

## 🧪 Testing Strategy

### Backend Testing
- **Unit Tests**: Individual function testing
- **Integration Tests**: API endpoint testing
- **Middleware Tests**: Authentication/authorization testing
- **Database Tests**: Model validation testing

### Test Files:
- `auth.test.js` - Authentication logic
- `authorize.test.js` - Permission checking
- `posts.test.js` - CRUD operations
- `middleware.test.js` - Middleware functions

## 📊 Performance Considerations

### Backend Optimization
- **Database Indexing**: Efficient queries
- **Connection Pooling**: MongoDB connection management
- **Caching**: JWT verification caching
- **Rate Limiting**: Prevents abuse

### Frontend Optimization
- **Code Splitting**: Lazy loading components
- **State Management**: Efficient re-renders
- **API Optimization**: Minimal requests
- **Bundle Size**: Vite optimization

## 🚀 Deployment Considerations

### Environment Variables
```env
MONGO_URI=mongodb://localhost:27017/rbac_demo
JWT_SECRET=strong_secret_key
PORT=5001
NODE_ENV=production
FRONTEND_URL=https://yourdomain.com
```

### Production Setup
1. **Database**: MongoDB Atlas or self-hosted
2. **Backend**: Node.js server (PM2, Docker)
3. **Frontend**: Static hosting (Netlify, Vercel)
4. **Security**: HTTPS, secure cookies, environment secrets

## 🔧 Development Workflow

### Setup Process
1. Install dependencies (`npm install`)
2. Configure environment (`.env` file)
3. Start MongoDB service
4. Seed database (`npm run seed`)
5. Start backend (`npm start`)
6. Start frontend (`npm run dev`)

### Development Commands
```bash
# Backend
npm run dev        # Development with nodemon
npm test          # Run tests
npm run seed      # Seed database

# Frontend  
npm run dev       # Development server
npm run build     # Production build
npm run preview   # Preview build
```

## 📈 Monitoring and Maintenance

### Logging
- **Winston Logger**: Structured logging
- **Log Levels**: info, warn, error, debug
- **Log Files**: `logs/combined.log`, `logs/error.log`
- **Correlation IDs**: Request tracking

### Metrics
- **API Metrics**: Request counts, response times
- **Auth Metrics**: Login success/failure rates
- **Error Tracking**: Application errors
- **Performance**: Database query times

### Health Checks
- **Database Connection**: MongoDB connectivity
- **API Health**: `/api/health` endpoint
- **System Resources**: Memory, CPU usage
- **Dependency Status**: External service health

This documentation provides a comprehensive understanding of the RBAC MERN application, covering both theoretical concepts and practical implementation details.