package controller;

import java.io.*;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.http.*;

import dao.DBConnection;

public class SearchTrainServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String source = request.getParameter("source");
        String destination = request.getParameter("destination");

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM trains WHERE source=? AND destination=?");

            ps.setString(1, source);
            ps.setString(2, destination);

            ResultSet rs = ps.executeQuery();

            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Available Trains - Railway Reservation</title>");
            out.println("<meta charset='UTF-8'>");
            out.println("<meta name='viewport' content='width=device-width, initial-scale=1.0'>");
            out.println("<style>");
            out.println("* { margin: 0; padding: 0; box-sizing: border-box; }");
            
            out.println("body {");
            out.println("    font-family: 'Segoe UI', Arial, sans-serif;");
            out.println("    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);");
            out.println("    min-height: 100vh;");
            out.println("    padding: 20px;");
            out.println("}");
            
            out.println(".container {");
            out.println("    max-width: 1200px;");
            out.println("    margin: 0 auto;");
            out.println("}");
            
            out.println(".header {");
            out.println("    background: white;");
            out.println("    border-radius: 15px;");
            out.println("    padding: 30px;");
            out.println("    margin-bottom: 30px;");
            out.println("    text-align: center;");
            out.println("    box-shadow: 0 10px 30px rgba(0,0,0,0.2);");
            out.println("}");
            
            out.println(".header h1 {");
            out.println("    color: #764ba2;");
            out.println("    font-size: 32px;");
            out.println("    margin-bottom: 10px;");
            out.println("}");
            
            out.println(".journey-info {");
            out.println("    display: flex;");
            out.println("    justify-content: center;");
            out.println("    align-items: center;");
            out.println("    gap: 20px;");
            out.println("    margin-top: 20px;");
            out.println("    padding: 15px;");
            out.println("    background: #f8f9fa;");
            out.println("    border-radius: 10px;");
            out.println("}");
            
            out.println(".station {");
            out.println("    text-align: center;");
            out.println("}");
            
            out.println(".station-name {");
            out.println("    font-size: 20px;");
            out.println("    font-weight: bold;");
            out.println("    color: #333;");
            out.println("}");
            
            out.println(".arrow {");
            out.println("    font-size: 24px;");
            out.println("    color: #764ba2;");
            out.println("    font-weight: bold;");
            out.println("}");
            
            out.println(".results-count {");
            out.println("    margin-top: 15px;");
            out.println("    padding: 10px;");
            out.println("    background: #e8f5e9;");
            out.println("    border-radius: 8px;");
            out.println("    color: #2e7d32;");
            out.println("}");
            
            out.println(".train-card {");
            out.println("    background: white;");
            out.println("    border-radius: 15px;");
            out.println("    padding: 25px;");
            out.println("    margin-bottom: 20px;");
            out.println("    box-shadow: 0 5px 15px rgba(0,0,0,0.1);");
            out.println("    transition: transform 0.3s ease;");
            out.println("    cursor: pointer;");
            out.println("}");
            
            out.println(".train-card:hover {");
            out.println("    transform: translateY(-5px);");
            out.println("    box-shadow: 0 10px 30px rgba(0,0,0,0.2);");
            out.println("}");
            
            out.println(".train-header {");
            out.println("    display: flex;");
            out.println("    justify-content: space-between;");
            out.println("    align-items: center;");
            out.println("    margin-bottom: 20px;");
            out.println("    padding-bottom: 15px;");
            out.println("    border-bottom: 2px solid #f0f0f0;");
            out.println("}");
            
            out.println(".train-name {");
            out.println("    font-size: 22px;");
            out.println("    font-weight: bold;");
            out.println("    color: #333;");
            out.println("}");
            
            out.println(".train-id {");
            out.println("    background: #764ba2;");
            out.println("    color: white;");
            out.println("    padding: 5px 15px;");
            out.println("    border-radius: 20px;");
            out.println("    font-size: 14px;");
            out.println("}");
            
            out.println(".train-details {");
            out.println("    display: grid;");
            out.println("    grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));");
            out.println("    gap: 15px;");
            out.println("    margin-bottom: 20px;");
            out.println("}");
            
            out.println(".detail-item {");
            out.println("    display: flex;");
            out.println("    flex-direction: column;");
            out.println("}");
            
            out.println(".detail-label {");
            out.println("    font-size: 12px;");
            out.println("    color: #666;");
            out.println("    margin-bottom: 5px;");
            out.println("}");
            
            out.println(".detail-value {");
            out.println("    font-size: 16px;");
            out.println("    font-weight: bold;");
            out.println("    color: #333;");
            out.println("}");
            
            out.println(".route-info {");
            out.println("    display: flex;");
            out.println("    justify-content: space-between;");
            out.println("    align-items: center;");
            out.println("    padding: 15px;");
            out.println("    background: #f8f9fa;");
            out.println("    border-radius: 10px;");
            out.println("    margin-bottom: 20px;");
            out.println("}");
            
            out.println(".route-station {");
            out.println("    text-align: center;");
            out.println("    flex: 1;");
            out.println("}");
            
            out.println(".route-station-name {");
            out.println("    font-size: 16px;");
            out.println("    font-weight: bold;");
            out.println("    color: #555;");
            out.println("}");
            
            out.println(".route-time {");
            out.println("    font-size: 12px;");
            out.println("    color: #888;");
            out.println("    margin-top: 5px;");
            out.println("}");
            
            out.println(".fare-section {");
            out.println("    display: flex;");
            out.println("    justify-content: space-between;");
            out.println("    align-items: center;");
            out.println("    padding: 15px;");
            out.println("    background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%);");
            out.println("    border-radius: 10px;");
            out.println("    color: white;");
            out.println("}");
            
            out.println(".fare-amount {");
            out.println("    font-size: 24px;");
            out.println("    font-weight: bold;");
            out.println("}");
            
            out.println(".seats-available {");
            out.println("    display: inline-block;");
            out.println("    padding: 5px 10px;");
            out.println("    background: #ffc107;");
            out.println("    color: #333;");
            out.println("    border-radius: 5px;");
            out.println("    font-size: 12px;");
            out.println("    font-weight: bold;");
            out.println("}");
            
            out.println(".book-btn {");
            out.println("    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);");
            out.println("    color: white;");
            out.println("    padding: 12px 30px;");
            out.println("    border: none;");
            out.println("    border-radius: 8px;");
            out.println("    font-size: 16px;");
            out.println("    font-weight: bold;");
            out.println("    cursor: pointer;");
            out.println("    text-decoration: none;");
            out.println("    display: inline-block;");
            out.println("    transition: transform 0.2s;");
            out.println("}");
            
            out.println(".book-btn:hover {");
            out.println("    transform: translateY(-2px);");
            out.println("    box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);");
            out.println("}");
            
            out.println(".no-results {");
            out.println("    background: white;");
            out.println("    border-radius: 15px;");
            out.println("    padding: 50px;");
            out.println("    text-align: center;");
            out.println("    box-shadow: 0 10px 30px rgba(0,0,0,0.1);");
            out.println("}");
            
            out.println(".no-results h2 {");
            out.println("    color: #764ba2;");
            out.println("    margin-bottom: 15px;");
            out.println("}");
            
            out.println(".no-results p {");
            out.println("    color: #666;");
            out.println("    margin-bottom: 20px;");
            out.println("}");
            
            out.println(".suggestions {");
            out.println("    margin-top: 20px;");
            out.println("    padding: 15px;");
            out.println("    background: #f8f9fa;");
            out.println("    border-radius: 10px;");
            out.println("    text-align: left;");
            out.println("}");
            
            out.println(".button-group {");
            out.println("    display: flex;");
            out.println("    gap: 15px;");
            out.println("    justify-content: center;");
            out.println("    margin-top: 30px;");
            out.println("}");
            
            out.println(".nav-btn {");
            out.println("    background: white;");
            out.println("    color: #764ba2;");
            out.println("    padding: 10px 20px;");
            out.println("    text-decoration: none;");
            out.println("    border-radius: 8px;");
            out.println("    font-weight: bold;");
            out.println("    transition: all 0.3s;");
            out.println("}");
            
            out.println(".nav-btn:hover {");
            out.println("    background: #764ba2;");
            out.println("    color: white;");
            out.println("}");
            
            out.println("@media (max-width: 768px) {");
            out.println("    .train-details { grid-template-columns: 1fr; }");
            out.println("    .route-info { flex-direction: column; gap: 10px; }");
            out.println("    .fare-section { flex-direction: column; text-align: center; gap: 10px; }");
            out.println("    .train-header { flex-direction: column; text-align: center; gap: 10px; }");
            out.println("    .journey-info { flex-direction: column; }");
            out.println("    .arrow { transform: rotate(90deg); }");
            out.println("    .button-group { flex-direction: column; }");
            out.println("}");
            
            out.println("@media print {");
            out.println("    .book-btn, .button-group, .nav-btn { display: none; }");
            out.println("    body { background: white; }");
            out.println("    .train-card { box-shadow: none; border: 1px solid #ddd; }");
            out.println("}");
            out.println("</style>");
            out.println("</head>");
            out.println("<body>");
            out.println("<div class='container'>");
            
            // Header Section
            out.println("<div class='header'>");
            out.println("<h1>Available Trains</h1>");
            out.println("<div class='journey-info'>");
            out.println("<div class='station'>");
            out.println("<div class='station-name'>" + source + "</div>");
            out.println("<div style='font-size: 12px; color: #666;'>Departure</div>");
            out.println("</div>");
            out.println("<div class='arrow'>TO</div>");
            out.println("<div class='station'>");
            out.println("<div class='station-name'>" + destination + "</div>");
            out.println("<div style='font-size: 12px; color: #666;'>Arrival</div>");
            out.println("</div>");
            out.println("</div>");
            
            // Count results without moving cursor
            int count = 0;
            ResultSet rsCopy = rs;
            while(rsCopy.next()) {
                count++;
            }
            
            out.println("<div class='results-count'>");
            if(count == 0) {
                out.println("No trains found for your journey");
            } else if(count == 1) {
                out.println("Found " + count + " train for your journey");
            } else {
                out.println("Found " + count + " trains for your journey");
            }
            out.println("</div>");
            out.println("</div>");
            
            // Create a new ResultSet by executing query again
            PreparedStatement ps2 = con.prepareStatement(
                "SELECT * FROM trains WHERE source=? AND destination=?");
            ps2.setString(1, source);
            ps2.setString(2, destination);
            ResultSet rs2 = ps2.executeQuery();
            
            if(count > 0) {
                while(rs2.next()) {
                    int trainId = rs2.getInt("train_id");
                    String trainName = rs2.getString("train_name");
                    String trainSource = rs2.getString("source");
                    String trainDest = rs2.getString("destination");
                    int seats = rs2.getInt("seats");
                    double fare = rs2.getDouble("fare");
                    
                    out.println("<div class='train-card'>");
                    out.println("<div class='train-header'>");
                    out.println("<div class='train-name'>" + trainName + "</div>");
                    out.println("<div class='train-id'>Train ID: " + trainId + "</div>");
                    out.println("</div>");
                    
                    out.println("<div class='train-details'>");
                    out.println("<div class='detail-item'>");
                    out.println("<div class='detail-label'>Train Number</div>");
                    out.println("<div class='detail-value'>" + trainId + "</div>");
                    out.println("</div>");
                    
                    out.println("<div class='detail-item'>");
                    out.println("<div class='detail-label'>Available Seats</div>");
                    out.println("<div class='detail-value'>" + seats + " seats</div>");
                    out.println("</div>");
                    
                    out.println("<div class='detail-item'>");
                    out.println("<div class='detail-label'>Duration</div>");
                    out.println("<div class='detail-value'>Approx 6-8 hours</div>");
                    out.println("</div>");
                    out.println("</div>");
                    
                    out.println("<div class='route-info'>");
                    out.println("<div class='route-station'>");
                    out.println("<div class='route-station-name'>" + trainSource + "</div>");
                    out.println("<div class='route-time'>Departure: 10:00 AM</div>");
                    out.println("</div>");
                    out.println("<div class='arrow'>--></div>");
                    out.println("<div class='route-station'>");
                    out.println("<div class='route-station-name'>" + trainDest + "</div>");
                    out.println("<div class='route-time'>Arrival: 06:00 PM</div>");
                    out.println("</div>");
                    out.println("</div>");
                    
                    out.println("<div class='fare-section'>");
                    out.println("<div>");
                    out.println("<div style='font-size: 14px; opacity: 0.9;'>Fare per passenger</div>");
                    out.println("<div class='fare-amount'>Rs. " + fare + "</div>");
                    out.println("</div>");
                    out.println("<div>");
                    out.println("<div class='seats-available'>Seats Available: " + seats + "</div>");
                    out.println("</div>");
                    out.println("<a href='booking.jsp?trainId=" + trainId + "' class='book-btn'>Book Now</a>");
                    out.println("</div>");
                    
                    out.println("</div>");
                }
                rs2.close();
                ps2.close();
            } else {
                out.println("<div class='no-results'>");
                out.println("<h2>No Trains Found</h2>");
                out.println("<p>Sorry, no trains are available from " + source + " to " + destination + ".</p>");
                out.println("<div class='suggestions'>");
                out.println("<strong>Suggestions:</strong><br>");
                out.println("• Check the spelling of source and destination<br>");
                out.println("• Try different source or destination stations<br>");
                out.println("• Look for nearby stations<br>");
                out.println("• Check available routes in your area");
                out.println("</div>");
                out.println("</div>");
            }
            
            out.println("<div class='button-group'>");
            out.println("<a href='search.jsp' class='nav-btn'>New Search</a>");
            out.println("<a href='index.jsp' class='nav-btn'>Back to Home</a>");
            out.println("</div>");
            
            out.println("</div>");
            out.println("</body>");
            out.println("</html>");

            rs.close();
            ps.close();
            con.close();

        } catch(Exception e) {
            e.printStackTrace();
            out.println("<div style='background:white; padding:20px; border-radius:10px; margin:20px;'>");
            out.println("<h3 style='color:red'>Error: " + e.getMessage() + "</h3>");
            out.println("<a href='search.jsp' style='background:#764ba2; color:white; padding:10px 20px; text-decoration:none; border-radius:5px; display:inline-block; margin-top:10px;'>Go Back</a>");
            out.println("</div>");
        }
    }
}