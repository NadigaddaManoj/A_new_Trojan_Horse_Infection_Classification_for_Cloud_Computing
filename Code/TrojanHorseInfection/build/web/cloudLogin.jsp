<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cloud Admin Login</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #007BFF, #00C6FF);
            margin:0;
        }

        /* Navbar */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: #0056b3;
            padding: 15px 40px;
            color: white;
            box-shadow: 0 2px 6px rgba(0,0,0,0.3);
        }
        .navbar h2 { margin: 0; font-size: 22px; }
        .navbar ul { list-style: none; margin: 0; padding: 0; display: flex; }
        .navbar ul li { margin-left: 25px; }
        .navbar ul li a { color: white; text-decoration: none; font-weight: 500; transition: 0.3s; }
        .navbar ul li a:hover { color: #ffdd57; }

        /* Login Form */
        .login-container {
            background:white;
            padding:30px;
            border-radius:10px;
            box-shadow:0 3px 15px rgba(0,0,0,0.2);
            width:350px;
            text-align:center;
            margin:80px auto;
        }
        h2.login-title { color:#007BFF; margin-bottom:20px; }
        input[type=text], input[type=password] {
            width:90%; padding:10px; margin:10px 0; border:1px solid #ddd; border-radius:5px;
        }
        button {
            padding:10px 20px; background:#007BFF; color:white; border:none; border-radius:5px; cursor:pointer; font-weight:bold;
        }
        button:hover { background:#0056b3; }
        .error { color:red; margin-top:10px; }

        /* Footer */
        .footer { background:#0056b3; color:white; padding:20px; text-align:center; font-size:14px; margin-top:50px; }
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
    <h2 class="login-title">Cloud Admin Login</h2>
    <form action="CloudLoginServlet" method="post">
        <input type="text" name="username" placeholder="Username" required><br>
        <input type="password" name="password" placeholder="Password" required><br>
        <button type="submit">Login</button>
    </form>
    <%
        String error = request.getParameter("error");
        if(error != null){
    %>
        <div class="error">Invalid Username or Password</div>
    <% } %>
</div>

<!-- Footer -->
<div class="footer">
    <p>☁ Trojan Detection System © 2025</p>
    <p>Cloud Security · File Safety · Admin Control</p>
</div>

</body>
</html>
