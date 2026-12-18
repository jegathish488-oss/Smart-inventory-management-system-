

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
    <title>Manage Products</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f1f4f9;
            margin: 0;
            padding: 25px;
        }

        h1, h2 { color: #203b5c; }

        .container {
            max-width: 1200px;
            margin: auto;
        }

        .form-box, .table-box {
            background: white;
            padding: 25px;
            margin-bottom: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 10px #ddd;
        }

        input {
            padding: 11px;
            margin: 7px;
            width: 28%;
            box-sizing: border-box;
        }

        button {
            background: #203b5c;
            color: white;
            border: none;
            padding: 10px 18px;
            cursor: pointer;
            border-radius: 5px;
        }

        .delete-btn {
            background: #c0392b;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 10px;
            border: 1px solid #ddd;
            text-align: center;
        }

        th {
            background: #203b5c;
            color: white;
        }

        .action-form {
            display: inline;
        }

        .action-form button {
            margin: 3px;
        }
        .low-stock {
    color: white;
    background: #e74c3c;
    padding: 5px 10px;
    border-radius: 5px;
    font-weight: bold;
}

.normal-stock {
    color: white;
    background: #27ae60;
    padding: 5px 10px;
    border-radius: 5px;
    font-weight: bold;
}
    </style>
</head>

<body>
<div class="container">

    <h1>Product Management</h1>
    <p><a href="<%= request.getContextPath() %>/dashboard.jsp">Back to Dashboard</a></p>

    <div class="form-box">
        <h2>Add New Product</h2>

        <form action="<%= request.getContextPath() %>/products"
              method="post">

            <input type="hidden" name="action" value="add">

            <input type="text" name="product_name"
                   placeholder="Product Name" maxlength="100" required>

            <input type="text" name="category"
                   placeholder="Category" maxlength="50">

            <input type="number" name="quantity"
                   placeholder="Quantity" min="0" required>

            <input type="number" name="price"
                   placeholder="Price" min="0" step="0.01" required>

            <input type="text" name="supplier"
                   placeholder="Supplier" maxlength="100">

            <input type="number" name="min_stock"
                   placeholder="Minimum Stock" min="0" value="5" required>

            <button type="submit">Add Product</button>
        </form>
    </div>

    <div class="table-box">
        <h2>Product List</h2>
       
<form action="products" method="get">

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

    <a href="products">
        <button type="button">Clear</button>
    </a>

</form>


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

                <td>
                    <%= p.get("product_name") %>
                </td>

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
                        <button type="submit">Edit</button>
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
              <td colspan="9">No products found.</td>
            </tr>
            <%
                }
            %>
        </table>
    </div>

</div>
</body>
</html>

