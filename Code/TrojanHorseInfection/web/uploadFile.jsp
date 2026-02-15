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
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Upload File - Trojan Detection System</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        body { font-family:'Segoe UI',sans-serif; background:#f4f6f9; margin:0; color:#333; }

        /* Navbar */
        .navbar { display:flex; justify-content:space-between; align-items:center;
                  background:#1a73e8; padding:15px 30px; color:white;
                  box-shadow:0 2px 6px rgba(0,0,0,0.2); position:sticky; top:0; z-index:100; }
        .navbar h2 { font-size:22px; margin:0; font-weight:700; }
        .navbar ul { display:flex; list-style:none; margin:0; padding:0; }
        .navbar ul li { margin-left:25px; }
        .navbar ul li a { color:white; text-decoration:none; font-weight:500; transition:0.3s; }
        .navbar ul li a:hover { color:#ffdd57; }

        /* Upload Card */
        .upload-container { max-width:700px; margin:60px auto; background:white; padding:40px;
                            border-radius:15px; box-shadow:0 6px 20px rgba(0,0,0,0.12); text-align:center; }
        .upload-container h2 { color:#1a73e8; margin-bottom:15px; }
        .upload-container p { font-size:15px; color:#666; margin-bottom:25px; }

        /* Drag Area */
        .drag-area { border:2px dashed #1a73e8; border-radius:12px; padding:40px 20px;
                     background:#f9fbff; cursor:pointer; transition:0.3s; }
        .drag-area:hover { background:#eef5ff; }
        .drag-area input { display:none; }
        .drag-area label { font-size:16px; color:#1a73e8; font-weight:600; cursor:pointer; }
        .drag-area span { display:block; font-size:13px; color:#777; margin-top:8px; }
        .file-name { margin-top:12px; font-size:14px; color:#444; font-weight:500; }

        /* Upload Button */
        .submit-btn { margin-top:25px; padding:12px 28px; background:#1a73e8; border:none; border-radius:8px;
                      color:white; font-size:16px; font-weight:600; cursor:pointer; transition:0.3s;
                      box-shadow:0 3px 8px rgba(0,0,0,0.2); }
        .submit-btn:hover { background:#155ab6; transform:translateY(-2px); }

        /* Footer */
        .footer { background:#1a73e8; color:white; padding:25px; text-align:center; margin-top:60px; font-size:14px; }
        .footer p { margin:5px 0; }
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

    <!-- Upload Form -->
    <div class="upload-container">
        <h2>Upload Your File</h2>
        <p>Select a file to upload for Trojan detection. Supported: <b>.txt</b> (max 10MB)</p>

        <form action="UploadFileServlet" method="post" enctype="multipart/form-data">
            <div class="drag-area">
                <label for="file">📂 Click to choose a file</label>
                <input type="file" id="file" name="file" required accept=".txt">
                <span>or drag & drop your file here</span>
                <div id="file-name" class="file-name"></div>
            </div>
            <button type="submit" class="submit-btn">🚀 Upload File</button>
        </form>
    </div>

    <!-- Footer -->
    <div class="footer">
        <p>☁ Trojan Detection System © 2025</p>
        <p>Secure Cloud · Safe Files · Smart Detection</p>
    </div>

    <script>
        // Show file name after selection
        const fileInput = document.getElementById('file');
        const fileNameDiv = document.getElementById('file-name');
        
        fileInput.addEventListener('change', function() {
            if (this.files.length > 0) {
                fileNameDiv.textContent = "✅ Selected File: " + this.files[0].name;
            } else {
                fileNameDiv.textContent = "";
            }
        });
    </script>

</body>
</html>
