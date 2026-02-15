<%@page import="java.sql.*"%>
<%@page import="com.app.utility.DBConnectionn"%>
<%@page import="javax.servlet.http.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cloud Admin Panel</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; margin:0; background:#f4f6f9; }
        
        /* Navbar */
        .navbar {
            display:flex; justify-content:space-between; align-items:center;
            background:#007BFF; color:white; padding:15px 30px;
            box-shadow:0 2px 6px rgba(0,0,0,0.3); position:sticky; top:0; z-index:1000;
        }
        .navbar h2 { margin:0; font-size:22px; }
        .navbar ul { list-style:none; margin:0; padding:0; display:flex; }
        .navbar ul li { margin-left:20px; }
        .navbar ul li a { color:white; text-decoration:none; font-weight:500; transition:0.3s; }
        .navbar ul li a:hover { color:#ffdd57; }
        .navbar form button { background:crimson; border:none; padding:8px 16px; border-radius:5px; color:white; cursor:pointer; }
        .navbar form button:hover { background:darkred; }

        /* Page Header */
        h2.page-title { text-align:center; color:#007BFF; margin:20px 0; }

        /* Table */
        table { width:90%; margin:auto; border-collapse: collapse; background:white; box-shadow:0 2px 8px rgba(0,0,0,0.1); }
        th, td { padding:12px; text-align:center; border:1px solid #ddd; }
        th { background:#007BFF; color:white; }
        tr:nth-child(even){ background:#f9f9f9; }

        /* Buttons */
        a.view-btn, a.delete-btn {
            padding:6px 12px; border-radius:5px; text-decoration:none; font-weight:bold; color:white;
        }
        a.view-btn { background:green; }
        a.view-btn:hover { background:darkgreen; }
        a.delete-btn { background:red; }
        a.delete-btn:hover { background:darkred; }

        /* Footer */
        .footer { background:#007BFF; color:white; padding:20px; text-align:center; margin-top:30px; font-size:14px; }
    </style>
</head>
<body>

<!-- Navbar -->
<div class="navbar">
    <h2>☁ Cloud Admin Panel</h2>
    <ul>
        <li><a href="cloud.jsp">Dashboard</a></li>
        <li><a href="#">Upload File</a></li>
        <li><a href="#">Cloud Home</a></li>
    </ul>
    <form action="logoutServlet" method="post">
        <button type="submit">Logout</button>
    </form>
</div>

<h2 class="page-title">Cloud Files (BENIGN)</h2>

<table>
    <tr>
        <th>File ID</th>
        <th>File Name</th>
        <th>Uploaded By</th>
        <th>Status</th>
        <th>Actions</th>
    </tr>
<%
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    try {
        con = DBConnectionn.getConnection();
        String sql = "SELECT f.file_id, f.file_name, f.file_path, f.file_status, u.email " +
                     "FROM files f JOIN users u ON f.user_id=u.user_id " +
                     "WHERE f.file_status='BENIGN'";
        ps = con.prepareStatement(sql);
        rs = ps.executeQuery();
        while(rs.next()){
%>
    <tr>
        <td><%= rs.getInt("file_id") %></td>
        <td><%= rs.getString("file_name") %></td>
        <td><%= rs.getString("email") %></td>
        <td><%= rs.getString("file_status") %></td>
        <td>
            
            <a href="<%= rs.getString("file_path") %>" target="_blank" class="view-btn">View</a>
            
            <a href="deleteFileFromCloudServlet?id=<%= rs.getInt("file_id") %>" onclick="return confirm('Are you sure you want to delete this file?')" class="delete-btn">Delete</a>
        </td>
    </tr>
<% } } catch(Exception e){ out.println("<tr><td colspan='5'>Error: "+e.getMessage()+"</td></tr>"); }
   finally{ if(rs!=null) rs.close(); if(ps!=null) ps.close(); if(con!=null) con.close(); } %>
</table>

<!-- Footer -->
<div class="footer">
    © 2025 Cloud Admin Panel | Built with JSP + Servlets + MySQL
</div>

</body>
</html>
