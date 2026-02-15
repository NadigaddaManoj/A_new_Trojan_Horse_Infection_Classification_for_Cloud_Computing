<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.app.utility.DBConnectionn" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>☁ Admin Dashboard</title>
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
        .logout-btn {
            background: crimson;
            border: none;
            padding: 8px 16px;
            border-radius: 5px;
            color: white;
            cursor: pointer;
            margin-left: 20px;
            font-weight: bold;
        }
        .logout-btn:hover { background: darkred; }

        /* Info Box */
        .info-box {
            background: white;
            padding: 25px;
            margin: 30px auto;
            border-radius: 12px;
            width: 85%;
            box-shadow: 0 3px 10px rgba(0,0,0,0.15);
        }
        .info-box h2 { color: #007BFF; margin-bottom: 15px; }
        .info-box p { line-height: 1.6; color: #444; }

        /* Button Container */
        .btn-container {
            text-align: center;
            margin: 20px 0;
        }
        .btn-container form {
            display: inline-block;
            margin: 0 10px;
        }
        .btn-container button {
            background: #007BFF;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
            transition: 0.3s;
        }
        .btn-container button:hover { background: #0056b3; }

        /* Table */
        table {
            width: 95%;
            margin: 20px auto;
            border-collapse: collapse;
            background: white;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        table, th, td { border: 1px solid #ddd; }
        th, td { padding: 12px; text-align: center; }
        th {
            background: #007BFF;
            color: white;
            font-size: 15px;
        }
        tr:nth-child(even) { background: #f9f9f9; }

        /* Action Buttons */
        a.activate-btn, a.reject-btn, a.delete-btn, a.approve-btn {
            padding: 6px 12px;
            border-radius: 5px;
            text-decoration: none;
            font-weight: bold;
            color: white;
            font-size: 13px;
        }
        a.activate-btn { background: green; }
        a.activate-btn:hover { background: darkgreen; }
        a.reject-btn { background: red; }
        a.reject-btn:hover { background: darkred; }
        a.delete-btn { background: orange; }
        a.delete-btn:hover { background: darkorange; }
        a.approve-btn { background: #28a745; }
        a.approve-btn:hover { background: #218838; }

        /* Footer */
        .footer {
            background: #0056b3;
            color: white;
            padding: 20px;
            text-align: center;
            margin-top: 50px;
            font-size: 14px;
        }
        .footer p { margin: 5px 0; }
    </style>
</head>
<body>

    <!-- Navbar -->
    <div class="navbar">
        <h2>☁ Trojan Detection - Admin</h2>
        <ul>
            <li><a href="adminDashboard.jsp">Home</a></li>
            <li><a href="#users">Users</a></li>
            <li><a href="#files">Files</a></li>
        </ul>
        <form action="logoutServlet" method="post">
            <button type="submit" class="logout-btn">Logout</button>
        </form>
    </div>

    <!-- Project Info -->
    <div class="info-box">
        <h2>About Trojan Detection System</h2>
        <p>
            Welcome to the <b>Admin Dashboard</b>.  
            Here you can manage <b>Users</b> (approve, reject, or delete) and monitor <b>Uploaded Files</b>.  
            Files uploaded by users are analyzed and classified as <b>TROJAN</b>, <b>BENIGN</b>, or <b>PENDING</b>.  
            Only authorized users and safe files are allowed in the system.
        </p>
    </div>

    <!-- User Management Section -->
    <div id="users" class="info-box">
        <h2>👥 Manage Users</h2>
        <div class="btn-container">
            <form method="get" action="adminDashboard.jsp">
                <input type="hidden" name="filter" value="activated">
                <button type="submit">Activated Users</button>
            </form>
            <form method="get" action="adminDashboard.jsp">
                <input type="hidden" name="filter" value="pending">
                <button type="submit">Pending Users</button>
            </form>
            <form method="get" action="adminDashboard.jsp">
                <input type="hidden" name="filter" value="rejected">
                <button type="submit">Rejected Users</button>
            </form>
        </div>

        <%
            String filter = request.getParameter("filter");
            Connection con = null;
            PreparedStatement ps = null;
            ResultSet rs = null;

            try {
                con = DBConnectionn.getConnection();
                String sql = "";

                if ("activated".equals(filter)) {
                    sql = "SELECT * FROM users WHERE status = 'ACTIVATED'";
                } else if ("pending".equals(filter)) {
                    sql = "SELECT * FROM users WHERE status = 'PENDING'";
                } else if ("rejected".equals(filter)) {
                    sql = "SELECT * FROM users WHERE status = 'REJECTED'";
                } else {
                    sql = "SELECT * FROM users"; 
                }

                ps = con.prepareStatement(sql);
                rs = ps.executeQuery();

                if (!rs.isBeforeFirst()) {
                    out.println("<p style='text-align:center; color:red;'>No users found.</p>");
                } else {
        %>
        <table>
            <tr>
                <th>User ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Mobile</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
            <%
                while (rs.next()) {
                    String status = rs.getString("status");
            %>
            <tr>
                <td><%= rs.getInt("user_id") %></td>
                <td><%= rs.getString("name") %></td>
                <td><%= rs.getString("email") %></td>
                <td><%= rs.getString("mobile") %></td>
                <td><%= status %></td>
                <td>
                    <% if ("PENDING".equalsIgnoreCase(status)) { %>
                        <a href="activateUserServlet?id=<%= rs.getInt("user_id") %>" class="activate-btn">Activate</a>
                        <a href="rejectUserServlet?id=<%= rs.getInt("user_id") %>" class="reject-btn">Reject</a>
                    <% } else if ("ACTIVATED".equalsIgnoreCase(status)) { %>
                        <a href="deleteUserServlet?id=<%= rs.getInt("user_id") %>" class="delete-btn">Delete</a>
                    <% } else { %>
                        ❌ Rejected
                    <% } %>
                </td>
            </tr>
            <% } %>
        </table>
        <%
                }
            } catch (Exception e) {
                out.println("<p style='color:red; text-align:center;'>Error: " + e.getMessage() + "</p>");
            } finally {
                if (rs != null) try { rs.close(); } catch(Exception e) {}
                if (ps != null) try { ps.close(); } catch(Exception e) {}
                if (con != null) try { con.close(); } catch(Exception e) {}
            }
        %>
    </div>

    <!-- Uploaded Files Section -->
    <div id="files" class="info-box">
        <h2>📂 Uploaded Files (Activated Users)</h2>
        <%
            Connection con2 = null;
            PreparedStatement ps2 = null;
            ResultSet rs2 = null;
            try {
                con2 = DBConnectionn.getConnection();
                String sqlFiles = "SELECT f.file_id, f.file_name, f.file_status, u.email AS uploaded_by " +
                                  "FROM files f JOIN users u ON f.user_id = u.user_id " +
                                  "WHERE u.status = 'ACTIVATED'";
                ps2 = con2.prepareStatement(sqlFiles);
                rs2 = ps2.executeQuery();

                if (!rs2.isBeforeFirst()) {
                    out.println("<p style='color:gray; text-align:center;'>No files uploaded yet.</p>");
                } else {
        %>
        <table>
            <tr>
                <th>File ID</th>
                <th>File Name</th>
                <th>Status</th>
                <th>Uploaded By</th>
                <th>Action</th>
            </tr>
            <%
                while (rs2.next()) {
                    int fileId = rs2.getInt("file_id");
                    String fileName = rs2.getString("file_name");
                    String fileStatus = rs2.getString("file_status");
            %>
            <tr>
                <td><%= fileId %></td>
                <td><%= fileName %></td>
                <td><%= fileStatus %></td>
                <td><%= rs2.getString("uploaded_by") %></td>
                <td>
                    <% if ("PENDING".equalsIgnoreCase(fileStatus)) { %>
                        <a href="viewFile.jsp?file_id=<%=fileId%>" class="approve-btn">View & Approve/Reject</a>
                    <% } else { %>
                        <%= fileStatus %>
                    <% } %>
                </td>
            </tr>
            <% } %>
        </table>

        <%
                }
            } catch (Exception e) {
                out.println("<p style='color:red; text-align:center;'>Error loading files: " + e.getMessage() + "</p>");
            } finally {
                if (rs2 != null) try { rs2.close(); } catch(Exception e) {}
                if (ps2 != null) try { ps2.close(); } catch(Exception e) {}
                if (con2 != null) try { con2.close(); } catch(Exception e) {}
            }
        %>
    </div>

    <!-- Footer -->
    <div class="footer">
        <p>☁ Trojan Detection System © 2025</p>
        <p>Admin Dashboard · Secure Cloud · Smart Monitoring</p>
    </div>

</body>
</html>
