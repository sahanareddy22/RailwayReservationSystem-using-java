<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, dao.DBConnection" %>
<%
    String adminLoggedIn = (String) session.getAttribute("adminLoggedIn");
    if(adminLoggedIn == null || !adminLoggedIn.equals("true")) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Panel</title>
    <style>
        body {
            font-family: Arial;
            background: #667eea;
            margin: 0;
            padding: 20px;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            border-radius: 10px;
            padding: 20px;
        }
        h1 {
            color: #764ba2;
            text-align: center;
        }
        .logout-btn {
            float: right;
            background: #f44336;
            color: white;
            padding: 8px 15px;
            text-decoration: none;
            border-radius: 5px;
        }
        .section {
            background: #f8f9fa;
            padding: 20px;
            margin-bottom: 20px;
            border-radius: 8px;
        }
        h2 {
            margin-top: 0;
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
        .btn-delete {
            background: #f44336;
            color: white;
            padding: 5px 10px;
            text-decoration: none;
            border-radius: 3px;
        }
        .btn-add {
            background: #2196F3;
            color: white;
            padding: 8px 20px;
            border: none;
            cursor: pointer;
            border-radius: 3px;
        }
        input {
            padding: 8px;
            margin: 5px;
            border: 1px solid #ddd;
            border-radius: 3px;
        }
        .home-link {
            display: inline-block;
            margin-top: 20px;
            color: #764ba2;
        }
    </style>
</head>
<body>
    <div class="container">
        <div style="overflow: auto;">
            <h1>Railway Admin Panel</h1>
            <a href="adminLogout.jsp" class="logout-btn">Logout</a>
        </div>
        
        <div class="section">
            <h2>Add New Train</h2>
            <form action="AddTrainServlet" method="post">
                Train Name: <input type="text" name="trainName" required><br>
                Source: <input type="text" name="source" required><br>
                Destination: <input type="text" name="destination" required><br>
                Seats: <input type="number" name="seats" required><br>
                Fare: <input type="number" name="fare" required><br>
                <button type="submit" class="btn-add">Add Train</button>
            </form>
        </div>
        
        <div class="section">
            <h2>All Trains</h2>
            <table>
                <tr>
                    <th>ID</th><th>Train Name</th><th>Source</th><th>Destination</th><th>Seats</th><th>Fare</th><th>Action</th>
                </tr>
                <%
                    try {
                        Connection con = DBConnection.getConnection();
                        Statement stmt = con.createStatement();
                        ResultSet rs = stmt.executeQuery("SELECT * FROM trains");
                        while(rs.next()) {
                %>
                <tr>
                    <td><%= rs.getInt("train_id") %></td>
                    <td><%= rs.getString("train_name") %></td>
                    <td><%= rs.getString("source") %></td>
                    <td><%= rs.getString("destination") %></td>
                    <td><%= rs.getInt("seats") %></td>
                    <td>Rs. <%= rs.getDouble("fare") %></td>
                    <td><a href="DeleteTrainServlet?id=<%= rs.getInt("train_id") %>" class="btn-delete" onclick="return confirm('Delete this train?')">Delete</a></td>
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
            </table>
        </div>
        
        <a href="index.jsp" class="home-link">Back to Home</a>
    </div>
</body>
</html>