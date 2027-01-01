
```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Smart Inventory - Register</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: Arial, sans-serif;
            min-height: 100vh;
            background: #080d19;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 25px;
            color: #f1f5f9;
        }

        .container {
            width: 950px;
            max-width: 100%;
            min-height: 560px;
            display: flex;
            background: #111827;
            border: 1px solid #253247;
            border-radius: 22px;
            overflow: hidden;
            box-shadow: 0 25px 70px rgba(0,0,0,0.45);
        }

        .left-panel {
            width: 48%;
            background: linear-gradient(145deg, #123b52, #101d35, #111827);
            padding: 50px 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            border-right: 1px solid #26394e;
        }

        .logo {
            width: 105px;
            height: 105px;
            border-radius: 25px;
            background: rgba(34,211,238,0.12);
            border: 1px solid rgba(34,211,238,0.3);
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 55px;
            margin-bottom: 28px;
        }

        .left-panel h1 {
            font-size: 32px;
            color: #ffffff;
            margin-bottom: 16px;
        }

        .left-panel h1 span {
            color: #22d3ee;
        }

        .left-panel p {
            font-size: 14px;
            line-height: 1.9;
            color: #a8b7ca;
            max-width: 320px;
        }

        .tagline {
            margin-top: 35px;
            padding: 10px 18px;
            border: 1px solid #28546a;
            border-radius: 30px;
            color: #67e8f9;
            font-size: 12px;
            letter-spacing: 1px;
        }

        .right-panel {
            width: 52%;
            padding: 50px 55px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .small-heading {
            color: #22d3ee;
            font-size: 12px;
            font-weight: bold;
            letter-spacing: 2px;
            margin-bottom: 15px;
        }

        .right-panel h2 {
            color: #f8fafc;
            font-size: 32px;
            margin-bottom: 12px;
        }

        .subtitle {
            color: #94a3b8;
            font-size: 14px;
            margin-bottom: 28px;
        }

        label {
            display: block;
            color: #cbd5e1;
            font-size: 13px;
            font-weight: bold;
            margin-bottom: 8px;
        }

        input {
            width: 100%;
            padding: 14px;
            margin-bottom: 20px;
            background: #0b1220;
            border: 1px solid #334155;
            border-radius: 9px;
            color: #f8fafc;
            font-size: 14px;
            outline: none;
            transition: 0.3s;
        }

        input::placeholder {
            color: #64748b;
        }

        input:focus {
            border-color: #22d3ee;
            box-shadow: 0 0 0 3px rgba(34,211,238,0.12);
        }

        .hint {
            color: #64748b;
            font-size: 11px;
            margin-top: -13px;
            margin-bottom: 20px;
        }

        button {
            width: 100%;
            padding: 15px;
            margin-top: 5px;
            background: linear-gradient(90deg, #0891b2, #06b6d4);
            color: #ffffff;
            border: none;
            border-radius: 9px;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            background: linear-gradient(90deg, #0e7490, #0891b2);
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(6,182,212,0.2);
        }

        .message {
            background: rgba(34,197,94,0.12);
            color: #86efac;
            border: 1px solid rgba(34,197,94,0.3);
            padding: 12px;
            border-radius: 8px;
            text-align: center;
            margin-bottom: 18px;
            font-size: 13px;
        }

        .error {
            background: rgba(239,68,68,0.12);
            color: #fca5a5;
            border: 1px solid rgba(239,68,68,0.3);
            padding: 12px;
            border-radius: 8px;
            text-align: center;
            margin-bottom: 18px;
            font-size: 13px;
        }

        .login {
            text-align: center;
            margin-top: 28px;
            color: #94a3b8;
            font-size: 14px;
        }

        .login a {
            color: #22d3ee;
            font-weight: bold;
            text-decoration: none;
            margin-left: 4px;
        }

        .login a:hover {
            text-decoration: underline;
        }

        .footer {
            text-align: center;
            color: #64748b;
            font-size: 11px;
            margin-top: 30px;
        }

        @media (max-width: 650px) {
            body {
                padding: 15px;
            }

            .container {
                flex-direction: column;
            }

            .left-panel,
            .right-panel {
                width: 100%;
            }

            .left-panel {
                padding: 30px 20px;
            }

            .logo {
                width: 75px;
                height: 75px;
                font-size: 40px;
                margin-bottom: 18px;
            }

            .left-panel h1 {
                font-size: 25px;
            }

            .tagline {
                margin-top: 20px;
            }

            .right-panel {
                padding: 35px 25px;
            }

            .right-panel h2 {
                font-size: 27px;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <div class="left-panel">

        <div class="logo">📦</div>

        <h1>Smart <span>Inventory</span></h1>

        <p>
            Start managing your products,
            tracking stock and organizing
            your inventory with a smarter solution.
        </p>

        <div class="tagline">
            CREATE YOUR ACCOUNT
        </div>

    </div>

    <div class="right-panel">

        <div class="small-heading">NEW ACCOUNT</div>

        <h2>Create Account</h2>

        <p class="subtitle">
            Register to access Smart Inventory Management.
        </p>

        <% if (request.getAttribute("message") != null) { %>
            <p class="message">
                <%= request.getAttribute("message") %>
            </p>
        <% } %>

        <% if (request.getAttribute("error") != null) { %>
            <p class="error">
                <%= request.getAttribute("error") %>
            </p>
        <% } %>

        <form action="${pageContext.request.contextPath}/register"
              method="post">

            <label>Username</label>

            <input type="text"
                   name="username"
                   placeholder="Enter your username"
                   maxlength="50"
                   required>

            <label>Password</label>

            <input type="password"
                   name="password"
                   placeholder="Enter your password"
                   minlength="8"
                   required>

            <p class="hint">Password must contain at least 8 characters.</p>

            <button type="submit">Create Account →</button>

        </form>

        <p class="login">
            Already have an account?
            <a href="${pageContext.request.contextPath}/login.jsp">
                Login
            </a>
        </p>

        <div class="footer">
            SMART INVENTORY MANAGEMENT SYSTEM
        </div>

    </div>

</div>

</body>
</html>
```
