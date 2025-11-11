package com.example.feedback;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import java.sql.*;

@WebServlet("/submitFeedback")
public class FeedbackServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Step 1: Collect form data from JSP
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String message = request.getParameter("message");

        // Step 2: Database connection details
        String url = "jdbc:mysql://localhost:3306/feedback_db";
        String user = "root";
        String pass = "nethraa";

        try {
            // Step 3: Load MySQL Driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Step 4: Connect and insert
            try (Connection conn = DriverManager.getConnection(url, user, pass);
                 PreparedStatement ps = conn.prepareStatement(
                         "INSERT INTO feedback (name, email, message) VALUES (?, ?, ?)")) {

                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, message);
                ps.executeUpdate();
            }

            // Step 5: Redirect once
            response.sendRedirect("thankyou.jsp");

        } catch (Exception e) {
            // If anything goes wrong, print the stack trace for debugging
            e.printStackTrace(response.getWriter());
        }
    }
}