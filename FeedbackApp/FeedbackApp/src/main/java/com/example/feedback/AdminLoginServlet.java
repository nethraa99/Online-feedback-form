package com.example.feedback;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // Demo admin credentials
        if ("admin".equals(username) && "admin123".equals(password)) {
            HttpSession session = request.getSession();
            session.setAttribute("role", "ADMIN");
            session.setAttribute("username", username);

            // Redirect to admin dashboard
            response.sendRedirect("adminDashboard.jsp");

        } else {
            response.sendRedirect("adminLogin.jsp?error=1");
        }
    }
}