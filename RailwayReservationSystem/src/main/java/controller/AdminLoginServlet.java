package controller;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.*;

public class AdminLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        String adminUser = "admin";
        String adminPass = "admin123";

        if(username.equals(adminUser) && password.equals(adminPass)) {
            HttpSession session = request.getSession();
            session.setAttribute("adminLoggedIn", "true");
            session.setAttribute("adminName", username);
            
            // THIS MUST BE admin.jsp (not adminDashboard.jsp)
            response.sendRedirect("admin.jsp");
            
        } else {
            response.setContentType("text/html");
            PrintWriter out = response.getWriter();
            out.println("<html><body>");
            out.println("<div style='text-align:center; padding:50px;'>");
            out.println("<h2 style='color:red'>Invalid Admin Credentials!</h2>");
            out.println("<a href='adminLogin.jsp'>Try Again</a>");
            out.println("</div>");
            out.println("</body></html>");
        }
    }
}