package admin;

import javax.swing.*;

public class AdminDashboard {

    public static void main(String[] args) {

        JFrame frame =
                new JFrame("Railway Admin Panel");

        JButton addTrain =
                new JButton("Add Train");

        JButton viewBookings =
                new JButton("View Bookings");

        JButton cancelBooking =
                new JButton("Cancel Booking");

        addTrain.setBounds(100,50,180,40);

        viewBookings.setBounds(100,120,180,40);

        cancelBooking.setBounds(100,190,180,40);

        frame.add(addTrain);
        frame.add(viewBookings);
        frame.add(cancelBooking);

        frame.setSize(400,350);

        frame.setLayout(null);

        frame.setVisible(true);

        frame.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
    }
}