<%@ page import="java.sql.*, dao.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>Booking Details</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 20px;
        }
        .container {
            max-width: 800px;
            margin: 0 auto;
            background: white;
            border-radius: 10px;
            padding: 30px;
        }
        .header {
            text-align: center;
            padding: 20px;
            background: #11998e;
            color: white;
            border-radius: 10px;
        }
        .info-row {
            display: flex;
            justify-content: space-between;
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }
        .label {
            font-weight: bold;
            color: #555;
        }
        .value {
            color: #333;
        }
        .btn {
            padding: 10px 20px;
            background: #11998e;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            display: inline-block;
            margin: 5px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
        }
        th, td {
            padding: 10px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background: #11998e;
            color: white;
        }
    </style>
</head>
<body>
    <div class="container">
        <%
            String reservationId = request.getParameter("id");
            String printParam = request.getParameter("print");
            
            if(reservationId == null) {
                out.println("<p>No booking ID provided</p>");
                out.println("<a href='myBookings.jsp'>Back to Bookings</a>");
                return;
            }
            
            try {
                Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(
                    "SELECT r.reservation_id, r.user_id, r.train_id, r.journey_date, r.passengers, r.status, r.booking_date, " +
                    "t.train_name, t.source, t.destination, t.fare " +
                    "FROM reservations r " +
                    "JOIN trains t ON r.train_id = t.train_id " +
                    "WHERE r.reservation_id = ?");
                ps.setString(1, reservationId);
                ResultSet rs = ps.executeQuery();
                
                if(rs.next()) {
                    int passengers = rs.getInt("passengers");
                    double farePerPerson = rs.getDouble("fare");
                    double totalFare = passengers * farePerPerson;
        %>
        
        <div class="header">
            <h1>Booking Details</h1>
            <p>PNR: RWL<%= rs.getInt("reservation_id") %></p>
        </div>
        
        <div class="info-row">
            <span class="label">Train Name:</span>
            <span class="value"><%= rs.getString("train_name") %></span>
        </div>
        <div class="info-row">
            <span class="label">Train Number:</span>
            <span class="value"><%= rs.getInt("train_id") %></span>
        </div>
        <div class="info-row">
            <span class="label">From:</span>
            <span class="value"><%= rs.getString("source") %></span>
        </div>
        <div class="info-row">
            <span class="label">To:</span>
            <span class="value"><%= rs.getString("destination") %></span>
        </div>
        <div class="info-row">
            <span class="label">Journey Date:</span>
            <span class="value"><%= rs.getString("journey_date") %></span>
        </div>
        <div class="info-row">
            <span class="label">Passengers:</span>
            <span class="value"><%= passengers %></span>
        </div>
        <div class="info-row">
            <span class="label">Total Fare:</span>
            <span class="value">Rs. <%= totalFare %></span>
        </div>
        <div class="info-row">
            <span class="label">Status:</span>
            <span class="value" style="color: green;"><%= rs.getString("status") %></span>
        </div>
        <div class="info-row">
            <span class="label">Booking Date:</span>
            <span class="value"><%= rs.getString("booking_date") %></span>
        </div>
        
        <h3>Passenger Details</h3>
        <table>
            <thead>
                <tr><th>S.No</th><th>Name</th><th>Age</th><th>Gender</th></tr>
            </thead>
            <tbody>
                <% for(int i = 1; i <= passengers; i++) { %>
                <tr>
                    <td><%= i %></td>
                    <td>Passenger <%= i %></td>
                    <td>25</td>
                    <td>Male</td>
                </tr>
                <% } %>
            </tbody>
        </table>
        
        <div style="text-align: center; margin-top: 30px;">
            <a href="myBookings.jsp" class="btn">Back to Bookings</a>
            <button onclick="window.print()" class="btn">Print Ticket</button>
        </div>
        
        <%
                } else {
                    out.println("<p>Booking not found</p>");
                }
                rs.close();
                ps.close();
                con.close();
            } catch(Exception e) {
                out.println("<p style='color:red'>Error: " + e.getMessage() + "</p>");
            }
        %>
    </div>
    
    <%
        if(printParam != null && printParam.equals("true")) {
    %>
    <script>
        window.onload = function() {
            window.print();
        }
    </script>
    <%
        }
    %>
</body>
</html>