<%@ page import="java.sql.*, dao.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Bookings - Railway Reservation</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            margin: 0;
            padding: 20px;
            min-height: 100vh;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        }
        
        h1 {
            color: #764ba2;
            text-align: center;
            margin-bottom: 30px;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        
        th {
            background: #764ba2;
            color: white;
            padding: 12px;
            text-align: left;
        }
        
        td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }
        
        tr:hover {
            background: #f5f5f5;
        }
        
        .status-confirmed {
            color: green;
            font-weight: bold;
        }
        
        .status-cancelled {
            color: red;
            font-weight: bold;
        }
        
        .btn {
            display: inline-block;
            padding: 5px 15px;
            background: #11998e;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-size: 12px;
        }
        
        .btn:hover {
            background: #0d7a6e;
        }
        
        .nav-links {
            text-align: center;
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid #ddd;
        }
        
        .nav-links a {
            color: #764ba2;
            text-decoration: none;
            margin: 0 15px;
        }
        
        .nav-links a:hover {
            text-decoration: underline;
        }
        
        .no-bookings {
            text-align: center;
            padding: 40px;
            color: #666;
        }
        
        @media (max-width: 768px) {
            table {
                font-size: 12px;
            }
            th, td {
                padding: 8px;
            }
            .btn {
                padding: 3px 10px;
                font-size: 10px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>My Bookings</h1>
        
        <%
            // Get user ID from session
            Integer userId = (Integer) session.getAttribute("userId");
            
            if(userId == null) {
                response.sendRedirect("login.jsp");
                return;
            }
            
            try {
                Connection con = DBConnection.getConnection();
                
                if(con == null) {
                    out.println("<p style='color:red'>Database connection failed!</p>");
                    return;
                }
                
                String sql = "SELECT r.reservation_id, r.train_id, r.journey_date, r.passengers, r.status, r.booking_date, " +
                             "t.train_name, t.source, t.destination, t.fare " +
                             "FROM reservations r " +
                             "INNER JOIN trains t ON r.train_id = t.train_id " +
                             "WHERE r.user_id = ? " +
                             "ORDER BY r.reservation_id DESC";
                
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setInt(1, userId);
                ResultSet rs = ps.executeQuery();
                
                boolean hasBookings = false;
        %>
        
        <table>
            <thead>
                <tr>
                    <th>PNR No.</th>
                    <th>Train</th>
                    <th>From</th>
                    <th>To</th>
                    <th>Journey Date</th>
                    <th>Passengers</th>
                    <th>Fare</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <%
                    while(rs.next()) {
                        hasBookings = true;
                        int reservationId = rs.getInt("reservation_id");
                        int passengers = rs.getInt("passengers");
                        double fare = rs.getDouble("fare");
                        double totalFare = passengers * fare;
                %>
                <tr>
                    <td>RWL<%= reservationId %></td>
                    <td><%= rs.getString("train_name") %></td>
                    <td><%= rs.getString("source") %></td>
                    <td><%= rs.getString("destination") %></td>
                    <td><%= rs.getString("journey_date") %></td>
                    <td><%= passengers %></td>
                    <td>Rs. <%= totalFare %></td>
                    <td class="status-<%= rs.getString("status").toLowerCase() %>"><%= rs.getString("status") %></td>
                    <td>
                        <a href="bookingDetails.jsp?id=<%= reservationId %>" class="btn">View Details</a>
                    </td>
                </tr>
                <%
                    }
                    
                    if(!hasBookings) {
                %>
                <tr>
                    <td colspan="9" class="no-bookings">No bookings found. <a href="search.jsp">Book a ticket now</a></td>
                </tr>
                <%
                    }
                    
                    rs.close();
                    ps.close();
                    con.close();
                } catch(Exception e) {
                    out.println("<tr><td colspan='9' style='color:red'>Error: " + e.getMessage() + "</td></tr>");
                    e.printStackTrace();
                }
                %>
            </tbody>
        </table>
        
        <div class="nav-links">
            <a href="search.jsp">Search Trains</a> |
            <a href="booking.jsp">Book Ticket</a> |
            <a href="cancel.jsp">Cancel Ticket</a> |
            <a href="index.jsp">Home</a>
        </div>
    </div>
</body>
</html>