<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.app.utility.DBConnectionn" %>
<%@ page import="javax.servlet.http.*" %>
<%
    HttpSession sess = request.getSession(false);
    if(sess == null || sess.getAttribute("email") == null) {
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
    <title>My Files</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; background:#f4f6f9; margin:0; padding:0; }
        
        /* Navbar */
        .navbar {
            display:flex; justify-content:space-between; align-items:center;
            background:#0056b3; padding:15px 40px; color:white; position:sticky; top:0;
            box-shadow:0 2px 6px rgba(0,0,0,0.3); z-index:1000;
        }
        .navbar h2 { margin:0; font-size:22px; font-weight:bold; }
        .navbar ul { list-style:none; margin:0; padding:0; display:flex; }
        .navbar ul li { margin-left:25px; }
        .navbar ul li a { color:white; text-decoration:none; font-weight:500; transition:0.3s; }
        .navbar ul li a:hover { color:#ffdd57; }
        .navbar form button { background:crimson; border:none; padding:8px 16px; border-radius:5px; color:white; cursor:pointer; font-weight:bold; }
        .navbar form button:hover { background:darkred; }

        /* Page Header */
        h2.page-title { color:#007BFF; text-align:center; margin:20px 0; }

        /* Table */
        table { width:90%; margin:auto; border-collapse: collapse; background:white; box-shadow:0 2px 8px rgba(0,0,0,0.1); }
        th, td { padding:12px; text-align:center; border:1px solid #ddd; }
        th { background:#007BFF; color:white; }
        tr:nth-child(even){ background:#f9f9f9; }

        /* Buttons */
        a.view-btn { padding:6px 12px; background:green; color:white; border-radius:5px; text-decoration:none; font-weight:bold; }
        a.view-btn:hover { background:darkgreen; }

        /* Footer */
        .footer { background:#0056b3; color:white; padding:25px; text-align:center; margin-top:40px; font-size:14px; }
        .footer p { margin:5px 0; }
        a.delete-btn {
    padding:6px 12px;
    background:crimson;
    color:white;
    border-radius:5px;
    text-decoration:none;
    font-weight:bold;
    margin-left:10px;
}
a.delete-btn:hover {
    background:darkred;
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

<h2 class="page-title">My Uploaded Files</h2>

<!-- Status Explanation -->
<div style="width:90%; margin:auto; background:#fff; padding:15px 20px; border-radius:10px; box-shadow:0 2px 6px rgba(0,0,0,0.1); margin-bottom:20px;">
    <h3 style="color:#007BFF;">File Status Legend:</h3>
    <ul style="line-height:1.8; color:#444;">
        <li><b>PENDING</b>: File is uploaded but not yet reviewed by Admin.</li>
        <li><b>TROJAN</b>: File is detected as harmful/malicious.</li>
        <li><b>BENIGN</b>: File is safe and approved.</li>
    </ul>
</div>

<%
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        con = DBConnectionn.getConnection();
        String sql = "SELECT f.file_id, f.file_name, f.file_status, f.file_path " +
                     "FROM files f JOIN users u ON f.user_id = u.user_id " +
                     "WHERE u.email = ? ORDER BY f.uploaded_at DESC";
        ps = con.prepareStatement(sql);
        ps.setString(1, email);
        rs = ps.executeQuery();

        if(!rs.isBeforeFirst()) {
            out.println("<p style='text-align:center; color:red;'>You have not uploaded any files yet.</p>");
        } else {
%>
        <table>
            <tr>
                <th>File ID</th>
                <th>File Name</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
            <%
                while(rs.next()) {
                    int fileId = rs.getInt("file_id");
                    String fileName = rs.getString("file_name");
                    String fileStatus = rs.getString("file_status");
                    String filePath = rs.getString("file_path");
            %>
            <tr>
    <td><%= fileId %></td>
    <td><%= fileName %></td>
    <td><%= fileStatus %></td>
    <td>
        <a href="<%=filePath%>" target="_blank" class="view-btn">View</a>
        <a href="deleteFileServlet?fileId=<%=fileId%>" class="delete-btn" onclick="return confirm('Are you sure you want to delete this file?');">Delete</a>
    </td>
</tr>
            <% } %>
        </table>
<%
        }
    } catch(Exception e) {
        out.println("<p style='text-align:center; color:red;'>Error: " + e.getMessage() + "</p>");
    } finally {
        if(rs != null) try{ rs.close(); } catch(Exception e){}
        if(ps != null) try{ ps.close(); } catch(Exception e){}
        if(con != null) try{ con.close(); } catch(Exception e){}
    }
%>

<!-- Footer -->
<div class="footer">
    <p>☁ Trojan Detection System © 2025</p>
    <p>Secure Cloud · Safe Files · Smart Detection</p>
</div>

</body>
</html>
