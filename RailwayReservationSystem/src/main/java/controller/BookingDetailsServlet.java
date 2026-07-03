package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.http.*;

import dao.DBConnection;

public class BookingDetailsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String reservationId = request.getParameter("id");
        
        if(reservationId == null) {
            response.sendRedirect("myBookings.jsp");
            return;
        }
        
        try {
            Connection con = DBConnection.getConnection();
            
            // Get booking details
            PreparedStatement ps = con.prepareStatement(
                "SELECT r.reservation_id, r.user_id, r.train_id, r.journey_date, r.passengers, r.status, r.booking_date, " +
                "t.train_name, t.source, t.destination, t.fare, t.seats " +
                "FROM reservations r " +
                "JOIN trains t ON r.train_id = t.train_id " +
                "WHERE r.reservation_id = ?");
            
            ps.setString(1, reservationId);
            ResultSet rs = ps.executeQuery();
            
            Map<String, Object> booking = new HashMap<>();
            
            if(rs.next()) {
                booking.put("reservationId", rs.getInt("reservation_id"));
                booking.put("userId", rs.getInt("user_id"));
                booking.put("trainId", rs.getInt("train_id"));
                booking.put("trainName", rs.getString("train_name"));
                booking.put("source", rs.getString("source"));
                booking.put("destination", rs.getString("destination"));
                booking.put("journeyDate", rs.getString("journey_date"));
                booking.put("passengers", rs.getInt("passengers"));
                booking.put("status", rs.getString("status"));
                booking.put("bookingDate", rs.getString("booking_date"));
                booking.put("fare", rs.getDouble("fare"));
                booking.put("seats", rs.getInt("seats"));
                
                // Get user details
                PreparedStatement userPs = con.prepareStatement(
                    "SELECT username, email FROM users WHERE user_id=?");
                userPs.setInt(1, rs.getInt("user_id"));
                ResultSet userRs = userPs.executeQuery();
                if(userRs.next()) {
                    booking.put("username", userRs.getString("username"));
                    booking.put("email", userRs.getString("email"));
                }
                userRs.close();
                userPs.close();
            }
            
            rs.close();
            ps.close();
            con.close();
            
            request.setAttribute("booking", booking);
            request.getRequestDispatcher("bookingDetails.jsp").forward(request, response);
            
        } catch(Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}