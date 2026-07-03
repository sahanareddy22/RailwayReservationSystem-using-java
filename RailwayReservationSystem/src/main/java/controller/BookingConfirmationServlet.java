package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;

public class BookingConfirmationServlet extends HttpServlet {
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        
        // Get booking details from session
        String pnrNumber = (String) session.getAttribute("pnrNumber");
        String trainName = (String) session.getAttribute("trainName");
        String source = (String) session.getAttribute("source");
        String destination = (String) session.getAttribute("destination");
        String passengerCount = (String) session.getAttribute("passengerCount");
        String journeyDate = (String) session.getAttribute("journeyDate");
        String trainId = (String) session.getAttribute("trainId");
        
        // Forward to JSP with all data
        request.setAttribute("pnrNumber", pnrNumber);
        request.setAttribute("trainName", trainName);
        request.setAttribute("source", source);
        request.setAttribute("destination", destination);
        request.setAttribute("passengerCount", passengerCount);
        request.setAttribute("journeyDate", journeyDate);
        request.setAttribute("trainId", trainId);
        
        request.getRequestDispatcher("success.jsp").forward(request, response);
    }
}