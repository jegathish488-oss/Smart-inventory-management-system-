
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, com.inventory.DBConnection" %>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }

    String username = (String) session.getAttribute("username");
    int lowStockCount = 0;
    int totalProducts = 0;
    double totalStockValue = 0.0;
    int stockInQuantity = 0;
int stockOutQuantity = 0;

   String sql = "SELECT COUNT(*), " +
    "SUM(CASE WHEN quantity <= min_stock THEN 1 ELSE 0 END), " +
    "COALESCE(SUM(quantity * price), 0) FROM products";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

      if (rs.next()) {
    totalProducts = rs.getInt(1);
    lowStockCount = rs.getInt(2);
    totalStockValue = rs.getDouble(3);
}

    } catch (SQLException e) {
        throw new ServletException("Unable to load low stock count", e);
    }

String transactionSql =
    "SELECT " +
    "COALESCE(SUM(CASE WHEN transaction_type = 'STOCK_IN' THEN quantity ELSE 0 END), 0), " +
    "COALESCE(SUM(CASE WHEN transaction_type = 'STOCK_OUT' THEN quantity ELSE 0 END), 0) " +
    "FROM stock_transactions";

try (Connection con = DBConnection.getConnection();
     PreparedStatement ps = con.prepareStatement(transactionSql);
     ResultSet rs = ps.executeQuery()) {

    if (rs.next()) {
        stockInQuantity = rs.getInt(1);
        stockOutQuantity = rs.getInt(2);
    }

} catch (SQLException e) {
    throw new ServletException("Unable to load stock summary", e);
}
%>
<!DOCTYPE html>
<html>
<head>
    <title>Smart Inventory Dashboard</title>

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f2f5f9;
        }

        .header {
            background: #1e3a5f;
            color: white;
            padding: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .container {
            padding: 30px;
        }

        .cards {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
        }

        .card {
            background: white;
            padding: 25px;
            width: 220px;
            border-radius: 10px;
            box-shadow: 0 2px 8px #ddd;
        }

        .card h3 {
            color: #1e3a5f;
        }

        .low-stock {
            color: #dc3545;
            font-size: 28px;
            font-weight: bold;
        }

        .logout {
            color: white;
            text-decoration: none;
            background: #dc3545;
            padding: 10px 15px;
            border-radius: 5px;
        }
    </style>
</head>

<body>

    <div class="header">
        <h2>Smart Inventory Management System</h2>
        <a class="logout" href="logout">Logout</a>
    </div>

    <div class="container">

        <h2>Welcome, <%= username %>!</h2>
        <p>Manage your inventory easily.</p>

        <div class="cards">

<div class="card">
    <h3>Stock In</h3>
    <p style="font-size:28px; font-weight:bold; color:#27ae60;">
        <%= stockInQuantity %> Units
    </p>
    <p>Products added to stock</p>
</div>

<div class="card">
    <h3>Stock Out</h3>
    <p style="font-size:28px; font-weight:bold; color:#dc3545;">
        <%= stockOutQuantity %> Units
    </p>
    <p>Products removed from stock</p>
</div>

            <div class="card">
    <h3>Total Stock Value</h3>
    <p style="font-size:28px; font-weight:bold; color:#27ae60;">
        ₹ <%= String.format("%.2f", totalStockValue) %>
    </p>
</div>
            <a href="products" style="text-decoration:none; color:inherit;">
    <div class="card">
        <h3>Total Products</h3>
        <p style="font-size:28px; font-weight:bold; color:#1e3a5f;">
            <%= totalProducts %>
        </p>
    </div>
</a>

            <a href="products" style="text-decoration:none; color:inherit;">
                <div class="card">
                    <h3>Products</h3>
                    <p>Manage your products.</p>
                </div>
            </a>

            <a href="stock.jsp" style="text-decoration:none; color:inherit;">
                <div class="card">
                    <h3>Stock Management</h3>
                    <p>Monitor stock details.</p>
                </div>
            </a>

            <a href="transactions.jsp" style="text-decoration:none; color:inherit;">
                <div class="card">
                    <h3>Transactions</h3>
                    <p>View stock transactions.</p>
                </div>
            </a>

            <a href="products" style="text-decoration:none; color:inherit;">
                <div class="card">
                    <h3>Low Stock Alert</h3>
                    <p>Products below minimum stock level:</p>
                    <div class="low-stock"><%= lowStockCount %></div>
                </div>
            </a>

        </div>

    </div>

</body>
</html>
