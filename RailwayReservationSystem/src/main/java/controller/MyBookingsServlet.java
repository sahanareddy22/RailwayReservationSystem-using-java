package controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.http.*;

import dao.DBConnection;

public class MyBookingsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        
        HttpSession session = request.getSession();
        String userId = (String) session.getAttribute("userId");
        
        out.println("<html><head><title>My Bookings</title></head><body>");
        out.println("<h1>My Bookings</h1>");
        
        if(userId == null) {
            out.println("<p style='color:red'>Please login first!</p>");
            out.println("<a href='login.jsp'>Go to Login</a>");
            out.println("</body></html>");
            return;
        }
        
        try {
            Connection con = DBConnection.getConnection();
            
            PreparedStatement ps = con.prepareStatement(
                "SELECT r.reservation_id, r.train_id, r.journey_date, r.passengers, r.status, " +
                "t.train_name, t.source, t.destination " +
                "FROM reservations r " +
                "JOIN trains t ON r.train_id = t.train_id " +
                "WHERE r.user_id = ? " +
                "ORDER BY r.reservation_id DESC");
            
            ps.setString(1, userId);
            ResultSet rs = ps.executeQuery();
            
            out.println("<table border='1' cellpadding='10' cellspacing='0' style='width:100%; border-collapse: collapse;'>");
            out.println("<tr style='background:#764ba2; color:white;'>");
            out.println("<th>PNR</th><th>Train</th><th>From</th><th>To</th><th>Date</th><th>Passengers</th><th>Status</th><th>Action</th>");
            out.println("</tr>");
            
            boolean hasBookings = false;
            while(rs.next()) {
                hasBookings = true;
                out.println("<tr>");
                out.println("<td>RWL" + rs.getInt("reservation_id") + "</td>");
                out.println("<td>" + rs.getString("train_name") + "</td>");
                out.println("<td>" + rs.getString("source") + "</td>");
                out.println("<td>" + rs.getString("destination") + "</td>");
                out.println("<td>" + rs.getString("journey_date") + "</td>");
                out.println("<td>" + rs.getInt("passengers") + "</td>");
                out.println("<td style='color:green'>" + rs.getString("status") + "</td>");
                out.println("<td><a href='BookingDetailsServlet?id=" + rs.getInt("reservation_id") + "'>View Details</a></td>");
                out.println("</tr>");
            }
            
            if(!hasBookings) {
                out.println("<tr><td colspan='8' style='text-align:center'>No bookings found</td></tr>");
            }
            
            out.println("</table>");
            rs.close();
            ps.close();
            con.close();
            
        } catch(Exception e) {
            out.println("<p style='color:red'>Error: " + e.getMessage() + "</p>");
            e.printStackTrace(out);
        }
        
        out.println("<br><a href='search.jsp'>Search Trains</a> | ");
        out.println("<a href='booking.jsp'>Book Ticket</a> | ");
        out.println("<a href='index.jsp'>Home</a>");
        out.println("</body></html>");
    }
}