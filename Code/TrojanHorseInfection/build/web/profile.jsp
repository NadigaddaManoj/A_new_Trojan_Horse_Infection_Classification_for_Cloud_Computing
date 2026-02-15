<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.app.utility.DBConnectionn" %>
<%
    HttpSession sess = request.getSession(false);
    if (sess == null || sess.getAttribute("role") == null || !"USER".equalsIgnoreCase((String) sess.getAttribute("role"))) {
        response.sendRedirect("login.jsp?role=USER");
        return;
    }

    String email = (String) sess.getAttribute("email");

    // Fetch user details from DB
    String name = "", mobile = "", dob = "", gender = "", address = "", pincode = "", location = "", status = "";
    try (Connection con = DBConnectionn.getConnection();
         PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE email=?")) {
        ps.setString(1, email);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            name = rs.getString("name");
            mobile = rs.getString("mobile");
            dob = rs.getString("dob");
            gender = rs.getString("gender");
            pincode = rs.getString("pincode");
            location = rs.getString("location");
            status = rs.getString("status");
        }
    } catch (Exception e) {
        e.printStackTrace();
    }

    String initials = name.isEmpty() ? "U" : name.substring(0,1).toUpperCase();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User Profile - Trojan Detection System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        body { margin:0; font-family:'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background:#f4f6f9; color:#333; }

        /* Navbar */
        .navbar {
            display:flex; justify-content:space-between; align-items:center;
            background:#1a73e8; padding:15px 30px; color:#fff;
            box-shadow:0 2px 6px rgba(0,0,0,0.2); position:sticky; top:0; z-index:100;
        }
        .navbar h2 { font-size:22px; font-weight:700; margin:0; }
        .navbar ul { display:flex; list-style:none; margin:0; padding:0; }
        .navbar ul li { margin-left:25px; }
        .navbar ul li a { color:white; text-decoration:none; font-weight:500; transition:0.3s; }
        .navbar ul li a:hover { color:#ffdd57; }

        /* Profile Card */
        .profile-container {
            max-width:850px; margin:50px auto; background:#fff; padding:40px 30px;
            border-radius:12px; box-shadow:0 4px 15px rgba(0,0,0,0.1);
        }
        .profile-header { text-align:center; margin-bottom:30px; }
        .avatar {
            width:90px; height:90px; border-radius:50%; background:#1a73e8; color:#fff;
            display:flex; align-items:center; justify-content:center;
            font-size:30px; font-weight:700; margin:0 auto 15px auto;
            box-shadow:0 2px 6px rgba(0,0,0,0.2);
        }
        .profile-header h2 { margin:0; color:#1a73e8; font-size:26px; }
        .profile-header p { margin:5px 0; color:#555; }

        /* User Info Grid */
        .info-grid {
            display:grid; grid-template-columns:1fr 1fr; gap:20px;
            margin-top:20px;
        }
        .info-card {
            background:#fafafa; padding:15px 20px; border-radius:10px;
            border:1px solid #eee; box-shadow:0 1px 4px rgba(0,0,0,0.05);
        }
        .info-card h4 { margin:0; font-size:14px; color:#666; font-weight:600; }
        .info-card p { margin:5px 0 0; font-size:16px; color:#222; }

        /* Status Badge */
        .status { text-align:center; margin-top:35px; }
        .status span {
            padding:10px 25px; border-radius:30px; font-weight:600; font-size:15px;
            display:inline-block; box-shadow:0 2px 5px rgba(0,0,0,0.15);
        }
        .status .active { background:#28a745; color:#fff; }
        .status .pending { background:#ffc107; color:#222; }
        .status .rejected { background:#dc3545; color:#fff; }

        /* Reapply Button */
        .reapply-btn {
            display:inline-block; margin-top:18px;
            background:#1a73e8; color:#fff; padding:10px 22px;
            border-radius:8px; text-decoration:none; font-weight:500;
            transition:0.3s; box-shadow:0 2px 6px rgba(0,0,0,0.2);
        }
        .reapply-btn:hover { background:#155ab6; transform:translateY(-2px); }

        /* Footer */
        .footer {
            background:#1a73e8; color:#fff; padding:25px; text-align:center;
            margin-top:60px; font-size:14px;
        }
        .footer p { margin:5px 0; }

        /* Responsive */
        @media(max-width:768px) {
            .info-grid { grid-template-columns:1fr; }
            .navbar { flex-direction:column; align-items:flex-start; }
            .navbar ul { flex-direction:column; width:100%; }
            .navbar ul li { margin:10px 0; }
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
                <li><a href="uploadFile.jsp">Upload File</a></li>
            <% } %>
            <li><a href="logoutServlet">Logout</a></li>
        </ul>
    </div>

    <!-- Profile -->
    <div class="profile-container">
        <div class="profile-header">
            <div class="avatar"><%= initials %></div>
            <h2><%= name %></h2>
            <p><%= email %></p>
        </div>

        <div class="info-grid">
            <div class="info-card"><h4>📱 Mobile</h4><p><%= mobile %></p></div>
            <div class="info-card"><h4>🎂 Date of Birth</h4><p><%= dob %></p></div>
            <div class="info-card"><h4>⚧ Gender</h4><p><%= gender %></p></div>
            <div class="info-card"><h4>📍 Location</h4><p><%= location %></p></div>
            <div class="info-card"><h4>📮 Pincode</h4><p><%= pincode %></p></div>
        </div>

        <div class="status">
            <% if ("ACTIVATED".equalsIgnoreCase(status)) { %>
                <span class="active">✅ Activated</span>
            <% } else if ("PENDING".equalsIgnoreCase(status)) { %>
                <span class="pending">⏳ Pending Approval</span>
            <% } else if ("REJECTED".equalsIgnoreCase(status)) { %>
                <span class="rejected">❌ Rejected</span><br/>
                <a href="reapplyServlet?email=<%= email %>" class="reapply-btn">🔄 Reapply</a>
            <% } %>
        </div>
    </div>

    <!-- Footer -->
    <div class="footer">
        <p>☁ Trojan Detection System © 2025</p>
        <p>Secure Cloud · Safe Files · Smart Detection</p>
    </div>

</body>
</html>
