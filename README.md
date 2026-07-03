# Railway Reservation System

A complete web-based Railway Reservation System built using Java, JSP, Servlets, and MySQL.

## 📋 Project Overview

This application allows users to register, login, search for trains, book tickets, cancel bookings, and manage their reservations. It also includes an admin panel for managing trains, users, and viewing all bookings.

## 🚀 Features

### User Features
- User Registration with unique username
- User Login with session management
- Search Trains by source and destination
- Book Tickets with passenger details
- Cancel Tickets easily
- View Booking Confirmation with PNR number

### Admin Features
- Secure Admin Login
- Dashboard with statistics (total trains, bookings, users)
- Add New Trains
- Delete Existing Trains
- View All Bookings
- View Registered Users

## 🛠️ Technologies Used

| Technology | Version |
|------------|---------|
| Java | 17 |
| JSP | - |
| Servlets | - |
| MySQL | 8.0+ |
| Apache Tomcat | 9.0 |
| Eclipse IDE | - |

## 📁 Project Structure

```
RailwayReservationSystem/
├── src/
│   └── main/
│       ├── java/
│       │   ├── admin/
│       │   │   └── AdminDashboard.java
│       │   ├── controller/
│       │   │   ├── AdminLoginServlet.java
│       │   │   ├── AddTrainServlet.java
│       │   │   ├── BookingConfirmationServlet.java
│       │   │   ├── BookingDetailsServlet.java
│       │   │   ├── BookTicketServlet.java
│       │   │   ├── CancelTicketServlet.java
│       │   │   ├── DeleteTrainServlet.java
│       │   │   ├── LoginServlet.java
│       │   │   ├── MyBookingsServlet.java
│       │   │   ├── RegisterServlet.java
│       │   │   └── SearchTrainServlet.java
│       │   ├── dao/
│       │   │   └── DBConnection.java
│       │   └── model/
│       │       ├── Train.java
│       │       └── User.java
│       └── webapp/
│           ├── WEB-INF/
│           │   ├── web.xml
│           │   └── lib/
│           │       └── mysql-connector-j-9.7.0.jar
│           ├── admin.jsp
│           ├── adminLogin.jsp
│           ├── adminLogout.jsp
│           ├── booking.jsp
│           ├── cancel.jsp
│           ├── index.jsp
│           ├── login.jsp
│           ├── register.jsp
│           ├── search.jsp
│           └── success.jsp
└── README.md
```

## 💻 Prerequisites

Before you begin, ensure you have the following installed:

- **Java JDK 17** or higher
- **Apache Tomcat 9.0** or higher
- **MySQL 8.0** or higher
- **Eclipse IDE** for Enterprise Java Developers
- **MySQL Connector/J** (mysql-connector-j-9.7.0.jar)

## 🔧 Installation & Setup

### 1. Clone the Repository

```bash
git clone https://github.com/yourusername/RailwayReservationSystem.git
```

### 2. Setup MySQL Database

Open MySQL and run these commands:

```sql
-- Create database
CREATE DATABASE IF NOT EXISTS railway;
USE railway;

-- Create users table
CREATE TABLE IF NOT EXISTS users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create trains table
CREATE TABLE IF NOT EXISTS trains (
    train_id INT PRIMARY KEY AUTO_INCREMENT,
    train_name VARCHAR(100) NOT NULL,
    source VARCHAR(100) NOT NULL,
    destination VARCHAR(100) NOT NULL,
    seats INT NOT NULL,
    fare DOUBLE NOT NULL
);

-- Create reservations table
CREATE TABLE IF NOT EXISTS reservations (
    reservation_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    train_id INT NOT NULL,
    journey_date DATE NOT NULL,
    passengers INT NOT NULL,
    status VARCHAR(20) DEFAULT 'CONFIRMED',
    booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (train_id) REFERENCES trains(train_id)
);

-- Insert sample trains
INSERT INTO trains (train_name, source, destination, seats, fare) VALUES
('Rajdhani Express', 'Delhi', 'Mumbai', 100, 1500),
('Shatabdi Express', 'Bangalore', 'Chennai', 80, 800),
('Duronto Express', 'Hyderabad', 'Delhi', 120, 1800);

-- Insert sample admin user
INSERT INTO users (username, password, email) VALUES
('admin', 'admin123', 'admin@railway.com');
```

### 3. Configure Database Connection

Open `src/main/java/dao/DBConnection.java` and update these values:

```java
String url = "jdbc:mysql://localhost:3306/railway?useSSL=false&allowPublicKeyRetrieval=true";
String username = "root";  // Your MySQL username
String password = "";      // Your MySQL password
```

### 4. Add MySQL JDBC Driver

1. Download `mysql-connector-j-9.7.0.jar` from:
   https://dev.mysql.com/downloads/connector/j/

2. Place it in: `src/main/webapp/WEB-INF/lib/`

### 5. Import to Eclipse

1. Open Eclipse IDE
2. **File** → **Import** → **Existing Projects into Workspace**
3. Select the project folder
4. Click **Finish**

### 6. Configure Tomcat in Eclipse

1. **Window** → **Preferences** → **Server** → **Runtime Environments**
2. Click **Add** → Select **Apache Tomcat v9.0**
3. Browse to your Tomcat installation folder
4. Click **Finish**

### 7. Deploy and Run

1. Right-click on the project → **Run As** → **Run on Server**
2. Select **Tomcat v9.0 Server**
3. Click **Finish**

## 🌐 Access the Application

Once Tomcat starts, open your browser and go to:

```
http://localhost:8080/RailwayReservationSystem/
```

## 🔑 Login Credentials

### Admin Login
| Field | Value |
|-------|-------|
| Username | admin |
| Password | admin123 |

### User Login
Register a new account or use:
| Field | Value |
|-------|-------|
| Username | (your registered username) |
| Password | (your registered password) |

## 📱 Pages & URLs

| Page | URL |
|------|-----|
| Home Page | `/RailwayReservationSystem/` |
| User Login | `/RailwayReservationSystem/login.jsp` |
| User Register | `/RailwayReservationSystem/register.jsp` |
| Search Trains | `/RailwayReservationSystem/search.jsp` |
| Book Ticket | `/RailwayReservationSystem/booking.jsp` |
| Cancel Ticket | `/RailwayReservationSystem/cancel.jsp` |
| Admin Login | `/RailwayReservationSystem/adminLogin.jsp` |
| Admin Panel | `/RailwayReservationSystem/admin.jsp` |

## 📝 License

```
Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at:

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
```

## 👨‍💻 Author

Vanna Sahana

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

