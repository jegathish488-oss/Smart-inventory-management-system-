
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*, com.inventory.DBConnection" %>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }

    int userId = (Integer) session.getAttribute("userId");

    String success = request.getParameter("success");
    String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Stock Out</title>

    <style>
        * { box-sizing: border-box; }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #1c120d;
            color: #fff1e8;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 25px;
        }

        .container {
            width: 100%;
            max-width: 650px;
            background: #302017;
            padding: 40px;
            border: 1px solid #75452c;
            border-radius: 18px;
            box-shadow: 0 15px 45px rgba(0,0,0,0.4);
        }

        .icon {
            width: 60px;
            height: 60px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #61351e;
            color: #ffad70;
            border-radius: 15px;
            font-size: 30px;
            margin-bottom: 22px;
        }

        h1 {
            margin: 0;
            font-size: 30px;
            color: #ffffff;
        }

        .subtitle {
            color: #c9a994;
            margin: 10px 0 30px;
        }

        label {
            display: block;
            margin-top: 20px;
            margin-bottom: 9px;
            color: #ffe0c9;
            font-weight: bold;
        }

        input, select {
            width: 100%;
            padding: 15px;
            border: 1px solid #805237;
            border-radius: 9px;
            background: #21150f;
            color: white;
            font-size: 15px;
            outline: none;
        }

        input:focus, select:focus {
            border-color: #ffad70;
        }

        button {
            width: 100%;
            margin-top: 28px;
            padding: 15px;
            border: none;
            border-radius: 9px;
            background: #f28a42;
            color: #291509;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        button:hover { background: #ffad70; }

        .success {
            background: #164d39;
            color: #75f0b5;
            padding: 13px;
            border-radius: 8px;
        }

        .error {
            background: #542b2b;
            color: #ffaaaa;
            padding: 13px;
            border-radius: 8px;
        }

        .back {
            display: inline-block;
            margin-top: 25px;
            color: #ffb27e;
            text-decoration: none;
        }

        .back:hover { color: white; }
    </style>
</head>

<body>

<div class="container">

    <div class="icon">−</div>

    <h1>Stock Out</h1>
    <p class="subtitle">Remove available stock from your inventory.</p>

    <% if ("1".equals(success)) { %>
        <p class="success">Stock removed successfully!</p>
    <% } %>

    <% if ("invalid".equals(error)) { %>
        <p class="error">
            Invalid product ID or quantity. Please check your details.
        </p>
    <% } %>

    <form action="<%= request.getContextPath() %>/stock"
          method="post">

        <input type="hidden"
               name="transaction_type"
               value="STOCK_OUT">

        <label>Select Product</label>

        <select name="product_id" required>
            <option value="">-- Select Your Product --</option>

            <%
                try (Connection con = DBConnection.getConnection();
                     PreparedStatement ps = con.prepareStatement(
                         "SELECT product_id, product_name FROM products WHERE user_id = ? ORDER BY product_name")) {

                    ps.setInt(1, userId);

                    try (ResultSet rs = ps.executeQuery()) {
                        while (rs.next()) {
            %>

            <option value="<%= rs.getInt("product_id") %>">
                <%= rs.getString("product_name") %>
                (ID: <%= rs.getInt("product_id") %>)
            </option>

            <%
                        }
                    }
                } catch (Exception e) {
                    out.println("<option value=''>Unable to load products</option>");
                    e.printStackTrace();
                }
            %>

        </select>

        <label>Quantity</label>
        <input type="number"
               name="quantity"
               min="1"
               placeholder="Enter quantity to remove"
               required>

        <button type="submit">− Remove Stock</button>

    </form>

    <a class="back"
       href="<%= request.getContextPath() %>/dashboard.jsp">
       ← Back to Dashboard
    </a>

</div>

</body>
</html>
