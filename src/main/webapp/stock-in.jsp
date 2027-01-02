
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
    <title>Stock In</title>

    <style>
        * { box-sizing: border-box; }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #071b18;
            color: #e8fff5;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 25px;
        }

        .container {
            width: 100%;
            max-width: 650px;
            background: #102c25;
            padding: 40px;
            border: 1px solid #21634c;
            border-radius: 18px;
            box-shadow: 0 15px 45px rgba(0,0,0,0.35);
        }

        .icon {
            width: 60px;
            height: 60px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #164d39;
            color: #55e6a5;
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
            color: #9bbcaf;
            margin: 10px 0 30px;
        }

        label {
            display: block;
            margin-top: 20px;
            margin-bottom: 9px;
            color: #c8f5df;
            font-weight: bold;
        }

        input, select {
            width: 100%;
            padding: 15px;
            border: 1px solid #326c56;
            border-radius: 9px;
            background: #0a211b;
            color: white;
            font-size: 15px;
            outline: none;
        }

        input:focus, select:focus {
            border-color: #55e6a5;
        }

        button {
            width: 100%;
            margin-top: 28px;
            padding: 15px;
            border: none;
            border-radius: 9px;
            background: #24b879;
            color: #062419;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        button:hover { background: #55e6a5; }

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
            color: #75dcb0;
            text-decoration: none;
        }

        .back:hover { color: white; }
    </style>
</head>

<body>

<div class="container">

    <div class="icon">＋</div>

    <h1>Stock In</h1>
    <p class="subtitle">Add new stock quantity to your inventory.</p>

    <% if ("1".equals(success)) { %>
        <p class="success">Stock added successfully!</p>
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
               value="STOCK_IN">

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
               placeholder="Enter quantity to add"
               required>

        <button type="submit">＋ Add Stock</button>

    </form>

    <a class="back"
       href="<%= request.getContextPath() %>/dashboard.jsp">
       ← Back to Dashboard
    </a>

</div>

</body>
</html>
