# ShopGiay - E-Commerce Website

## 📖 Project Overview
E-commerce website for online shoe sales with comprehensive management system for both administrators and customers. Built with Java Servlet/JSP following MVC architecture pattern.

**Duration:** September 2024 - November 2024

## 🚀 Features

### Customer Features
- **Guest Shopping:**
  - Browse products without login
  - Add to cart (session-based)
  - Direct checkout
  - Search and filter products by category (Nike, Adidas)

- **Registered User:**
  - Personal cart management
  - Order history tracking
  - Profile management
  - Secure checkout

### Admin Features
- Product management (CRUD operations)
- Order management and tracking
- User management
- Dashboard with statistics
- Order details view

## 🛠️ Technologies

- **Backend:** Java (Servlet/JSP), Jakarta EE
- **Frontend:** HTML5, CSS3, Bootstrap 5, jQuery, AJAX
- **Database:** MySQL
- **Server:** Apache Tomcat
- **Architecture:** MVC Pattern (Model-View-Controller)

## 📂 Project Structure

```
ShopGiay/
├── src/main/java/
│   ├── controller/
│   │   ├── admin/          # Admin controllers
│   │   ├── client/         # Client controllers
│   │   └── guests/         # Guest controllers
│   └── model/
│       ├── bean/           # Data objects
│       ├── dao/            # Database access
│       └── bo/             # Business logic
├── src/main/webapp/
│   ├── admin/              # Admin UI
│   ├── client/             # Client UI
│   ├── design/             # Assets (CSS, JS)
│   └── images/             # Product images
└── WEB-INF/
    └── lib/                # Libraries
```

## 💾 Database Schema

### Main Tables:
- `tbuser` - User accounts
- `tbrole` - User roles (admin/user)
- `tbuserdetail` - User profile details
- `tbproduct` - Product information
- `tbcategory` - Product categories
- `tbcart` - Shopping cart
- `tborder` - Orders
- `tborderdetail` - Order details

## ⚙️ Installation & Setup

### Prerequisites
- JDK 11 or higher
- Apache Tomcat 9+
- MySQL 8.0+
- Eclipse IDE (optional)

### Database Setup
1. Create database:
```sql
CREATE DATABASE shopgiay;
```

2. Import database schema (create tables as defined in DAO classes)

3. Update database connection in DAO classes:
```java
// Default configuration
String url = "jdbc:mysql://localhost:3306/shopgiay";
String user = "root";
String password = "";
```

### Running the Application
1. Clone the repository:
```bash
git clone https://github.com/WuangTX/ShopGiay.git
```

2. Import project into Eclipse as Dynamic Web Project

3. Configure Tomcat server in Eclipse

4. Add MySQL Connector JAR to `WEB-INF/lib/`

5. Run on Tomcat server

6. Access application:
   - Client: `http://localhost:8080/ShopGiay/`
   - Admin: `http://localhost:8080/ShopGiay/login.jsp` (login as admin)

## 🎯 Key Highlights

- **MVC Architecture:** Clean separation of concerns with 3-tier architecture
- **Session Management:** Efficient cart handling for guest and logged-in users
- **AJAX Integration:** Smooth user experience without page reloads
- **Responsive Design:** Mobile-friendly interface with Bootstrap 5
- **Role-Based Access:** Separate interfaces for admin and customers
- **20+ Servlets:** Comprehensive controller layer for all operations

## 📸 Screenshots

### Home Page
Display of products with category filtering (Nike, Adidas)

### Admin Dashboard
Product, order, and user management interface

### Shopping Cart
Real-time cart updates with AJAX

## 🔐 Default Login Credentials

**Admin:**
- Username: `admin`
- Password: `admin`

**User:**
- Username: `user`
- Password: `user`

*(Change these in production)*

## 🚧 Future Improvements

- [ ] Online payment integration (VNPay, Momo)
- [ ] Product reviews and ratings
- [ ] Password recovery feature
- [ ] Email notification for orders
- [ ] Password encryption (BCrypt)
- [ ] SQL injection prevention
- [ ] Deployment to cloud platform

## 👨‍💻 Author

**Wuang TX**
- GitHub: [@WuangTX](https://github.com/WuangTX)

## 📝 License

This project is open source and available for educational purposes.

---

⭐ If you find this project useful, please consider giving it a star!
