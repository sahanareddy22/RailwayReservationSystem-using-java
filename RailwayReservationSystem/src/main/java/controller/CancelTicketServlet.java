package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.*;

import dao.DBConnection;

public class CancelTicketServlet extends HttpServlet {

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String reservationId =
                request.getParameter("reservationId");

        try {

            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(
                    "DELETE FROM reservations WHERE reservation_id=?");

            ps.setString(1, reservationId);

            int i = ps.executeUpdate();

            if(i > 0) {

                response.getWriter().println(
                        "Ticket Cancelled Successfully");

            }

        } catch(Exception e) {

            e.printStackTrace();
        }
    }
}