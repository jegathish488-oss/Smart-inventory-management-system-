
<%@ page import="java.sql.*" %>
<%@ page import="com.inventory.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }

    String id = request.getParameter("id");

    if (id == null || !id.matches("\\d+")) {
        response.sendRedirect(request.getContextPath() + "/products");
        return;
    }

    String productName = "";
    String category = "";
    int quantity = 0;
    java.math.BigDecimal price = java.math.BigDecimal.ZERO;
    String supplier = "";
    int minStock = 0;
    boolean found = false;

    String sql = "SELECT * FROM products WHERE product_id = ?";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setInt(1, Integer.parseInt(id));

        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                productName = rs.getString("product_name");
                category = rs.getString("category");
                quantity = rs.getInt("quantity");
                price = rs.getBigDecimal("price");
                supplier = rs.getString("supplier");
                minStock = rs.getInt("min_stock");
                found = true;
            }
        }
    } catch (Exception e) {
        throw new ServletException("Unable to load product", e);
    }

    if (!found) {
        response.sendRedirect(request.getContextPath() + "/products");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Product</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f1f4f9;
            padding: 25px;
        }

        .container {
            max-width: 650px;
            margin: 30px auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px #ddd;
        }

        h1 {
            color: #203b5c;
        }

        input {
            width: 100%;
            padding: 12px;
            margin: 10px 0;
            box-sizing: border-box;
        }

        button {
            background: #203b5c;
            color: white;
            padding: 12px 25px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        a {
            color: #203b5c;
        }
    </style>
</head>

<body>

<div class="container">

    <h1>Edit Product</h1>

    <form action="<%= request.getContextPath() %>/products"
          method="post">

        <input type="hidden" name="action" value="update">

        <input type="hidden" name="product_id"
               value="<%= id %>">

        <label>Product Name</label>
        <input type="text" name="product_name"
               value="<%= productName %>" maxlength="100" required>

        <label>Category</label>
        <input type="text" name="category"
               value="<%= category %>" maxlength="50">

        <label>Quantity</label>
        <input type="number" name="quantity"
               value="<%= quantity %>" min="0" required>

        <label>Price</label>
        <input type="number" name="price"
               value="<%= price %>" min="0" step="0.01" required>

        <label>Supplier</label>
        <input type="text" name="supplier"
               value="<%= supplier %>" maxlength="100">

        <label>Minimum Stock</label>
        <input type="number" name="min_stock"
               value="<%= minStock %>" min="0" required>

        <button type="submit">Update Product</button>

    </form>

    <p>
        <a href="<%= request.getContextPath() %>/products">
            Back to Products
        </a>
    </p>

</div>

</body>
</html>
