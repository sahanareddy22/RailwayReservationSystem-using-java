package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.http.*;

import dao.DBConnection;

public class BookTicketServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String userId = request.getParameter("userId");
        String trainId = request.getParameter("trainId");
        String journeyDate = request.getParameter("journeyDate");
        String passengers = request.getParameter("passengers");

        try {
            Connection con = DBConnection.getConnection();

            // Get train details for display
            PreparedStatement trainPs = con.prepareStatement(
                "SELECT train_name, source, destination FROM trains WHERE train_id=?");
            trainPs.setString(1, trainId);
            ResultSet trainRs = trainPs.executeQuery();
            
            String trainName = "";
            String source = "";
            String destination = "";
            
            if(trainRs.next()) {
                trainName = trainRs.getString("train_name");
                source = trainRs.getString("source");
                destination = trainRs.getString("destination");
            }
            trainRs.close();
            trainPs.close();

            // Insert reservation
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO reservations(user_id, train_id, journey_date, passengers, status) VALUES(?,?,?,?,?)");

            ps.setString(1, userId);
            ps.setString(2, trainId);
            ps.setString(3, journeyDate);
            ps.setString(4, passengers);
            ps.setString(5, "CONFIRMED");

            int i = ps.executeUpdate();

            if(i > 0) {
                // Store all data in session to display on success page
                HttpSession session = request.getSession();
                session.setAttribute("pnrNumber", "RWL" + System.currentTimeMillis());
                session.setAttribute("trainName", trainName);
                session.setAttribute("source", source);
                session.setAttribute("destination", destination);
                session.setAttribute("passengerCount", passengers);
                session.setAttribute("journeyDate", journeyDate);
                session.setAttribute("trainId", trainId);
                session.setAttribute("userId", userId);
                
                // Store individual passenger details
                String[] passengerNames = new String[Integer.parseInt(passengers)];
                String[] passengerAges = new String[Integer.parseInt(passengers)];
                String[] passengerGenders = new String[Integer.parseInt(passengers)];
                
                for(int j = 1; j <= Integer.parseInt(passengers); j++) {
                    passengerNames[j-1] = request.getParameter("passengerName" + j);
                    passengerAges[j-1] = request.getParameter("passengerAge" + j);
                    passengerGenders[j-1] = request.getParameter("passengerGender" + j);
                }
                
                session.setAttribute("passengerNames", passengerNames);
                session.setAttribute("passengerAges", passengerAges);
                session.setAttribute("passengerGenders", passengerGenders);
                
                response.sendRedirect("success.jsp");
            }

            ps.close();
            con.close();

        } catch(Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}