package com.example.feedback;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/UserLoginServlet")
public class UserLoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // Demo credentials (replace with DB verification later)
        if ("user".equals(username) && "1234".equals(password)) {
            HttpSession session = request.getSession();
            session.setAttribute("role", "USER");
            session.setAttribute("username", username);

            // Redirect to user's page
            response.sendRedirect("userHome.jsp");

        } else {
            // Invalid login → back to login.jsp with a message
            response.sendRedirect("login.jsp?error=1");
        }
    }
}
