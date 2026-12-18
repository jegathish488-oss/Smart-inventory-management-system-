
package com.inventory;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import org.mindrot.jbcrypt.BCrypt;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("login.jsp")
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

            request.setAttribute("error", "Enter username and password.");
            request.getRequestDispatcher("login.jsp")
                   .forward(request, response);
            return;
        }

        String sql = "SELECT user_id, username, password FROM users WHERE username = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, username.trim());

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    String storedPassword = rs.getString("password");

                    if (BCrypt.checkpw(password, storedPassword)) {

                        HttpSession session = request.getSession();
                        session.setAttribute("userId", rs.getInt("user_id"));
                        session.setAttribute("username", rs.getString("username"));

                        response.sendRedirect(
                            request.getContextPath() + "/dashboard.jsp"
                        );

                    } else {
                        request.setAttribute("error",
                            "Invalid username or password.");

                        request.getRequestDispatcher("login.jsp")
                               .forward(request, response);
                    }

                } else {
                    request.setAttribute("error",
                        "Invalid username or password.");

                    request.getRequestDispatcher("login.jsp")
                           .forward(request, response);
                }
            }

        } catch (Exception e) {
            log("Login error", e);

            request.setAttribute("error",
                "Unable to login. Please try again.");

            request.getRequestDispatcher("login.jsp")
                   .forward(request, response);
        }
    }
}

