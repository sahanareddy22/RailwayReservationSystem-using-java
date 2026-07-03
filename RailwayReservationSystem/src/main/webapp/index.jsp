<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Railway Reservation System - Home</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
        }
        
        .navbar {
            background: rgba(255,255,255,0.95);
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        .logo {
            font-size: 22px;
            font-weight: bold;
            color: #764ba2;
        }
        
        .nav-links a {
            color: #333;
            text-decoration: none;
            margin-left: 20px;
            padding: 8px 15px;
            border-radius: 5px;
            transition: all 0.3s;
        }
        
        .nav-links a:hover {
            background: #764ba2;
            color: white;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        
        .hero {
            text-align: center;
            padding: 60px 20px;
            color: white;
        }
        
        .hero h1 {
            font-size: 42px;
            margin-bottom: 15px;
        }
        
        .hero p {
            font-size: 18px;
            opacity: 0.9;
        }
        
        .features {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 25px;
            margin-top: 40px;
        }
        
        .feature-card {
            background: white;
            padding: 25px 20px;
            border-radius: 12px;
            text-align: center;
            transition: transform 0.3s ease;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        }
        
        .feature-card:hover {
            transform: translateY(-5px);
        }
        
        .feature-icon {
            font-size: 45px;
            margin-bottom: 15px;
        }
        
        .feature-card h3 {
            color: #333;
            margin-bottom: 12px;
            font-size: 20px;
        }
        
        .feature-card p {
            color: #666;
            line-height: 1.5;
            font-size: 14px;
        }
        
        .cards-container {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 30px;
            margin-top: 50px;
        }
        
        .card {
            background: white;
            border-radius: 12px;
            padding: 30px 25px;
            text-align: center;
            transition: all 0.3s ease;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        }
        
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(0,0,0,0.15);
        }
        
        .card h2 {
            color: #333;
            margin-bottom: 15px;
            font-size: 24px;
        }
        
        .card p {
            color: #666;
            margin-bottom: 25px;
            line-height: 1.5;
            font-size: 14px;
        }
        
        .btn {
            display: inline-block;
            padding: 10px 25px;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: bold;
            text-decoration: none;
            transition: all 0.3s ease;
            cursor: pointer;
        }
        
        .btn-login {
            background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%);
            color: white;
        }
        
        .btn-register {
            background: linear-gradient(135deg, #ee0979 0%, #ff6a00 100%);
            color: white;
        }
        
        .btn-admin {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
        }
        
        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
        
        .stats {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 25px;
            margin-top: 50px;
            padding: 35px;
            background: rgba(255,255,255,0.1);
            border-radius: 12px;
        }
        
        .stat {
            text-align: center;
            color: white;
        }
        
        .stat-number {
            font-size: 32px;
            font-weight: bold;
            margin-bottom: 8px;
        }
        
        .stat-label {
            font-size: 14px;
            opacity: 0.9;
        }
        
        .footer {
            text-align: center;
            padding: 30px;
            color: white;
            margin-top: 50px;
            border-top: 1px solid rgba(255,255,255,0.2);
        }
        
        @media (max-width: 992px) {
            .features {
                grid-template-columns: repeat(2, 1fr);
            }
            .cards-container {
                grid-template-columns: repeat(2, 1fr);
            }
            .stats {
                grid-template-columns: repeat(2, 1fr);
            }
        }
        
        @media (max-width: 600px) {
            .navbar {
                flex-direction: column;
                gap: 15px;
            }
            .hero h1 {
                font-size: 28px;
            }
            .features {
                grid-template-columns: 1fr;
            }
            .cards-container {
                grid-template-columns: 1fr;
            }
            .stats {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <div class="navbar">
        <div class="logo">Railway Reservation System</div>
        <div class="nav-links">
            <a href="index.jsp">Home</a>
            <a href="login.jsp">Login</a>
            <a href="register.jsp">Register</a>
            <a href="search.jsp">Search Trains</a>
        </div>
    </div>
    
    <div class="container">
        <div class="hero">
            <h1>Welcome to Railway Reservation System</h1>
            <p>Book your train tickets online easily and quickly</p>
        </div>
        
        <div class="features">
            <div class="feature-card">
                <div class="feature-icon">[T]</div>
                <h3>Easy Booking</h3>
                <p>Book your train tickets in just a few clicks with our simple interface</p>
            </div>
            
            <div class="feature-card">
                <div class="feature-icon">[S]</div>
                <h3>Search Trains</h3>
                <p>Find trains by source and destination with real-time availability</p>
            </div>
            
            <div class="feature-card">
                <div class="feature-icon">[C]</div>
                <h3>Instant Confirmation</h3>
                <p>Get immediate confirmation of your booking with PNR number</p>
            </div>
            
            <div class="feature-card">
                <div class="feature-icon">[X]</div>
                <h3>Easy Cancellation</h3>
                <p>Cancel your tickets easily with our simple cancellation process</p>
            </div>
        </div>
        
        <div class="cards-container">
            <div class="card">
                <h2>User Login</h2>
                <p>Already have an account? Login to book your tickets and manage your reservations.</p>
                <a href="login.jsp" class="btn btn-login">Login Now</a>
            </div>
            
            <div class="card">
                <h2>New User</h2>
                <p>Don't have an account? Register now to start booking your train tickets.</p>
                <a href="register.jsp" class="btn btn-register">Register Now</a>
            </div>
            
            <div class="card">
                <h2>Admin Panel</h2>
                <p>Administrator access to manage trains, view all bookings, and manage users.</p>
                <a href="adminLogin.jsp" class="btn btn-admin">Admin Access</a>
            </div>
        </div>
        
        <div class="stats">
            <div class="stat">
                <div class="stat-number">100+</div>
                <div class="stat-label">Trains Available</div>
            </div>
            <div class="stat">
                <div class="stat-number">50+</div>
                <div class="stat-label">Routes Covered</div>
            </div>
            <div class="stat">
                <div class="stat-number">1000+</div>
                <div class="stat-label">Happy Customers</div>
            </div>
            <div class="stat">
                <div class="stat-number">24/7</div>
                <div class="stat-label">Customer Support</div>
            </div>
        </div>
        
        <div class="footer">
            <p>Copyright 2024 Railway Reservation System | Safe and Secure Booking</p>
            <p style="font-size: 12px; margin-top: 10px;">For support contact: support@railway.com | Phone: 1800-123-4567</p>
        </div>
    </div>
</body>
</html>