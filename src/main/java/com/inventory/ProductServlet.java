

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
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/products")
public class ProductServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        int userId = (Integer) session.getAttribute("userId");

        List<Map<String, Object>> products = new ArrayList<>();

        String search = request.getParameter("search");
        String category = request.getParameter("category");

        String searchValue = (search == null) ? "" : search.trim();
        String categoryValue = (category == null) ? "" : category.trim();

        String sql = "SELECT * FROM products " +
                     "WHERE user_id = ? " +
                     "AND (? = '' OR product_name LIKE ? OR category LIKE ?) " +
                     "AND (? = '' OR category = ?) " +
                     "ORDER BY product_id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setString(2, searchValue);
            ps.setString(3, "%" + searchValue + "%");
            ps.setString(4, "%" + searchValue + "%");
            ps.setString(5, categoryValue);
            ps.setString(6, categoryValue);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    Map<String, Object> product = new HashMap<>();

                    product.put("product_id", rs.getInt("product_id"));
                    product.put("product_name", rs.getString("product_name"));
                    product.put("category", rs.getString("category"));
                    product.put("quantity", rs.getInt("quantity"));
                    product.put("price", rs.getBigDecimal("price"));
                    product.put("supplier", rs.getString("supplier"));
                    product.put("min_stock", rs.getInt("min_stock"));

                    products.add(product);
                }
            }

            request.setAttribute("products", products);
            request.setAttribute("search", searchValue);
            request.setAttribute("selectedCategory", categoryValue);

            request.getRequestDispatcher("/products.jsp")
                   .forward(request, response);

        } catch (SQLException e) {
            throw new ServletException("Unable to load products", e);
        }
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

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        try (Connection con = DBConnection.getConnection()) {

            if ("add".equals(action)) {

                String sql = "INSERT INTO products " +
                    "(product_name, category, quantity, price, supplier, min_stock, user_id) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?)";

                try (PreparedStatement ps = con.prepareStatement(sql)) {

                    ps.setString(1, request.getParameter("product_name"));
                    ps.setString(2, request.getParameter("category"));
                    ps.setInt(3, Integer.parseInt(request.getParameter("quantity")));
                    ps.setBigDecimal(4, new java.math.BigDecimal(request.getParameter("price")));
                    ps.setString(5, request.getParameter("supplier"));
                    ps.setInt(6, Integer.parseInt(request.getParameter("min_stock")));
                    ps.setInt(7, userId);

                    ps.executeUpdate();
                }

            } else if ("update".equals(action)) {

                String sql = "UPDATE products SET product_name=?, category=?, " +
                    "quantity=?, price=?, supplier=?, min_stock=? " +
                    "WHERE product_id=? AND user_id=?";

                try (PreparedStatement ps = con.prepareStatement(sql)) {

                    ps.setString(1, request.getParameter("product_name"));
                    ps.setString(2, request.getParameter("category"));
                    ps.setInt(3, Integer.parseInt(request.getParameter("quantity")));
                    ps.setBigDecimal(4, new java.math.BigDecimal(request.getParameter("price")));
                    ps.setString(5, request.getParameter("supplier"));
                    ps.setInt(6, Integer.parseInt(request.getParameter("min_stock")));
                    ps.setInt(7, Integer.parseInt(request.getParameter("product_id")));
                    ps.setInt(8, userId);

                    ps.executeUpdate();
                }

            } else if ("delete".equals(action)) {

                String sql = "DELETE FROM products " +
                             "WHERE product_id=? AND user_id=?";

                try (PreparedStatement ps = con.prepareStatement(sql)) {

                    ps.setInt(1, Integer.parseInt(request.getParameter("product_id")));
                    ps.setInt(2, userId);

                    ps.executeUpdate();
                }

            } else {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                                   "Invalid product action");
                return;
            }

            response.sendRedirect(request.getContextPath() + "/products");

        } catch (SQLException | NumberFormatException e) {
            throw new ServletException("Product operation failed", e);
        }
    }
}
