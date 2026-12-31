
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Stock Management</title>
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
            min-height: 100vh;
            padding: 35px 20px;
        }

        .container {
            max-width: 1000px;
            margin: 40px auto;
        }

        .back {
            display: inline-block;
            color: #60a5fa;
            text-decoration: none;
            margin-bottom: 30px;
            font-size: 14px;
        }

        .back:hover {
            color: white;
        }

        .heading {
            margin-bottom: 35px;
        }

        .heading h1 {
            color: #f9fafb;
            font-size: 32px;
            margin-bottom: 12px;
        }

        .heading p {
            color: #94a3b8;
            font-size: 15px;
            line-height: 1.6;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 25px;
        }

        .card {
            display: block;
            text-decoration: none;
            background: #151f32;
            border: 1px solid #263247;
            border-radius: 18px;
            padding: 35px;
            min-height: 280px;
            transition: 0.3s;
        }

        .card:hover {
            transform: translateY(-6px);
        }

        .stock-in:hover {
            border-color: #34d399;
            box-shadow: 0 12px 30px rgba(52,211,153,0.12);
        }

        .stock-out:hover {
            border-color: #fb923c;
            box-shadow: 0 12px 30px rgba(251,146,60,0.12);
        }

        .icon {
            width: 65px;
            height: 65px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 15px;
            font-size: 35px;
            font-weight: bold;
            margin-bottom: 25px;
        }

        .stock-in .icon {
            background: #123d32;
            color: #34d399;
        }

        .stock-out .icon {
            background: #482b1c;
            color: #fb923c;
        }

        .card h2 {
            color: #f9fafb;
            font-size: 23px;
            margin-bottom: 14px;
        }

        .card p {
            color: #94a3b8;
            font-size: 14px;
            line-height: 1.7;
            margin-bottom: 25px;
        }

        .action {
            font-size: 14px;
            font-weight: bold;
        }

        .stock-in .action {
            color: #34d399;
        }

        .stock-out .action {
            color: #fb923c;
        }

        @media (max-width: 650px) {
            .cards {
                grid-template-columns: 1fr;
            }

            .heading h1 {
                font-size: 26px;
            }

            .card {
                padding: 28px;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <a class="back"
       href="<%= request.getContextPath() %>/dashboard.jsp">
        ← Back to Dashboard
    </a>

    <div class="heading">
        <h1>Stock Management</h1>
        <p>
            Manage your inventory by adding new stock
            or removing existing stock.
        </p>
    </div>

    <div class="cards">

        <a href="<%= request.getContextPath() %>/stock-in.jsp"
           class="card stock-in">

            <div class="icon">＋</div>

            <h2>Stock In</h2>

            <p>
                Add new products or increase the available
                quantity in your inventory.
            </p>

            <div class="action">
                Add Stock →
            </div>

        </a>

        <a href="<%= request.getContextPath() %>/stock-out.jsp"
           class="card stock-out">

            <div class="icon">−</div>

            <h2>Stock Out</h2>

            <p>
                Remove available products from your inventory
                and record stock usage.
            </p>

            <div class="action">
                Remove Stock →
            </div>

        </a>

    </div>

</div>

</body>
</html>
