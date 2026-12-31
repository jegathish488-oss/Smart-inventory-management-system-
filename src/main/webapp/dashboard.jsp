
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
            line-height: 1.5;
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
            font-size: 24px;
            color: #f9fafb;
        }

        .logout {
            text-decoration: none;
            background: #dc3545;
            color: white;
            padding: 11px 20px;
            border-radius: 8px;
            font-size: 14px;
            transition: 0.3s;
        }

        .logout:hover {
            background: #b91c1c;
        }

        .welcome {
            margin-bottom: 28px;
        }

        .welcome h1 {
            font-size: 27px;
            margin-bottom: 10px;
            color: #f9fafb;
        }

        .welcome p {
            color: #94a3b8;
            font-size: 14px;
        }

        .section-title {
            font-size: 17px;
            margin-bottom: 18px;
            color: #cbd5e1;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 20px;
        }

        .card {
            background: #151f32;
            border: 1px solid #263247;
            border-radius: 14px;
            padding: 24px;
            min-height: 155px;
            transition: 0.3s;
        }

        .card:hover {
            transform: translateY(-4px);
            border-color: #3b82f6;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }

        .card h3 {
            color: #a5b4fc;
            font-size: 15px;
            margin-bottom: 22px;
        }

        .value {
            font-size: 27px;
            font-weight: bold;
            margin-bottom: 12px;
            overflow-wrap: anywhere;
        }

        .green {
            color: #34d399;
        }

        .red {
            color: #f87171;
        }

        .blue {
            color: #60a5fa;
        }

        .card p {
            color: #94a3b8;
            font-size: 13px;
            line-height: 1.5;
        }

        /* QUICK ACCESS DESIGN */

        .quick-section {
            margin-top: 45px;
        }

        .quick-section .section-title {
            font-size: 20px;
            color: #f8fafc;
            margin-bottom: 22px;
        }

        .quick-cards {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 22px;
        }

        .quick-card {
            position: relative;
            display: block;
            text-decoration: none;
            background: linear-gradient(145deg, #192840, #111c2e);
            border: 1px solid #2b3b54;
            border-radius: 16px;
            padding: 27px;
            min-height: 175px;
            transition: all 0.3s ease;
            overflow: hidden;
        }

        .quick-card:hover {
            transform: translateY(-6px);
            border-color: #60a5fa;
            box-shadow: 0 12px 28px rgba(59,130,246,0.13);
        }

        .quick-icon {
            width: 48px;
            height: 48px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 12px;
            font-size: 25px;
            margin-bottom: 20px;
        }

        .products-card .quick-icon {
            background: #1e3a5f;
            color: #60a5fa;
        }

        .stock-card .quick-icon {
            background: #123d32;
            color: #34d399;
        }

        .transaction-card .quick-icon {
            background: #3b2c5e;
            color: #c4b5fd;
        }

        .alert-card .quick-icon {
            background: #542b32;
            color: #fb7185;
        }

        .quick-card h3 {
            font-size: 17px;
            color: #f8fafc;
            margin-bottom: 10px;
        }

        .quick-card p {
            color: #94a3b8;
            font-size: 13px;
            line-height: 1.6;
        }

        .quick-arrow {
            position: absolute;
            right: 25px;
            bottom: 25px;
            color: #60a5fa;
            font-size: 20px;
        }

        .alert-card {
            border-color: #66313b;
        }

        .alert-card:hover {
            border-color: #fb7185;
        }

        .alert-card .value {
            font-size: 26px;
            margin-top: 12px;
        }

        @media (max-width: 1100px) {
            .cards {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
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

            .welcome h1 {
                font-size: 22px;
            }

            .cards,
            .quick-cards {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>

<body>

    <aside class="sidebar">

        <div class="brand">
            SMART INVENTORY
        </div>

        <div class="menu-title">MAIN MENU</div>

        <a href="dashboard.jsp" class="nav-link active">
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

        <div class="menu-title">ACCOUNT</div>

        <a href="logout" class="nav-link">
            ↪ &nbsp; Logout
        </a>

    </aside>

    <main class="main">

        <div class="topbar">
            <h2>Dashboard Overview</h2>
            <a class="logout" href="logout">Logout</a>
        </div>

        <div class="welcome">
            <h1>Welcome, <%= username %>!</h1>
            <p>Here's what's happening with your inventory today.</p>
        </div>

        <h3 class="section-title">Inventory Statistics</h3>

        <div class="cards">

            <div class="card">
                <h3>STOCK IN</h3>
                <div class="value green">
                    <%= stockInQuantity %> Units
                </div>
                <p>Products added to stock</p>
            </div>

            <div class="card">
                <h3>STOCK OUT</h3>
                <div class="value red">
                    <%= stockOutQuantity %> Units
                </div>
                <p>Products removed from stock</p>
            </div>

            <div class="card">
                <h3>TOTAL STOCK VALUE</h3>
                <div class="value green">
                    ₹ <%= String.format("%.2f", totalStockValue) %>
                </div>
                <p>Current inventory value</p>
            </div>

            <div class="card">
                <h3>TOTAL PRODUCTS</h3>
                <div class="value blue">
                    <%= totalProducts %>
                </div>
                <p>Products in your inventory</p>
            </div>

        </div>

        <!-- QUICK ACCESS -->

        <div class="quick-section">

            <h3 class="section-title">Quick Access</h3>

            <div class="quick-cards">

                <a href="products" class="quick-card products-card">

                    <div class="quick-icon">▤</div>

                    <h3>Products</h3>

                    <p>
                        Manage products and update product details.
                    </p>

                    <span class="quick-arrow">→</span>

                </a>

                <a href="stock.jsp" class="quick-card stock-card">

                    <div class="quick-icon">⇅</div>

                    <h3>Stock Management</h3>

                    <p>
                        Add new stock or remove available stock.
                    </p>

                    <span class="quick-arrow">→</span>

                </a>

                <a href="transactions.jsp" class="quick-card transaction-card">

                    <div class="quick-icon">◷</div>

                    <h3>Transactions</h3>

                    <p>
                        View your complete stock transaction history.
                    </p>

                    <span class="quick-arrow">→</span>

                </a>

                <a href="products" class="quick-card alert-card">

                    <div class="quick-icon">⚠</div>

                    <h3>Low Stock Alert</h3>

                    <p>
                        Products below minimum stock level.
                    </p>

                    <div class="value red">
                        <%= lowStockCount %>
                    </div>

                    <span class="quick-arrow">→</span>

                </a>

            </div>

        </div>

    </main>

</body>
</html>
