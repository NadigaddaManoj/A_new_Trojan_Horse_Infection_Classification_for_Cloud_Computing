<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.*,javax.servlet.*" %>
<%
    HttpSession sess = request.getSession(false);
    if (sess == null || sess.getAttribute("role") == null || !"USER".equalsIgnoreCase((String) sess.getAttribute("role"))) {
        response.sendRedirect("login.jsp?role=USER");
        return;
    }

    String email = (String) sess.getAttribute("email");
    String status = (String) sess.getAttribute("status");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Dashboard</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f4f6f9;
            color: #333;
        }

        /* Navbar */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: #0056b3;
            padding: 15px 40px;
            color: white;
            position: sticky;
            top: 0;
            z-index: 1000;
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
            margin-left: 25px;
        }
        .navbar ul li a {
            color: white;
            text-decoration: none;
            font-weight: 500;
            transition: 0.3s;
        }
        .navbar ul li a:hover {
            color: #ffdd57;
        }

        /* Hero Section */
        .hero {
            background: linear-gradient(to right, #007BFF, #0056b3);
            color: white;
            padding: 70px 20px;
            text-align: center;
            box-shadow: 0 3px 8px rgba(0,0,0,0.2);
        }
        .hero h1 {
            font-size: 36px;
            margin-bottom: 15px;
        }
        .hero p {
            font-size: 17px;
            max-width: 800px;
            margin: auto;
            line-height: 1.6;
        }

        /* Content Section */
        .content {
            width: 85%;
            margin: 40px auto;
        }
        .section {
            margin-bottom: 50px;
        }
        .section h2 {
            color: #007BFF;
            margin-bottom: 15px;
        }
        .section p {
            line-height: 1.6;
            color: #444;
        }

        /* Roadmap */
        .roadmap {
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
        }
        .step {
            flex: 1;
            min-width: 220px;
            background: white;
            margin: 10px;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.15);
            text-align: center;
            transition: transform 0.3s;
        }
        .step h3 {
            color: #007BFF;
            margin-bottom: 10px;
        }
        .step:hover {
            transform: translateY(-5px);
        }

        /* Image gallery */
        .gallery {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
        }
        .gallery img {
            width: 32%;
            border-radius: 10px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.2);
            transition: transform 0.3s;
        }
        .gallery img:hover {
            transform: scale(1.05);
        }

        /* Footer */
        .footer {
            background: #0056b3;
            color: white;
            padding: 25px;
            text-align: center;
            margin-top: 60px;
            font-size: 14px;
        }
        .footer p {
            margin: 5px 0;
        }
    </style>
</head>
<body>

    <!-- Navbar -->
    <div class="navbar">
        <h2>☁ Trojan Detection System</h2>
        <ul>
            <li><a href="userDashboard.jsp">Home</a></li>
            <li><a href="profile.jsp">Profile</a></li>
            <% if ("ACTIVATED".equalsIgnoreCase(status)) { %>
                <li><a href="myFiles.jsp">MyFiles</a></li>
                <li><a href="uploadFile.jsp">Upload File</a></li>
            <% } %>
            <li><a href="logoutServlet">Logout</a></li>
        </ul>
    </div>

    <!-- Hero Section -->
    <div class="hero">
        <h1>Welcome, <%= email %> 👋</h1>
        <p>Manage your profile, upload files securely, and track Trojan detection results in the cloud.</p>
    </div>

    <!-- Main Content -->
    <div class="content">
        <!-- About Application -->
        <div class="section">
            <h2>About the Application</h2>
            <p>
                This system helps detect <b>Trojan Horse attacks</b> in cloud-based environments.
                Users can upload files, and the system classifies them as <b>TROJAN</b>, <b>BENIGN</b>, or <b>PENDING</b>.
                Admin ensures only safe users and files are allowed.
            </p>
        </div>

        <!-- Roadmap -->
        <div class="section">
            <h2>Roadmap: How Data is Managed in Cloud</h2>
            <div class="roadmap">
                <div class="step">
                    <h3>1️⃣ User Registration</h3>
                    <p>Users register and wait for admin approval.</p>
                </div>
                <div class="step">
                    <h3>2️⃣ Admin Activation</h3>
                    <p>Admin reviews and activates or rejects users.</p>
                </div>
                <div class="step">
                    <h3>3️⃣ File Upload</h3>
                    <p>Activated users upload files to cloud storage.</p>
                </div>
                <div class="step">
                    <h3>4️⃣ Trojan Detection</h3>
                    <p>Files are checked and classified as safe or harmful.</p>
                </div>
                <div class="step">
                    <h3>5️⃣ Secure Access</h3>
                    <p>Only approved files remain in the system for use.</p>
                </div>
            </div>
        </div>

        <!-- Image Gallery -->
        <div class="section">
            <h2>Application Snapshots</h2>
            <div class="gallery">
                <img src="images/img5.jpeg" alt="Cloud Security">
                <img src="images/img7.jpg" alt="File Upload">
                <img src="images/img6.webp" alt="Admin Control">
            </div>
        </div>
    </div>

    <!-- Footer -->
    <div class="footer">
        <p>☁ Trojan Detection System © 2025</p>
        <p>Secure Cloud · Safe Files · Smart Detection</p>
    </div>

</body>
</html>
