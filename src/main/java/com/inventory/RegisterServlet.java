
package com.inventory;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import org.mindrot.jbcrypt.BCrypt;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("register.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (username == null || password == null ||
            username.trim().isEmpty() || password.isEmpty()) {

            request.setAttribute("error", "All fields are required.");
            request.getRequestDispatcher("register.jsp")
                   .forward(request, response);
            return;
        }

        username = username.trim();

        if (username.length() > 50 || password.length() < 8) {
            request.setAttribute("error",
                "Username must be within 50 characters and password must contain at least 8 characters.");

            request.getRequestDispatcher("register.jsp")
                   .forward(request, response);
            return;
        }

        String hashedPassword = BCrypt.hashpw(
            password, BCrypt.gensalt(12)
        );

        String sql = "INSERT INTO users (username, password) VALUES (?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, username);
            ps.setString(2, hashedPassword);

            ps.executeUpdate();

            request.setAttribute("message",
                "Registration successful! You can now login.");

            request.getRequestDispatcher("register.jsp")
                   .forward(request, response);

        } catch (SQLException e) {

            if ("23000".equals(e.getSQLState())) {
                request.setAttribute("error",
                    "Username already exists. Choose another username.");
            } else {
                log("Registration database error", e);
                request.setAttribute("error",
                    "Registration failed. Please try again.");
            }

            request.getRequestDispatcher("register.jsp")
                   .forward(request, response);
        }
    }
}
