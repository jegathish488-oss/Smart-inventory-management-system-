
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }

    String success = request.getParameter("success");
    String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Stock Management</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f1f4f9;
            margin: 0;
            padding: 25px;
        }

        .container {
            max-width: 750px;
            margin: 40px auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px #ddd;
        }

        h1 {
            color: #203b5c;
        }

        label {
            display: block;
            margin-top: 15px;
            color: #203b5c;
            font-weight: bold;
        }

        input, select {
            width: 100%;
            padding: 12px;
            margin-top: 7px;
            box-sizing: border-box;
        }

        button {
            background: #203b5c;
            color: white;
            border: none;
            padding: 13px 25px;
            margin-top: 20px;
            border-radius: 5px;
            cursor: pointer;
        }

        .success {
            color: green;
            background: #e7f8e7;
            padding: 12px;
        }

        .error {
            color: #c0392b;
            background: #fdeaea;
            padding: 12px;
        }

        a {
            color: #203b5c;
        }
    </style>
</head>

<body>

<div class="container">

    <h1>Stock Management</h1>

    <p>
        <a href="<%= request.getContextPath() %>/dashboard.jsp">
            Back to Dashboard
        </a>
    </p>

    <% if ("1".equals(success)) { %>
        <p class="success">
            Stock transaction completed successfully!
        </p>
    <% } %>

    <% if ("invalid".equals(error)) { %>
        <p class="error">
            Invalid product ID or quantity. Please check your details.
        </p>
    <% } %>

    <h2>Stock In / Stock Out</h2>

    <form action="<%= request.getContextPath() %>/stock"
          method="post">

        <label>Product ID</label>
        <input type="number"
               name="product_id"
               min="1"
               placeholder="Enter Product ID"
               required>

        <label>Transaction Type</label>
        <select name="transaction_type" required>
            <option value="">Select Transaction</option>
            <option value="STOCK_IN">Stock In</option>
            <option value="STOCK_OUT">Stock Out</option>
        </select>

        <label>Quantity</label>
        <input type="number"
               name="quantity"
               min="1"
               placeholder="Enter Quantity"
               required>

        <button type="submit">Submit Transaction</button>

    </form>

</div>

</body>
</html>
