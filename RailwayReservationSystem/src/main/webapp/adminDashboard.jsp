<%@ page import="java.sql.*, dao.DBConnection" %>
<%
    // Check if admin is logged in
    String adminLoggedIn = (String) session.getAttribute("adminLoggedIn");
    if(adminLoggedIn == null || !adminLoggedIn.equals("true")) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard - Railway Reservation</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #f5f5f5;
        }
        
        .sidebar {
            width: 260px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            position: fixed;
            height: 100%;
            padding: 20px;
        }
        
        .sidebar h2 {
            text-align: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 2px solid rgba(255,255,255,0.3);
        }
        
        .sidebar a {
            display: block;
            color: white;
            text-decoration: none;
            padding: 12px 15px;
            margin: 5px 0;
            border-radius: 8px;
            transition: all 0.3s;
        }
        
        .sidebar a:hover {
            background: rgba(255,255,255,0.2);
        }
        
        .main-content {
            margin-left: 260px;
            padding: 20px;
        }
        
        .header {
            background: white;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 20px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .stat-card {
            background: white;
            padding: 20px;
            border-radius: 10px;
            text-align: center;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        
        .stat-number {
            font-size: 36px;
            font-weight: bold;
            color: #764ba2;
        }
        
        .stat-label {
            color: #666;
            margin-top: 10px;
        }
        
        .section {
            background: white;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        
        .section h3 {
            margin-bottom: 20px;
            color: #333;
            padding-bottom: 10px;
            border-bottom: 2px solid #f0f0f0;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
        }
        
        th {
            background: #764ba2;
            color: white;
            padding: 10px;
            text-align: left;
        }
        
        td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }
        
        .btn {
            padding: 5px 10px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            font-size: 12px;
        }
        
        .btn-add {
            background: #4CAF50;
            color: white;
        }
        
        .btn-delete {
            background: #f44336;
            color: white;
        }
        
        .btn-logout {
            background: #f44336;
            color: white;
            padding: 8px 15px;
            border-radius: 5px;
            text-decoration: none;
        }
        
        .form-inline {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
        }
        
        .form-inline input, .form-inline select {
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 5px;
        }
        
        @media (max-width: 768px) {
            .sidebar {
                width: 100%;
                height: auto;
                position: relative;
            }
            .main-content {
                margin-left: 0;
            }
        }
    </style>
</head>
<body>
    <div class="sidebar">
        <h2>Railway Admin</h2>
        <a href="#dashboard">Dashboard</a>
        <a href="#trains">Manage Trains</a>
        <a href="#bookings">All Bookings</a>
        <a href="#users">Manage Users</a>
        <a href="adminLogin.jsp" style="margin-top: 50px;">Logout</a>
    </div>
    
    <div class="main-content">
        <div class="header">
            <h1>Admin Dashboard</h1>
            <div>Welcome, <%= session.getAttribute("adminName") %>!</div>
        </div>
        
        <div class="stats">
            <%
                int trainCount = 0, bookingCount = 0, userCount = 0;
                try {
                    Connection con = DBConnection.getConnection();
                    Statement stmt = con.createStatement();
                    ResultSet rs = stmt.executeQuery("SELECT COUNT(*) as count FROM trains");
                    if(rs.next()) trainCount = rs.getInt("count");
                    rs.close();
                    
                    rs = stmt.executeQuery("SELECT COUNT(*) as count FROM reservations");
                    if(rs.next()) bookingCount = rs.getInt("count");
                    rs.close();
                    
                    rs = stmt.executeQuery("SELECT COUNT(*) as count FROM users");
                    if(rs.next()) userCount = rs.getInt("count");
                    rs.close();
                    stmt.close();
                    con.close();
                } catch(Exception e) {
                    e.printStackTrace();
                }
            %>
            <div class="stat-card">
                <div class="stat-number"><%= trainCount %></div>
                <div class="stat-label">Total Trains</div>
            </div>
            <div class="stat-card">
                <div class="stat-number"><%= bookingCount %></div>
                <div class="stat-label">Total Bookings</div>
            </div>
            <div class="stat-card">
                <div class="stat-number"><%= userCount %></div>
                <div class="stat-label">Total Users</div>
            </div>
        </div>
        
        <!-- Add Train Section -->
        <div class="section" id="trains">
            <h3>Add New Train</h3>
            <form action="AddTrainServlet" method="post" class="form-inline">
                <input type="text" name="trainName" placeholder="Train Name" required>
                <input type="text" name="source" placeholder="Source" required>
                <input type="text" name="destination" placeholder="Destination" required>
                <input type="number" name="seats" placeholder="Seats" required>
                <input type="number" name="fare" placeholder="Fare" required>
                <button type="submit" class="btn btn-add">Add Train</button>
            </form>
        </div>
        
        <!-- Train List -->
        <div class="section">
            <h3>All Trains</h3>
            <table>
                <thead>
                    <tr><th>ID</th><th>Train Name</th><th>Source</th><th>Destination</th><th>Seats</th><th>Fare</th><th>Action</th></tr>
                </thead>
                <tbody>
                    <%
                        try {
                            Connection con = DBConnection.getConnection();
                            Statement stmt = con.createStatement();
                            ResultSet rs = stmt.executeQuery("SELECT * FROM trains ORDER BY train_id");
                            while(rs.next()) {
                    %>
                    <tr>
                        <td><%= rs.getInt("train_id") %></td>
                        <td><%= rs.getString("train_name") %></td>
                        <td><%= rs.getString("source") %></td>
                        <td><%= rs.getString("destination") %></td>
                        <td><%= rs.getInt("seats") %></td>
                        <td>Rs. <%= rs.getDouble("fare") %></td>
                        <td><a href="DeleteTrainServlet?id=<%= rs.getInt("train_id") %>" class="btn btn-delete" onclick="return confirm('Delete this train?')">Delete</a></td>
                    </tr>
                    <%
                            }
                            rs.close();
                            stmt.close();
                            con.close();
                        } catch(Exception e) {
                            out.println("<tr><td colspan='7'>Error: " + e.getMessage() + "</td></tr>");
                        }
                    %>
                </tbody>
            </table>
        </div>
        
        <!-- Bookings Section -->
        <div class="section" id="bookings">
            <h3>All Bookings</h3>
            <table>
                <thead>
                    <tr><th>PNR</th><th>User ID</th><th>Train ID</th><th>Journey Date</th><th>Passengers</th><th>Status</th></tr>
                </thead>
                <tbody>
                    <%
                        try {
                            Connection con = DBConnection.getConnection();
                            Statement stmt = con.createStatement();
                            ResultSet rs = stmt.executeQuery("SELECT * FROM reservations ORDER BY reservation_id DESC LIMIT 10");
                            while(rs.next()) {
                    %>
                    <tr>
                        <td>RWL<%= rs.getInt("reservation_id") %></td>
                        <td><%= rs.getInt("user_id") %></td>
                        <td><%= rs.getInt("train_id") %></td>
                        <td><%= rs.getString("journey_date") %></td>
                        <td><%= rs.getInt("passengers") %></td>
                        <td style="color: green;"><%= rs.getString("status") %></td>
                    </tr>
                    <%
                            }
                            rs.close();
                            stmt.close();
                            con.close();
                        } catch(Exception e) {
                            out.println("<tr><td colspan='6'>Error: " + e.getMessage() + "</td></tr>");
                        }
                    %>
                </tbody>
            </table>
        </div>
        
        <!-- Users Section -->
        <div class="section" id="users">
            <h3>Registered Users</h3>
            <table>
                <thead>
                    <tr><th>ID</th><th>Username</th><th>Email</th></tr>
                </thead>
                <tbody>
                    <%
                        try {
                            Connection con = DBConnection.getConnection();
                            Statement stmt = con.createStatement();
                            ResultSet rs = stmt.executeQuery("SELECT * FROM users ORDER BY user_id");
                            while(rs.next()) {
                    %>
                    <tr>
                        <td><%= rs.getInt("user_id") %></td>
                        <td><%= rs.getString("username") %></td>
                        <td><%= rs.getString("email") %></td>
                    </tr>
                    <%
                            }
                            rs.close();
                            stmt.close();
                            con.close();
                        } catch(Exception e) {
                            out.println("<tr><td colspan='3'>Error: " + e.getMessage() + "</td></tr>");
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>