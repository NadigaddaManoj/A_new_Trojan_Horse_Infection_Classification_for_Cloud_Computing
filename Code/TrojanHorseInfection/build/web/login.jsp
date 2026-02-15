<%-- 
    Document   : login
    Created on : 19 Sep, 2025
    Author     : admin
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String role = request.getParameter("role"); 
    if (role == null) {
        role = "USER"; // default role
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= role %> Login | Trojan Detection System</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #007BFF, #00C6FF);
            color: #333;
        }

        /* Navbar */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: #0056b3;
            padding: 15px 30px;
            color: white;
            box-shadow: 0 2px 6px rgba(0,0,0,0.3);
        }
        .navbar h2 {
            margin: 0;
            font-size: 22px;
            font-weight: bold;
        }
        .navbar ul {
            list-style: none;
            margin: 0;
            padding: 0;
            display: flex;
        }
        .navbar ul li {
            margin-left: 20px;
        }
        .navbar ul li a {
            color: white;
            text-decoration: none;
            font-weight: bold;
            transition: 0.3s;
        }
        .navbar ul li a:hover {
            color: #ffdd57;
        }

        /* Login Form */
        .login-container {
            background: white;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.2);
            width: 360px;
            text-align: center;
            margin: 80px auto;
            animation: fadeIn 0.8s ease;
        }
        .login-container h2 {
            color: #007BFF;
            margin-bottom: 20px;
        }
        .login-container input {
            width: 90%;
            padding: 12px;
            margin: 12px 0;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 14px;
        }
        .login-container input:focus {
            outline: none;
            border-color: #007BFF;
            box-shadow: 0 0 5px rgba(0,123,255,0.5);
        }
        .login-container button {
            background: #007BFF;
            color: white;
            padding: 12px 25px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 15px;
            transition: background 0.3s;
        }
        .login-container button:hover {
            background: #0056b3;
        }

        /* Registration link */
        .register-link {
            margin-top: 15px;
            font-size: 14px;
        }
        .register-link a {
            color: #007BFF;
            text-decoration: none;
            font-weight: bold;
        }
        .register-link a:hover {
            text-decoration: underline;
        }

        /* Footer */
        .footer {
            background: #0056b3;
            color: white;
            padding: 15px;
            text-align: center;
            margin-top: 60px;
            font-size: 14px;
        }
        .footer p {
            margin: 5px 0;
        }

        /* Animations */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

    <!-- Navbar -->
    <div class="navbar">
        <h2>☁ Trojan Detection System</h2>
        <ul>
            <li><a href="index.jsp">Home</a></li>
            <li><a href="login.jsp?role=USER">User</a></li>
            <li><a href="login.jsp?role=ADMIN">Admin</a></li>
            <li><a href="cloudLogin.jsp">Cloud</a></li>
        </ul>
    </div>

    <!-- Login Form -->
    <div class="login-container">
        <h2><%= role %> Login</h2>
        <form action="loginservlet?role=<%= role %>" method="post">
            <input type="hidden" name="role" value="<%= role %>">
            <input type="text" name="email" placeholder="Enter Email" required><br>
            <input type="password" name="password" placeholder="Enter Password" required><br>
            <button type="submit">Login</button>
        </form>

        <% if (!"ADMIN".equalsIgnoreCase(role)) { %>
            <div class="register-link">
                <p>Not registered? <a href="register.jsp">Create an account</a></p>
            </div>
        <% } %>
    </div>

    <!-- Footer -->
    <div class="footer">
        <p>☁ Trojan Detection System © 2025</p>
        <p>Secure Cloud · Safe Files · Smart Detection</p>
    </div>

</body>
</html>
