
<%@ page import="java.util.List,java.util.Map" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }

    List<Map<String, Object>> products =
        (List<Map<String, Object>>) request.getAttribute("products");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Product Management | Smart Inventory</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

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
            width: 240px;
            height: 100vh;
            position: fixed;
            left: 0;
            top: 0;
            background: #111827;
            padding: 30px 20px;
            border-right: 1px solid #263247;
        }

        .logo {
            color: #38bdf8;
            font-size: 21px;
            font-weight: bold;
            margin-bottom: 40px;
        }

        .sidebar a {
            display: block;
            text-decoration: none;
            color: #9ca3af;
            padding: 14px;
            margin-bottom: 10px;
            border-radius: 8px;
            transition: 0.3s;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: #1e293b;
            color: #38bdf8;
        }

        .main {
            margin-left: 240px;
            padding: 35px;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        h1 {
            font-size: 28px;
            color: #f8fafc;
        }

        .subtitle {
            color: #94a3b8;
            margin-top: 8px;
        }

        .user {
            background: #1e293b;
            padding: 12px 18px;
            border-radius: 8px;
            color: #38bdf8;
        }

        .panel {
            background: #111827;
            border: 1px solid #263247;
            border-radius: 14px;
            padding: 25px;
            margin-bottom: 25px;
        }

        h2 {
            color: #f8fafc;
            font-size: 20px;
            margin-bottom: 22px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
        }

        input, select {
            width: 100%;
            padding: 13px;
            background: #0b1120;
            border: 1px solid #334155;
            color: #f8fafc;
            border-radius: 8px;
            outline: none;
        }

        input:focus, select:focus {
            border-color: #38bdf8;
        }

        input::placeholder {
            color: #64748b;
        }

        button {
            padding: 12px 18px;
            border: none;
            border-radius: 8px;
            background: #0284c7;
            color: white;
            cursor: pointer;
            font-weight: bold;
            transition: 0.3s;
        }

        button:hover {
            background: #0369a1;
        }

        .add-btn {
            grid-column: 1 / -1;
            width: fit-content;
        }

        .filter-form {
            display: grid;
            grid-template-columns: 2fr 1fr auto auto;
            gap: 12px;
            margin-bottom: 22px;
        }

        .clear-btn {
            background: #334155;
        }

        .clear-btn:hover {
            background: #475569;
        }

        .table-wrapper {
            width: 100%;
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 850px;
        }

        th {
            background: #1e293b;
            color: #38bdf8;
            padding: 15px 12px;
            font-size: 13px;
            text-align: center;
        }

        td {
            padding: 14px 12px;
            border-bottom: 1px solid #263247;
            text-align: center;
            color: #cbd5e1;
            font-size: 14px;
        }

        tr:hover td {
            background: #172033;
        }

        .low-stock {
            color: #fca5a5;
            background: #451a1a;
            padding: 7px 11px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: bold;
        }

        .normal-stock {
            color: #86efac;
            background: #123524;
            padding: 7px 11px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: bold;
        }

        .action-form {
            display: inline;
        }

        .action-form button {
            margin: 3px;
            padding: 8px 12px;
            font-size: 12px;
        }

        .edit-btn {
            background: #2563eb;
        }

        .delete-btn {
            background: #dc2626;
        }

        .delete-btn:hover {
            background: #b91c1c;
        }

        .empty {
            color: #94a3b8;
            padding: 25px;
        }

        @media(max-width: 900px) {
            .sidebar {
                width: 190px;
            }

            .main {
                margin-left: 190px;
                padding: 22px;
            }

            .form-grid {
                grid-template-columns: repeat(2, 1fr);
            }

            .filter-form {
                grid-template-columns: 1fr 1fr;
            }
        }

        @media(max-width: 600px) {
            .sidebar {
                position: relative;
                width: 100%;
                height: auto;
                padding: 15px;
            }

            .logo {
                margin-bottom: 15px;
            }

            .sidebar a {
                display: inline-block;
                padding: 9px;
                margin: 3px;
                font-size: 13px;
            }

            .main {
                margin-left: 0;
                padding: 18px;
            }

            .topbar {
                align-items: flex-start;
                gap: 15px;
                flex-direction: column;
            }

            .form-grid,
            .filter-form {
                grid-template-columns: 1fr;
            }

            .add-btn {
                width: 100%;
            }
        }
    </style>
</head>

<body>

<div class="sidebar">
    <div class="logo">✦ SMART INVENTORY</div>

    <a href="<%= request.getContextPath() %>/dashboard.jsp">Dashboard</a>
    <a href="<%= request.getContextPath() %>/products" class="active">Products</a>
    <a href="<%= request.getContextPath() %>/stock.jsp">Stock Management</a>
    <a href="<%= request.getContextPath() %>/transactions.jsp">Transactions</a>
    <a href="<%= request.getContextPath() %>/logout">Logout</a>
</div>

<div class="main">

    <div class="topbar">
        <div>
            <h1>Product Management</h1>
            <p class="subtitle">Manage and monitor your inventory products.</p>
        </div>

        <div class="user">Admin Panel</div>
    </div>

    <div class="panel">
        <h2>＋ Add New Product</h2>

        <form action="<%= request.getContextPath() %>/products"
              method="post">

            <input type="hidden" name="action" value="add">

            <div class="form-grid">

                <input type="text" name="product_name"
                       placeholder="Product Name"
                       maxlength="100" required>

                <input type="text" name="category"
                       placeholder="Category"
                       maxlength="50">

                <input type="number" name="quantity"
                       placeholder="Quantity"
                       min="0" required>

                <input type="number" name="price"
                       placeholder="Price"
                       min="0" step="0.01" required>

                <input type="text" name="supplier"
                       placeholder="Supplier"
                       maxlength="100">

                <input type="number" name="min_stock"
                       placeholder="Minimum Stock"
                       min="0" value="5" required>

                <button type="submit" class="add-btn">
                    + Add Product
                </button>

            </div>
        </form>
    </div>

    <div class="panel">
        <h2>Product List</h2>

        <form action="<%= request.getContextPath() %>/products"
              method="get" class="filter-form">

            <input type="text"
                   name="search"
                   placeholder="Search Product Name..."
                   value="<%= request.getAttribute("search") != null ? request.getAttribute("search") : "" %>">

            <select name="category">
                <option value="">All Categories</option>

                <option value="Electronics"
                    <%= "Electronics".equals(request.getAttribute("selectedCategory")) ? "selected" : "" %>>
                    Electronics
                </option>

                <option value="Furniture"
                    <%= "Furniture".equals(request.getAttribute("selectedCategory")) ? "selected" : "" %>>
                    Furniture
                </option>

                <option value="Clothing"
                    <%= "Clothing".equals(request.getAttribute("selectedCategory")) ? "selected" : "" %>>
                    Clothing
                </option>
            </select>

            <button type="submit">Search</button>

            <a href="<%= request.getContextPath() %>/products">
                <button type="button" class="clear-btn">Clear</button>
            </a>

        </form>

        <div class="table-wrapper">
            <table>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Category</th>
                    <th>Quantity</th>
                    <th>Price</th>
                    <th>Supplier</th>
                    <th>Min Stock</th>
                    <th>Stock Status</th>
                    <th>Actions</th>
                </tr>

                <%
                    if (products != null && !products.isEmpty()) {
                        for (Map<String, Object> p : products) {
                %>

                <tr>
                    <td><%= p.get("product_id") %></td>
                    <td><%= p.get("product_name") %></td>
                    <td><%= p.get("category") %></td>
                    <td><%= p.get("quantity") %></td>
                    <td><%= p.get("price") %></td>
                    <td><%= p.get("supplier") %></td>
                    <td><%= p.get("min_stock") %></td>

                    <td>
                        <%
                            int quantity = ((Number)p.get("quantity")).intValue();
                            int minStock = ((Number)p.get("min_stock")).intValue();

                            if (quantity <= minStock) {
                        %>
                            <span class="low-stock">LOW STOCK</span>
                        <%
                            } else {
                        %>
                            <span class="normal-stock">NORMAL</span>
                        <%
                            }
                        %>
                    </td>

                    <td>
                        <form class="action-form"
                              action="<%= request.getContextPath() %>/edit-product.jsp"
                              method="get">

                            <input type="hidden" name="id"
                                   value="<%= p.get("product_id") %>">

                            <button type="submit" class="edit-btn">
                                Edit
                            </button>
                        </form>

                        <form class="action-form"
                              action="<%= request.getContextPath() %>/products"
                              method="post"
                              onsubmit="return confirm('Are you sure you want to delete this product?');">

                            <input type="hidden" name="action" value="delete">

                            <input type="hidden" name="product_id"
                                   value="<%= p.get("product_id") %>">

                            <button type="submit" class="delete-btn">
                                Delete
                            </button>
                        </form>
                    </td>
                </tr>

                <%
                        }
                    } else {
                %>

                <tr>
                    <td colspan="9" class="empty">No products found.</td>
                </tr>

                <%
                    }
                %>

            </table>
        </div>
    </div>

</div>

</body>
</html>
