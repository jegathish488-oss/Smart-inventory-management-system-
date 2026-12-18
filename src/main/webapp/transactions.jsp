
<%@ page import="java.sql.*" %>
<%@ page import="com.inventory.DBConnection" %>

<%
if (session.getAttribute("userId") == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Transaction History</title>

    <style>
        body {
            font-family: Arial;
            background: #f0f3f8;
            padding: 30px;
        }

        .container {
            background: white;
            padding: 25px;
            border-radius: 10px;
        }

        h1 {
            color: #203d60;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: center;
        }

        th {
            background: #203d60;
            color: white;
        }

        a {
            color: #203d60;
        }
    </style>
</head>

<body>

<div class="container">

    <h1>Transaction History</h1>

    <a href="dashboard.jsp">Back to Dashboard</a>

    <table>
        <tr>
            <th>Transaction ID</th>
            <th>Product ID</th>
            <th>Product Name</th>
            <th>Transaction Type</th>
            <th>Quantity</th>
            <th>Date</th>
        </tr>

        <%
        try (
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "SELECT st.transaction_id, st.product_id, " +
                "p.product_name, st.transaction_type, " +
                "st.quantity, st.transaction_date " +
                "FROM stock_transactions st " +
                "LEFT JOIN products p ON st.product_id = p.product_id " +
                "ORDER BY st.transaction_date DESC"
            );

            ResultSet rs = ps.executeQuery()
        ) {
            while (rs.next()) {
        %>

        <tr>
            <td><%= rs.getInt("transaction_id") %></td>
            <td><%= rs.getInt("product_id") %></td>
            <td><%= rs.getString("product_name") %></td>
            <td><%= rs.getString("transaction_type") %></td>
            <td><%= rs.getInt("quantity") %></td>
            <td><%= rs.getTimestamp("transaction_date") %></td>
        </tr>

        <%
            }
        } catch (Exception e) {
        %>
            <tr>
                <td colspan="6">Unable to load transactions.</td>
            </tr>
        <%
            e.printStackTrace();
        }
        %>

    </table>

</div>

</body>
</html>
