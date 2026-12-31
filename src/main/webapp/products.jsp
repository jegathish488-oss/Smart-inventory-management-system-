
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
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #080f1e;
            color: #e2e8f0;
        }

        /* SIDEBAR */
        .sidebar {
            width: 250px;
            height: 100vh;
            position: fixed;
            left: 0;
            top: 0;
            background: #101a2d;
            padding: 30px 18px;
            border-right: 1px solid #263750;
        }

        .logo {
            color: #38bdf8;
            font-size: 20px;
            font-weight: 800;
            margin-bottom: 42px;
            letter-spacing: 1px;
            padding-left: 10px;
        }

        .menu-title {
            color: #64748b;
            font-size: 11px;
            font-weight: bold;
            letter-spacing: 1.5px;
            margin: 20px 10px 12px;
        }

        .sidebar a {
            display: flex;
            align-items: center;
            gap: 12px;
            text-decoration: none;
            color: #94a3b8;
            padding: 14px;
            margin-bottom: 8px;
            border-radius: 10px;
            transition: 0.3s;
            font-size: 14px;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: #1c3048;
            color: #38bdf8;
        }

        .sidebar a.active {
            border-left: 3px solid #38bdf8;
        }

        /* MAIN */
        .main {
            margin-left: 250px;
            padding: 35px;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 32px;
            gap: 15px;
        }

        h1 {
            font-size: 29px;
            color: #f8fafc;
            font-weight: 750;
        }

        .subtitle {
            color: #94a3b8;
            margin-top: 8px;
            font-size: 14px;
        }

        .user {
            background: #14253a;
            border: 1px solid #28415e;
            padding: 12px 18px;
            border-radius: 10px;
            color: #38bdf8;
            font-size: 13px;
            font-weight: bold;
        }

        .page-tag {
            display: inline-block;
            color: #38bdf8;
            background: #102b40;
            border: 1px solid #1e4966;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: bold;
            margin-bottom: 12px;
        }

        /* PANELS */
        .panel {
            background: linear-gradient(145deg, #111d31, #101a2b);
            border: 1px solid #263750;
            border-radius: 16px;
            padding: 27px;
            margin-bottom: 25px;
            box-shadow: 0 12px 30px rgba(0,0,0,0.12);
        }

        .panel-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 24px;
            gap: 12px;
        }

        h2 {
            color: #f8fafc;
            font-size: 19px;
        }

        .section-subtitle {
            color: #8494aa;
            font-size: 12px;
            margin-top: 6px;
        }

        .section-icon {
            width: 42px;
            height: 42px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 11px;
            background: #12334a;
            color: #38bdf8;
            font-size: 20px;
        }

        /* ADD PRODUCT FORM */
        .form-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 18px;
        }

        .field {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .field label {
            color: #a9b8ca;
            font-size: 12px;
            font-weight: 600;
        }

        input, select {
            width: 100%;
            padding: 14px;
            background: #091426;
            border: 1px solid #30425c;
            color: #f8fafc;
            border-radius: 9px;
            outline: none;
            font-size: 13px;
            transition: 0.25s;
        }

        input:focus, select:focus {
            border-color: #38bdf8;
            box-shadow: 0 0 0 3px rgba(56,189,248,0.10);
        }

        input::placeholder {
            color: #64748b;
        }

        button {
            padding: 13px 19px;
            border: none;
            border-radius: 9px;
            background: #0284c7;
            color: white;
            cursor: pointer;
            font-weight: bold;
            font-size: 13px;
            transition: 0.25s;
        }

        button:hover {
            background: #0369a1;
            transform: translateY(-1px);
        }

        .add-btn {
            grid-column: 1 / -1;
            width: fit-content;
            padding: 14px 24px;
            margin-top: 4px;
            background: linear-gradient(135deg, #0284c7, #0ea5e9);
        }

        /* SEARCH FILTER */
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

        /* TABLE */
        .table-wrapper {
            width: 100%;
            overflow-x: auto;
            border: 1px solid #263750;
            border-radius: 12px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 900px;
        }

        th {
            background: #1a2b42;
            color: #38bdf8;
            padding: 17px 12px;
            font-size: 12px;
            text-align: center;
            font-weight: 700;
            white-space: nowrap;
        }

        td {
            padding: 16px 12px;
            border-bottom: 1px solid #263750;
            text-align: center;
            color: #cbd5e1;
            font-size: 13px;
        }

        tbody tr {
            transition: 0.2s;
        }

        tbody tr:hover td {
            background: #17283e;
        }

        tbody tr:last-child td {
            border-bottom: none;
        }

        .product-name {
            color: #f1f5f9;
            font-weight: 600;
        }

        .product-id {
            color: #7dd3fc;
            font-weight: bold;
        }

        .low-stock {
            color: #fca5a5;
            background: #451a1a;
            border: 1px solid #7f2929;
            padding: 7px 11px;
            border-radius: 20px;
            font-size: 10px;
            font-weight: bold;
            white-space: nowrap;
        }

        .normal-stock {
            color: #86efac;
            background: #123524;
            border: 1px solid #246342;
            padding: 7px 11px;
            border-radius: 20px;
            font-size: 10px;
            font-weight: bold;
            white-space: nowrap;
        }

        .action-form {
            display: inline;
        }

        .action-form button {
            margin: 3px;
            padding: 9px 12px;
            font-size: 11px;
        }

        .edit-btn {
            background: #1d4ed8;
        }

        .edit-btn:hover {
            background: #1e40af;
        }

        .delete-btn {
            background: #b91c1c;
        }

        .delete-btn:hover {
            background: #991b1b;
        }

        .empty {
            color: #94a3b8;
            padding: 35px;
            text-align: center;
        }

        .table-info {
            color: #8494aa;
            font-size: 12px;
            margin-bottom: 14px;
        }

        /* RESPONSIVE */
        @media(max-width: 1100px) {
            .sidebar {
                width: 210px;
            }

            .main {
                margin-left: 210px;
                padding: 25px;
            }

            .form-grid {
                grid-template-columns: repeat(2, 1fr);
            }

            .filter-form {
                grid-template-columns: 1fr 1fr;
            }
        }

        @media(max-width: 650px) {
            .sidebar {
                position: relative;
                width: 100%;
                height: auto;
                padding: 18px;
            }

            .logo {
                margin-bottom: 15px;
            }

            .menu-title {
                display: none;
            }

            .sidebar a {
                display: inline-flex;
                padding: 10px;
                margin: 3px;
                font-size: 12px;
            }

            .main {
                margin-left: 0;
                padding: 18px;
            }

            .topbar {
                align-items: flex-start;
                flex-direction: column;
            }

            h1 {
                font-size: 24px;
            }

            .form-grid,
            .filter-form {
                grid-template-columns: 1fr;
            }

            .add-btn {
                width: 100%;
            }

            .panel {
                padding: 18px;
            }
        }
    </style>
</head>

<body>

<div class="sidebar">

    <div class="logo">✦ SMART INVENTORY</div>

    <div class="menu-title">MAIN MENU</div>

    <a href="<%= request.getContextPath() %>/dashboard.jsp">
        ◈ Dashboard
    </a>

    <a href="<%= request.getContextPath() %>/products" class="active">
        ▣ Products
    </a>

    <a href="<%= request.getContextPath() %>/stock.jsp">
        ⇄ Stock Management
    </a>

    <a href="<%= request.getContextPath() %>/transactions.jsp">
        ▤ Transactions
    </a>

    <div class="menu-title">ACCOUNT</div>

    <a href="<%= request.getContextPath() %>/logout">
        ↪ Logout
    </a>

</div>

<div class="main">

    <div class="topbar">

        <div>
            <div class="page-tag">INVENTORY CONTROL</div>
            <h1>Product Management</h1>
            <p class="subtitle">
                Manage, organize and monitor your inventory products.
            </p>
        </div>

        <div class="user">✦ Admin Panel</div>

    </div>

    <!-- ADD PRODUCT -->

    <div class="panel">

        <div class="panel-heading">

            <div>
                <h2>＋ Add New Product</h2>
                <p class="section-subtitle">
                    Enter the product details to add it to your inventory.
                </p>
            </div>

            <div class="section-icon">＋</div>

        </div>

        <form action="<%= request.getContextPath() %>/products"
              method="post">

            <input type="hidden" name="action" value="add">

            <div class="form-grid">

                <div class="field">
                    <label>PRODUCT NAME</label>
                    <input type="text" name="product_name"
                           placeholder="Enter product name"
                           maxlength="100" required>
                </div>

                <div class="field">
                    <label>CATEGORY</label>
                    <input type="text" name="category"
                           placeholder="Enter category"
                           maxlength="50">
                </div>

                <div class="field">
                    <label>QUANTITY</label>
                    <input type="number" name="quantity"
                           placeholder="Enter quantity"
                           min="0" required>
                </div>

                <div class="field">
                    <label>PRICE</label>
                    <input type="number" name="price"
                           placeholder="Enter price"
                           min="0" step="0.01" required>
                </div>

                <div class="field">
                    <label>SUPPLIER</label>
                    <input type="text" name="supplier"
                           placeholder="Enter supplier name"
                           maxlength="100">
                </div>

                <div class="field">
                    <label>MINIMUM STOCK</label>
                    <input type="number" name="min_stock"
                           placeholder="Minimum stock"
                           min="0" value="5" required>
                </div>

                <button type="submit" class="add-btn">
                    ＋ Add Product
                </button>

            </div>
        </form>

    </div>

    <!-- PRODUCT LIST -->

    <div class="panel">

        <div class="panel-heading">

            <div>
                <h2>▤ Product List</h2>
                <p class="section-subtitle">
                    View, search, filter and manage your products.
                </p>
            </div>

            <div class="section-icon">▤</div>

        </div>

        <p class="table-info">
            PRODUCT INVENTORY DETAILS
        </p>

        <form action="<%= request.getContextPath() %>/products"
              method="get" class="filter-form">

            <input type="text"
                   name="search"
                   placeholder="⌕ Search Product Name..."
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

                <thead>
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
                </thead>

                <tbody>

                <%
                    if (products != null && !products.isEmpty()) {
                        for (Map<String, Object> p : products) {
                %>

                    <tr>

                        <td class="product-id">
                            <%= p.get("product_id") %>
                        </td>

                        <td class="product-name">
                            <%= p.get("product_name") %>
                        </td>

                        <td>
                            <%= p.get("category") %>
                        </td>

                        <td>
                            <%= p.get("quantity") %>
                        </td>

                        <td>
                            ₹ <%= p.get("price") %>
                        </td>

                        <td>
                            <%= p.get("supplier") %>
                        </td>

                        <td>
                            <%= p.get("min_stock") %>
                        </td>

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
                        <td colspan="9" class="empty">
                            No products found.
                        </td>
                    </tr>

                <%
                    }
                %>

                </tbody>

            </table>

        </div>

    </div>

</div>

</body>
</html>
