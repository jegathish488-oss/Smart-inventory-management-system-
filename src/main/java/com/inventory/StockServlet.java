
package com.inventory;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

@WebServlet("/stock")
public class StockServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        request.getRequestDispatcher("/stock.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        String type = request.getParameter("transaction_type");

        try {
            int productId = Integer.parseInt(
                request.getParameter("product_id"));

            int quantity = Integer.parseInt(
                request.getParameter("quantity"));

            if (productId <= 0 || quantity <= 0) {
                throw new IllegalArgumentException(
                    "Product ID and quantity must be positive.");
            }

            if (!"STOCK_IN".equals(type) &&
                !"STOCK_OUT".equals(type)) {
                throw new IllegalArgumentException(
                    "Invalid stock transaction type.");
            }

            try (Connection con = DBConnection.getConnection()) {

                con.setAutoCommit(false);

                try {
                    int currentQuantity;

                    String checkSql =
                        "SELECT quantity FROM products " +
                        "WHERE product_id = ? AND user_id = ? FOR UPDATE";

                    try (PreparedStatement ps =
                             con.prepareStatement(checkSql)) {

                        ps.setInt(1, productId);
                        ps.setInt(2, userId);

                        try (ResultSet rs = ps.executeQuery()) {

                            if (!rs.next()) {
                                throw new IllegalArgumentException(
                                    "Product not found.");
                            }

                            currentQuantity = rs.getInt("quantity");
                        }
                    }

                    int newQuantity;

                    if ("STOCK_IN".equals(type)) {
                        newQuantity = Math.addExact(
                            currentQuantity, quantity);
                    } else {

                        if (quantity > currentQuantity) {
                            throw new IllegalArgumentException(
                                "Insufficient stock available.");
                        }

                        newQuantity = currentQuantity - quantity;
                    }

                    String updateSql =
                        "UPDATE products SET quantity = ? " +
                        "WHERE product_id = ? AND user_id = ?";

                    try (PreparedStatement ps =
                             con.prepareStatement(updateSql)) {

                        ps.setInt(1, newQuantity);
                        ps.setInt(2, productId);
                        ps.setInt(3, userId);

                        ps.executeUpdate();
                    }

                    String insertSql =
                        "INSERT INTO stock_transactions " +
                        "(product_id, transaction_type, quantity, user_id) " +
                        "VALUES (?, ?, ?, ?)";

                    try (PreparedStatement ps =
                             con.prepareStatement(insertSql)) {

                        ps.setInt(1, productId);
                        ps.setString(2, type);
                        ps.setInt(3, quantity);
                        ps.setInt(4, userId);

                        ps.executeUpdate();
                    }

                    con.commit();

                } catch (SQLException | RuntimeException e) {
                    con.rollback();
                    throw e;
                } finally {
                    con.setAutoCommit(true);
                }
            }

            response.sendRedirect(
                request.getContextPath() + "/stock?success=1");

        } catch (IllegalArgumentException e) {

            response.sendRedirect(
                request.getContextPath() + "/stock?error=invalid");

        } catch (SQLException e) {

            throw new ServletException(
                "Stock transaction failed.", e);
        }
    }
}
