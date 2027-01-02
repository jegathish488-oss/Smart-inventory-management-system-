
<%@ page import="java.sql.*" %>
<%@ page import="com.inventory.DBConnection" %>

<%
if (session.getAttribute("userId") == null) {
    response.sendRedirect(request.getContextPath() + "/login");
    return;
}

int userId = (Integer) session.getAttribute("userId");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Transaction History</title>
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
            width: 245px;
            height: 100vh;
            position: fixed;
            background: #111827;
            padding: 28px 18px;
            border-right: 1px solid #263247;
        }

        .brand {
            color: #38bdf8;
            font-size: 19px;
            font-weight: bold;
            line-height: 1.5;
            margin-bottom: 40px;
        }

        .menu-title {
            color: #64748b;
            font-size: 11px;
            letter-spacing: 2px;
            margin: 25px 12px 12px;
        }

        .nav-link {
            display: block;
            text-decoration: none;
            color: #9ca3af;
            padding: 14px;
            margin: 7px 0;
            border-radius: 9px;
            font-size: 14px;
            transition: 0.3s;
        }

        .nav-link:hover,
        .nav-link.active {
            background: #1e3a5f;
            color: #38bdf8;
        }

        .main {
            margin-left: 245px;
            padding: 35px;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        .topbar h1 {
            font-size: 27px;
            color: #f8fafc;
        }

        .back {
            background: #164e63;
            color: #67e8f9;
            text-decoration: none;
            padding: 11px 18px;
            border-radius: 8px;
            font-size: 13px;
        }

        .back:hover {
            background: #155e75;
        }

        .intro {
            margin-bottom: 25px;
        }

        .intro h2 {
            font-size: 21px;
            margin-bottom: 9px;
        }

        .intro p {
            color: #94a3b8;
            font-size: 14px;
        }

        .table-container {
            background: #151f32;
            border: 1px solid #263247;
            border-radius: 14px;
            padding: 24px;
            overflow-x: auto;
        }

        .table-heading {
            font-size: 17px;
            color: #e2e8f0;
            margin-bottom: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 750px;
        }

        th {
            text-align: left;
            padding: 16px 14px;
            background: #1e293b;
            color: #7dd3fc;
            font-size: 12px;
            letter-spacing: 0.5px;
            border-bottom: 1px solid #334155;
        }

        td {
            padding: 17px 14px;
            border-bottom: 1px solid #263247;
            color: #cbd5e1;
            font-size: 13px;
        }

        tr:hover td {
            background: #1b2940;
        }

        .type {
            display: inline-block;
            padding: 7px 12px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: bold;
        }

        .stock-in {
            color: #34d399;
            background: #064e3b;
        }

        .stock-out {
            color: #fca5a5;
            background: #7f1d1d;
        }

        .quantity {
            color: #f8fafc;
            font-weight: bold;
        }

        .empty {
            text-align: center;
            padding: 35px;
            color: #94a3b8;
        }

        @media(max-width: 750px) {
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
                padding: 18px;
            }

            .topbar {
                align-items: flex-start;
                gap: 12px;
            }

            .topbar h1 {
                font-size: 21px;
            }

            .table-container {
                padding: 14px;
            }
        }
    </style>
</head>

<body>

<aside class="sidebar">

    <div class="brand">SMART INVENTORY</div>

    <div class="menu-title">MAIN MENU</div>

    <a href="dashboard.jsp" class="nav-link">▣ &nbsp; Dashboard</a>

    <a href="products" class="nav-link">▤ &nbsp; Products</a>

    <a href="stock.jsp" class="nav-link">⇅ &nbsp; Stock Management</a>

    <a href="transactions.jsp" class="nav-link active">◷ &nbsp; Transactions</a>

    <div class="menu-title">ACCOUNT</div>

    <a href="logout" class="nav-link">↪ &nbsp; Logout</a>

</aside>

<main class="main">

    <div class="topbar">
        <h1>Transaction History</h1>
        <a href="dashboard.jsp" class="back">← Dashboard</a>
    </div>

    <div class="intro">
        <h2>Inventory Activity</h2>
        <p>View and track all stock in and stock out transactions.</p>
    </div>

    <div class="table-container">

        <h3 class="table-heading">Recent Transactions</h3>

        <table>
            <tr>
                <th>TRANSACTION ID</th>
                <th>PRODUCT ID</th>
                <th>PRODUCT NAME</th>
                <th>TYPE</th>
                <th>QUANTITY</th>
                <th>DATE</th>
            </tr>

            <%
            boolean hasTransactions = false;

            String sql =
                "SELECT st.transaction_id, st.product_id, " +
                "p.product_name, st.transaction_type, " +
                "st.quantity, st.transaction_date " +
                "FROM stock_transactions st " +
                "LEFT JOIN products p ON st.product_id = p.product_id " +
                "WHERE st.user_id = ? " +
                "ORDER BY st.transaction_date DESC";

            try (
                Connection con = DBConnection.getConnection();
                PreparedStatement ps = con.prepareStatement(sql)
            ) {
                ps.setInt(1, userId);

                try (ResultSet rs = ps.executeQuery()) {

                    while (rs.next()) {
                        hasTransactions = true;

                        String type = rs.getString("transaction_type");
                        boolean isStockIn = "STOCK_IN".equals(type);
            %>

            <tr>
                <td>#<%= rs.getInt("transaction_id") %></td>

                <td><%= rs.getInt("product_id") %></td>

                <td><%= rs.getString("product_name") == null
                    ? "Product unavailable"
                    : rs.getString("product_name") %></td>

                <td>
                    <span class="type <%= isStockIn ? "stock-in" : "stock-out" %>">
                        <%= type %>
                    </span>
                </td>

                <td class="quantity">
                    <%= rs.getInt("quantity") %> Units
                </td>

                <td><%= rs.getTimestamp("transaction_date") %></td>
            </tr>

            <%
                    }

                    if (!hasTransactions) {
            %>
                <tr>
                    <td colspan="6" class="empty">
                        No transactions available.
                    </td>
                </tr>
            <%
                    }
                }

            } catch (Exception e) {
                application.log("Unable to load transactions", e);
            %>
                <tr>
                    <td colspan="6" class="empty">
                        Unable to load transactions. Please try again.
                    </td>
                </tr>
            <%
            }
            %>

        </table>

    </div>

</main>

</body>
</html>
