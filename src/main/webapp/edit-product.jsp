
<%@ page import="java.sql.*" %>
<%@ page import="com.inventory.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }

    int userId = (Integer) session.getAttribute("userId");

    String id = request.getParameter("id");

    if (id == null || !id.matches("\\d+")) {
        response.sendRedirect(request.getContextPath() + "/products");
        return;
    }

    String productName = "";
    String category = "";
    int quantity = 0;
    java.math.BigDecimal price = java.math.BigDecimal.ZERO;
    String supplier = "";
    int minStock = 0;
    boolean found = false;

    String sql = "SELECT * FROM products WHERE product_id = ? AND user_id = ?";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setInt(1, Integer.parseInt(id));
        ps.setInt(2, userId);

        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                productName = rs.getString("product_name");
                category = rs.getString("category");
                quantity = rs.getInt("quantity");
                price = rs.getBigDecimal("price");
                supplier = rs.getString("supplier");
                minStock = rs.getInt("min_stock");
                found = true;
            }
        }
    } catch (Exception e) {
        throw new ServletException("Unable to load product", e);
    }

    if (!found) {
        response.sendRedirect(request.getContextPath() + "/products");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Product | Smart Inventory</title>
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
            min-height: 100vh;
            padding: 35px 18px;
        }

        .container {
            max-width: 750px;
            margin: 25px auto;
        }

        .back-link {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            color: #38bdf8;
            text-decoration: none;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 22px;
            transition: 0.3s;
        }

        .back-link:hover {
            color: #7dd3fc;
            transform: translateX(-3px);
        }

        .header {
            margin-bottom: 25px;
        }

        .tag {
            display: inline-block;
            background: #102b40;
            color: #38bdf8;
            border: 1px solid #1e4966;
            padding: 7px 13px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: bold;
            letter-spacing: 1px;
            margin-bottom: 14px;
        }

        h1 {
            color: #f8fafc;
            font-size: 30px;
            margin-bottom: 9px;
        }

        .subtitle {
            color: #94a3b8;
            font-size: 14px;
            line-height: 1.6;
        }

        .card {
            background: linear-gradient(145deg, #111d31, #101a2b);
            border: 1px solid #263750;
            border-radius: 17px;
            padding: 32px;
            box-shadow: 0 15px 40px rgba(0,0,0,0.18);
        }

        .card-heading {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 15px;
            margin-bottom: 27px;
        }

        h2 {
            font-size: 19px;
            color: #f8fafc;
        }

        .card-subtitle {
            color: #8494aa;
            font-size: 12px;
            margin-top: 6px;
        }

        .icon {
            width: 46px;
            height: 46px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #12334a;
            color: #38bdf8;
            font-size: 22px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .field {
            display: flex;
            flex-direction: column;
            gap: 9px;
        }

        .field label {
            color: #a9b8ca;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 0.5px;
        }

        input {
            width: 100%;
            padding: 14px;
            background: #091426;
            border: 1px solid #30425c;
            border-radius: 9px;
            color: #f8fafc;
            font-size: 14px;
            outline: none;
            transition: 0.25s;
        }

        input:focus {
            border-color: #38bdf8;
            box-shadow: 0 0 0 3px rgba(56,189,248,0.10);
        }

        .actions {
            display: flex;
            gap: 12px;
            margin-top: 30px;
        }

        button {
            flex: 1;
            padding: 14px 20px;
            border: none;
            border-radius: 9px;
            background: linear-gradient(135deg, #0284c7, #0ea5e9);
            color: white;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.25s;
        }

        button:hover {
            background: #0369a1;
            transform: translateY(-2px);
        }

        .cancel-btn {
            flex: 1;
            text-decoration: none;
            text-align: center;
            padding: 14px 20px;
            border-radius: 9px;
            background: #263750;
            color: #cbd5e1;
            font-size: 14px;
            font-weight: bold;
            transition: 0.25s;
        }

        .cancel-btn:hover {
            background: #334155;
        }

        .product-id {
            color: #38bdf8;
            font-size: 13px;
            margin-top: 10px;
        }

        .footer {
            text-align: center;
            color: #64748b;
            font-size: 12px;
            margin-top: 25px;
        }

        @media(max-width: 600px) {
            body {
                padding: 20px 13px;
            }

            .card {
                padding: 22px 17px;
            }

            h1 {
                font-size: 25px;
            }

            .form-grid {
                grid-template-columns: 1fr;
            }

            .actions {
                flex-direction: column;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <a class="back-link"
       href="<%= request.getContextPath() %>/products">
        ← Back to Products
    </a>

    <div class="header">
        <div class="tag">INVENTORY CONTROL</div>

        <h1>Edit Product</h1>

        <p class="subtitle">
            Update your product information and inventory details.
        </p>

        <p class="product-id">
            Product ID: #<%= id %>
        </p>
    </div>

    <div class="card">

        <div class="card-heading">

            <div>
                <h2>✎ Product Information</h2>
                <p class="card-subtitle">
                    Modify the details below and save your changes.
                </p>
            </div>

            <div class="icon">✎</div>

        </div>

        <form action="<%= request.getContextPath() %>/products"
              method="post">

            <input type="hidden" name="action" value="update">

            <input type="hidden" name="product_id"
                   value="<%= id %>">

            <div class="form-grid">

                <div class="field">
                    <label>PRODUCT NAME</label>
                    <input type="text"
                           name="product_name"
                           value="<%= productName %>"
                           maxlength="100"
                           required>
                </div>

                <div class="field">
                    <label>CATEGORY</label>
                    <input type="text"
                           name="category"
                           value="<%= category %>"
                           maxlength="50">
                </div>

                <div class="field">
                    <label>QUANTITY</label>
                    <input type="number"
                           name="quantity"
                           value="<%= quantity %>"
                           min="0"
                           required>
                </div>

                <div class="field">
                    <label>PRICE (₹)</label>
                    <input type="number"
                           name="price"
                           value="<%= price %>"
                           min="0"
                           step="0.01"
                           required>
                </div>

                <div class="field">
                    <label>SUPPLIER</label>
                    <input type="text"
                           name="supplier"
                           value="<%= supplier %>"
                           maxlength="100">
                </div>

                <div class="field">
                    <label>MINIMUM STOCK</label>
                    <input type="number"
                           name="min_stock"
                           value="<%= minStock %>"
                           min="0"
                           required>
                </div>

            </div>

            <div class="actions">

                <button type="submit">
                    ✓ Update Product
                </button>

                <a class="cancel-btn"
                   href="<%= request.getContextPath() %>/products">
                    Cancel
                </a>

            </div>

        </form>

    </div>

    <div class="footer">
        Smart Inventory Management System
    </div>

</div>

</body>
</html>
