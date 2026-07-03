package controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.http.*;

import dao.DBConnection;

public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        try {
            Connection con = DBConnection.getConnection();
            
            if(con == null) {
                showErrorPage(out, "Database connection failed! Please try again later.", request, response);
                return;
            }

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM users WHERE username=? AND password=?");

            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {
                HttpSession session = request.getSession();
                session.setAttribute("username", username);
                session.setAttribute("userId", rs.getInt("user_id"));
                session.setAttribute("userEmail", rs.getString("email"));
                
                response.sendRedirect("search.jsp");
            } else {
                showErrorPage(out, "Invalid Username or Password! Please try again.", request, response);
            }
            
            rs.close();
            ps.close();
            con.close();

        } catch(Exception e) {
            e.printStackTrace();
            showErrorPage(out, "An error occurred: " + e.getMessage(), request, response);
        }
    }
    
    private void showErrorPage(PrintWriter out, String errorMessage, HttpServletRequest request, HttpServletResponse response) {
        out.println("<!DOCTYPE html>");
        out.println("<html>");
        out.println("<head>");
        out.println("<title>Login Failed - Railway Reservation</title>");
        out.println("<meta charset='UTF-8'>");
        out.println("<meta name='viewport' content='width=device-width, initial-scale=1.0'>");
        out.println("<style>");
        out.println("* { margin: 0; padding: 0; box-sizing: border-box; }");
        
        out.println("body {");
        out.println("    font-family: 'Segoe UI', Arial, sans-serif;");
        out.println("    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);");
        out.println("    min-height: 100vh;");
        out.println("    display: flex;");
        out.println("    justify-content: center;");
        out.println("    align-items: center;");
        out.println("    padding: 20px;");
        out.println("}");
        
        out.println(".container {");
        out.println("    max-width: 450px;");
        out.println("    width: 100%;");
        out.println("    background: white;");
        out.println("    border-radius: 20px;");
        out.println("    box-shadow: 0 20px 60px rgba(0,0,0,0.3);");
        out.println("    overflow: hidden;");
        out.println("    animation: slideIn 0.5s ease-out;");
        out.println("}");
        
        out.println("@keyframes slideIn {");
        out.println("    from {");
        out.println("        opacity: 0;");
        out.println("        transform: translateY(-30px);");
        out.println("    }");
        out.println("    to {");
        out.println("        opacity: 1;");
        out.println("        transform: translateY(0);");
        out.println("    }");
        out.println("}");
        
        out.println(".error-header {");
        out.println("    background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);");
        out.println("    padding: 40px 30px;");
        out.println("    text-align: center;");
        out.println("    color: white;");
        out.println("}");
        
        out.println(".error-icon {");
        out.println("    width: 80px;");
        out.println("    height: 80px;");
        out.println("    background: rgba(255,255,255,0.2);");
        out.println("    border-radius: 50%;");
        out.println("    display: flex;");
        out.println("    align-items: center;");
        out.println("    justify-content: center;");
        out.println("    margin: 0 auto 20px;");
        out.println("    font-size: 50px;");
        out.println("    font-weight: bold;");
        out.println("}");
        
        out.println(".error-header h1 {");
        out.println("    font-size: 28px;");
        out.println("    margin-bottom: 10px;");
        out.println("}");
        
        out.println(".error-header p {");
        out.println("    opacity: 0.9;");
        out.println("    font-size: 14px;");
        out.println("}");
        
        out.println(".error-body {");
        out.println("    padding: 40px 30px;");
        out.println("    text-align: center;");
        out.println("}");
        
        out.println(".error-message {");
        out.println("    background: #ffebee;");
        out.println("    border-left: 4px solid #f44336;");
        out.println("    padding: 15px;");
        out.println("    border-radius: 8px;");
        out.println("    margin-bottom: 25px;");
        out.println("    text-align: left;");
        out.println("}");
        
        out.println(".error-message p {");
        out.println("    color: #c62828;");
        out.println("    font-size: 14px;");
        out.println("    margin: 5px 0;");
        out.println("}");
        
        out.println(".error-message strong {");
        out.println("    display: block;");
        out.println("    margin-bottom: 5px;");
        out.println("    color: #b71c1c;");
        out.println("}");
        
        out.println(".suggestions {");
        out.println("    background: #f8f9fa;");
        out.println("    padding: 20px;");
        out.println("    border-radius: 10px;");
        out.println("    margin-bottom: 25px;");
        out.println("    text-align: left;");
        out.println("}");
        
        out.println(".suggestions h3 {");
        out.println("    color: #333;");
        out.println("    font-size: 16px;");
        out.println("    margin-bottom: 10px;");
        out.println("}");
        
        out.println(".suggestions ul {");
        out.println("    margin-left: 20px;");
        out.println("    color: #666;");
        out.println("}");
        
        out.println(".suggestions li {");
        out.println("    margin: 8px 0;");
        out.println("    font-size: 13px;");
        out.println("}");
        
        out.println(".btn-group {");
        out.println("    display: flex;");
        out.println("    gap: 15px;");
        out.println("    justify-content: center;");
        out.println("    margin-top: 20px;");
        out.println("}");
        
        out.println(".btn {");
        out.println("    padding: 12px 25px;");
        out.println("    border: none;");
        out.println("    border-radius: 8px;");
        out.println("    font-size: 14px;");
        out.println("    font-weight: bold;");
        out.println("    cursor: pointer;");
        out.println("    text-decoration: none;");
        out.println("    display: inline-block;");
        out.println("    transition: all 0.3s;");
        out.println("}");
        
        out.println(".btn-login {");
        out.println("    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);");
        out.println("    color: white;");
        out.println("}");
        
        out.println(".btn-register {");
        out.println("    background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%);");
        out.println("    color: white;");
        out.println("}");
        
        out.println(".btn-home {");
        out.println("    background: #6c757d;");
        out.println("    color: white;");
        out.println("}");
        
        out.println(".btn:hover {");
        out.println("    transform: translateY(-2px);");
        out.println("    box-shadow: 0 5px 15px rgba(0,0,0,0.2);");
        out.println("}");
        
        out.println(".demo-credentials {");
        out.println("    margin-top: 20px;");
        out.println("    padding: 15px;");
        out.println("    background: #e3f2fd;");
        out.println("    border-radius: 8px;");
        out.println("    font-size: 12px;");
        out.println("    text-align: left;");
        out.println("}");
        
        out.println(".demo-credentials strong {");
        out.println("    color: #1565c0;");
        out.println("}");
        
        out.println("@media (max-width: 480px) {");
        out.println("    .btn-group {");
        out.println("        flex-direction: column;");
        out.println("    }");
        out.println("    .error-body {");
        out.println("        padding: 25px 20px;");
        out.println("    }");
        out.println("}");
        out.println("</style>");
        out.println("</head>");
        out.println("<body>");
        out.println("<div class='container'>");
        out.println("<div class='error-header'>");
        out.println("<div class='error-icon'>!</div>");
        out.println("<h1>Login Failed</h1>");
        out.println("<p>Please check your credentials and try again</p>");
        out.println("</div>");
        out.println("<div class='error-body'>");
        out.println("<div class='error-message'>");
        out.println("<strong>Error Details:</strong>");
        out.println("<p>" + errorMessage + "</p>");
        out.println("</div>");
        
        out.println("<div class='suggestions'>");
        out.println("<h3>Suggestions:</h3>");
        out.println("<ul>");
        out.println("<li>Check if Caps Lock is on</li>");
        out.println("<li>Make sure you are using the correct username</li>");
        out.println("<li>Verify your password is correct</li>");
        out.println("<li>If you haven't registered, please register first</li>");
        out.println("</ul>");
        out.println("</div>");
        
        out.println("<div class='demo-credentials'>");
        out.println("<strong>Demo Credentials:</strong><br>");
        out.println("Username: admin<br>");
        out.println("Password: admin123<br><br>");
        out.println("<small>Note: If these don't work, please register a new account.</small>");
        out.println("</div>");
        
        out.println("<div class='btn-group'>");
        out.println("<a href='login.jsp' class='btn btn-login'>Try Again</a>");
        out.println("<a href='register.jsp' class='btn btn-register'>Register Now</a>");
        out.println("<a href='index.jsp' class='btn btn-home'>Back to Home</a>");
        out.println("</div>");
        out.println("</div>");
        out.println("</div>");
        out.println("</body>");
        out.println("</html>");
    }
}