<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Trojan Detection System</title>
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
            text-align: center;
            padding: 100px 20px;
            background: linear-gradient(135deg, #007BFF, #00C6FF);
            color: white;
        }
        .hero h1 {
            font-size: 42px;
            margin-bottom: 20px;
        }
        .hero p {
            font-size: 18px;
            max-width: 800px;
            margin: auto;
            line-height: 1.6;
        }

        /* Gallery / Features */
        .gallery {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            margin: 50px 20px;
        }
        .card {
            background: white;
            border-radius: 12px;
            box-shadow: 0px 3px 10px rgba(0,0,0,0.15);
            margin: 20px;
            width: 300px;
            overflow: hidden;
            text-align: center;
            transition: transform 0.3s, box-shadow 0.3s;
        }
        .card img {
            width: 100%;
            height: 180px;
            object-fit: cover;
        }
        .card h3 {
            margin: 15px 0 10px;
            color: #007BFF;
        }
        .card p {
            padding: 0 20px 25px;
            font-size: 15px;
            color: #555;
        }
        .card:hover {
            transform: translateY(-6px);
            box-shadow: 0px 6px 15px rgba(0,0,0,0.2);
        }

        /* About Section */
        .about {
            padding: 60px 20px;
            background: #fff;
            text-align: center;
            border-top: 4px solid #007BFF;
        }
        .about h2 {
            font-size: 28px;
            margin-bottom: 20px;
            color: #007BFF;
        }
        .about p {
            font-size: 16px;
            color: #444;
            max-width: 950px;
            margin: auto;
            line-height: 1.8;
        }

        /* Footer */
        .footer {
            background: #0056b3;
            color: white;
            padding: 20px;
            text-align: center;
            font-size: 14px;
            margin-top: 50px;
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
            <li><a href="index.jsp">Home</a></li>
            <li><a href="login.jsp?role=USER">User</a></li>
            <li><a href="login.jsp?role=ADMIN">Admin</a></li>
            <li><a href="cloudLogin.jsp">Cloud</a></li>
        </ul>
    </div>
    
    <!-- Hero Section -->
    <div class="hero">
        <h1>Secure Your Cloud with Trojan Detection</h1>
        <p>
            A smart system to detect and classify <b>Trojan horse attacks</b> in cloud environments. 
            Users can upload files, admins can analyze them, and the system ensures your cloud remains safe.
        </p>
    </div>
    
    <!-- Gallery Section -->
    <div class="gallery">
        <div class="card">
            <img src="images/image1.avif" alt="Cloud Security">
            <h3>Cloud Security</h3>
            <p>Protecting cloud data and services from Trojan horse infections and cyber attacks.</p>
        </div>

        <div class="card">
            <img src="images/image3.webp" alt="Trojan Horse">
            <h3>Trojan Horse</h3>
            <p>Malware disguised as safe software, stealing data or hijacking systems once inside.</p>
        </div>

        <div class="card">
            <img src="images/image2.webp" alt="Admin Dashboard">
            <h3>Admin Dashboard</h3>
            <p>Admins verify and classify files as <b>Safe</b> or <b>Malicious</b> with complete control.</p>
        </div>
    </div>

    <!-- About Section -->
    <div class="about">
        <h2>About the Project</h2>
        <p>
            Cloud computing gives us <b>scalability, flexibility, and cost efficiency</b>, but it also 
            introduces threats like <b>Trojan Horses</b>. These are malicious files pretending to be safe, 
            which once allowed, can <b>steal data</b>, <b>damage resources</b>, or even <b>take over cloud systems</b>.
            <br><br>
            Our Trojan Detection System offers a simulated cloud environment where:
            <br>✔ Users register and upload files (only after admin approval). 
            <br>✔ Admins analyze file behaviors and classify them. 
            <br>✔ The system decides if files are <b>TROJAN</b> or <b>BENIGN</b>, ensuring safety.
        </p>
    </div>
    
<!--     Features Section 
<div class="about" style="background:#f0f4f8; border-top:4px solid #007BFF;">
    <h2>Key Features</h2>
    <p>
        ✔ <b>Real-Time File Analysis:</b> Every uploaded file is analyzed dynamically for malicious behavior.<br>
        ✔ <b>Role-Based Access:</b> Admins, Users, and Cloud users have controlled access.<br>
        ✔ <b>Cloud Safety:</b> Ensures safe cloud usage by classifying files as <b>BENIGN</b> or <b>TROJAN</b>.<br>
        ✔ <b>Detailed Reports:</b> Admins can view detailed logs and history of file checks.
    </p>
</div>-->

<!-- Contact Section -->
<div class="about" style="background:#fff; border-top:4px solid #007BFF;">
    <h2>Contact Us</h2>
    <p>
        For support or queries regarding the Trojan Detection System, reach out to us:<br>
        📧 Email: support@trojandetection.com<br>
        📞 Phone: +91 98765 43210<br>
        🏢 Address: 123 Cloud Street, Cyber City, India
    </p>
</div>


    <!-- Footer -->
    <div class="footer">
        <p>☁ Trojan Detection System © 2025</p>
        <p>Cloud Security · File Safety · Admin Control</p>
    </div>

</body>
</html>
