
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, com.inventory.DBConnection" %>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }

    int userId = (Integer) session.getAttribute("userId");
    int lowStockCount = 0;

    String sql = "SELECT product_id, product_name, category, quantity, min_stock, supplier " +
                 "FROM products WHERE quantity <= min_stock AND user_id = ? " +
                 "ORDER BY quantity ASC";

    String countSql = "SELECT COUNT(*) FROM products " +
                      "WHERE quantity <= min_stock AND user_id = ?";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(countSql)) {

        ps.setInt(1, userId);

        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                lowStockCount = rs.getInt(1);
            }
        }

    } catch (SQLException e) {
        throw new ServletException("Unable to load low stock products", e);
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Low Stock Alerts</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #0b1120;
            color: #e5e7eb;
        }

        .sidebar {
            width: 250px;
            height: 100vh;
            position: fixed;
            left: 0;
            top: 0;
            background: #111827;
            padding: 28px 18px;
            border-right: 1px solid #263247;
        }

        .brand {
            font-size: 20px;
            font-weight: bold;
            color: #60a5fa;
            margin-bottom: 40px;
        }

        .menu-title {
            color: #64748b;
            font-size: 11px;
            font-weight: bold;
            letter-spacing: 2px;
            margin: 25px 12px 12px;
        }

        .nav-link {
            display: block;
            text-decoration: none;
            color: #9ca3af;
            padding: 14px 15px;
            margin: 7px 0;
            border-radius: 9px;
            transition: 0.3s;
            font-size: 14px;
        }

        .nav-link:hover,
        .nav-link.active {
            background: #1e3a5f;
            color: #60a5fa;
        }

        .main {
            margin-left: 250px;
            padding: 30px;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 35px;
            gap: 15px;
        }

        .topbar h2 {
            color: #f9fafb;
            font-size: 24px;
        }

        .logout {
            text-decoration: none;
            background: #dc3545;
            color: white;
            padding: 11px 20px;
            border-radius: 8px;
            font-size: 14px;
        }

        .heading {
            margin-bottom: 25px;
        }

        .heading h1 {
            font-size: 28px;
            color: #f8fafc;
            margin-bottom: 10px;
        }

        .heading p {
            color: #94a3b8;
            font-size: 14px;
        }

        .summary {
            background: linear-gradient(135deg, #3b202b, #1c1b2d);
            border: 1px solid #713744;
            border-radius: 16px;
            padding: 25px;
            margin-bottom: 28px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
        }

        .summary h3 {
            color: #fda4af;
            font-size: 15px;
            margin-bottom: 12px;
        }

        .count {
            font-size: 35px;
            font-weight: bold;
            color: #fb7185;
        }

        .summary p {
            color: #cbd5e1;
            font-size: 13px;
        }

        .table-box {
            background: #151f32;
            border: 1px solid #263247;
            border-radius: 15px;
            padding: 22px;
            overflow-x: auto;
        }

        .table-title {
            font-size: 19px;
            color: #f8fafc;
            margin-bottom: 22px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 700px;
        }

        th {
            text-align: left;
            padding: 16px 13px;
            color: #94a3b8;
            font-size: 12px;
            text-transform: uppercase;
            border-bottom: 1px solid #334155;
        }

        td {
            padding: 17px 13px;
            color: #e2e8f0;
            font-size: 13px;
            border-bottom: 1px solid #263247;
        }

        tr:hover {
            background: #1c2a40;
        }

        .product-name {
            font-weight: bold;
            color: #f8fafc;
        }

        .quantity {
            color: #fb7185;
            font-weight: bold;
        }

        .critical {
            display: inline-block;
            background: #542b32;
            color: #fda4af;
            padding: 7px 11px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: bold;
        }

        .low {
            display: inline-block;
            background: #4a3922;
            color: #fcd34d;
            padding: 7px 11px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: bold;
        }

        .stock-btn {
            display: inline-block;
            text-decoration: none;
            background: #123d32;
            color: #34d399;
            padding: 9px 12px;
            border-radius: 7px;
            font-size: 12px;
            font-weight: bold;
        }

        .stock-btn:hover {
            background: #16634c;
        }

        .empty {
            text-align: center;
            padding: 55px 20px;
        }

        .empty-icon {
            font-size: 45px;
            margin-bottom: 15px;
        }

        .empty h3 {
            color: #34d399;
            margin-bottom: 10px;
        }

        .empty p {
            color: #94a3b8;
            font-size: 14px;
        }

        .back-btn {
            display: inline-block;
            text-decoration: none;
            color: #60a5fa;
            margin-top: 25px;
            font-size: 14px;
        }

        @media (max-width: 700px) {
            .sidebar {
                width: 100%;
                height: auto;
                position: relative;
                padding: 15px;
            }

            .brand {
                margin-bottom: 15px;
            }

            .menu-title {
                display: none;
            }

            .nav-link {
                display: inline-block;
                padding: 10px;
                margin: 3px;
            }

            .main {
                margin-left: 0;
                padding: 20px;
            }

            .topbar h2 {
                font-size: 18px;
            }

            .heading h1 {
                font-size: 23px;
            }

            .summary {
                align-items: flex-start;
                flex-direction: column;
            }
        }
    </style>
</head>

<body>

<aside class="sidebar">

    <div class="brand">SMART INVENTORY</div>

    <div class="menu-title">MAIN MENU</div>

    <a href="dashboard.jsp" class="nav-link">
        ▣ &nbsp; Dashboard
    </a>

    <a href="products" class="nav-link">
        ▤ &nbsp; Products
    </a>

    <a href="stock.jsp" class="nav-link">
        ⇅ &nbsp; Stock Management
    </a>

    <a href="transactions.jsp" class="nav-link">
        ◷ &nbsp; Transactions
    </a>

    <a href="low-stock.jsp" class="nav-link active">
        ⚠ &nbsp; Low Stock Alert
    </a>

    <div class="menu-title">ACCOUNT</div>

    <a href="logout" class="nav-link">
        ↪ &nbsp; Logout
    </a>

</aside>

<main class="main">

    <div class="topbar">
        <h2>Low Stock Monitoring</h2>
        <a href="logout" class="logout">Logout</a>
    </div>

    <div class="heading">
        <h1>⚠ Low Stock Alerts</h1>
        <p>Monitor products that have reached or fallen below their minimum stock level.</p>
    </div>

    <div class="summary">
        <div>
            <h3>LOW STOCK PRODUCTS</h3>
            <div class="count"><%= lowStockCount %></div>
            <p>Products requiring stock attention</p>
        </div>
    </div>

    <div class="table-box">

        <h3 class="table-title">Products Requiring Attention</h3>

        <% if (lowStockCount == 0) { %>

            <div class="empty">
                <div class="empty-icon">✓</div>
                <h3>All Stock Levels Are Healthy!</h3>
                <p>No products are currently below their minimum stock level.</p>
            </div>

        <% } else { %>

            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Product Name</th>
                        <th>Category</th>
                        <th>Available Qty</th>
                        <th>Minimum Qty</th>
                        <th>Supplier</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>

                <tbody>

                <%
                    try (Connection con = DBConnection.getConnection();
                         PreparedStatement ps = con.prepareStatement(sql)) {

                        ps.setInt(1, userId);

                        try (ResultSet rs = ps.executeQuery()) {

                            while (rs.next()) {

                                int quantity = rs.getInt("quantity");
                                int minStock = rs.getInt("min_stock");

                                boolean critical = quantity == 0 ||
                                    quantity < (minStock / 2.0);
                %>

                    <tr>
                        <td><%= rs.getInt("product_id") %></td>

                        <td class="product-name">
                            <%= rs.getString("product_name") %>
                        </td>

                        <td><%= rs.getString("category") %></td>

                        <td class="quantity">
                            <%= quantity %>
                        </td>

                        <td><%= minStock %></td>

                        <td><%= rs.getString("supplier") %></td>

                        <td>
                            <% if (critical) { %>
                                <span class="critical">CRITICAL</span>
                            <% } else { %>
                                <span class="low">LOW STOCK</span>
                            <% } %>
                        </td>

                        <td>
                            <a href="stock-in.jsp" class="stock-btn">
                                + Add Stock
                            </a>
                        </td>
                    </tr>

                <%
                            }
                        }

                    } catch (SQLException e) {
                        throw new ServletException("Unable to display low stock products", e);
                    }
                %>

                </tbody>
            </table>

        <% } %>

    </div>

    <a href="dashboard.jsp" class="back-btn">← Back to Dashboard</a>

</main>
</body>
</html>
