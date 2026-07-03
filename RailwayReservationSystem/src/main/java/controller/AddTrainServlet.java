package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import dao.DBConnection;

public class AddTrainServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String trainName = request.getParameter("trainName");
        String source = request.getParameter("source");
        String destination = request.getParameter("destination");
        String seats = request.getParameter("seats");
        String fare = request.getParameter("fare");
        
        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO trains (train_name, source, destination, seats, fare) VALUES (?,?,?,?,?)");
            
            ps.setString(1, trainName);
            ps.setString(2, source);
            ps.setString(3, destination);
            ps.setInt(4, Integer.parseInt(seats));
            ps.setDouble(5, Double.parseDouble(fare));
            
            ps.executeUpdate();
            ps.close();
            con.close();
            
            response.sendRedirect("adminDashboard.jsp");
        } catch(Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}