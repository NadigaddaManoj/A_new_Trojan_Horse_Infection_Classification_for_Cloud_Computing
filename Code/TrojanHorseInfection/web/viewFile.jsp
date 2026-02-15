<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,java.io.*,com.app.utility.DBConnectionn"%>
<%
    String fileIdStr = request.getParameter("file_id");
    if (fileIdStr == null) {
        response.sendRedirect("adminDashboard.jsp");
        return;
    }
    int fileId = Integer.parseInt(fileIdStr);

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    String fileName = "", filePath = "", status = "", uploadedBy = "";

    try {
        con = DBConnectionn.getConnection();
        ps = con.prepareStatement(
            "SELECT f.file_name, f.file_path, f.file_status, u.email AS uploaded_by " +
            "FROM files f JOIN users u ON f.user_id = u.user_id WHERE f.file_id=?"
        );
        ps.setInt(1, fileId);
        rs = ps.executeQuery();
        if (rs.next()) {
            fileName = rs.getString("file_name");
            filePath = rs.getString("file_path");
            status = rs.getString("file_status");
            uploadedBy = rs.getString("uploaded_by");
        } else {
            response.sendRedirect("adminDashboard.jsp");
        }
    } catch(Exception e){ e.printStackTrace(); }
    finally {
        if(rs!=null) try{rs.close();}catch(Exception e){}
        if(ps!=null) try{ps.close();}catch(Exception e){}
        if(con!=null) try{con.close();}catch(Exception e){}
    }

    // ---------- Automatic Trojan Detection ----------
    String[] trojanPatterns = { 
        "cmd.exe", "powershell", "wscript", "exec(", "Runtime.getRuntime", 
        "base64", "decode", "malware", "trojan", "http://", "https://" 
    };

    boolean isNotSafe = false;

    try {
        File file = new File(filePath);
        if (!file.exists()) {
            file = new File(application.getRealPath("/") + File.separator + filePath);
        }

        BufferedReader br = new BufferedReader(new FileReader(file));
        String line;
        while ((line = br.readLine()) != null) {
            line = line.replaceAll("\\s+", ""); // remove spaces/newlines
            for (String pattern : trojanPatterns) {
                String cleanPattern = pattern.replaceAll("\\s+", "");
                if (line.toLowerCase().contains(cleanPattern.toLowerCase())) {
                    isNotSafe = true;
                    break;
                }
            }
            if (isNotSafe) break;
        }
        br.close();
    } catch (Exception e) {
        e.printStackTrace();
    }

    // Decide TROJAN or BENIGN
    String autoStatus = isNotSafe ? "TROJAN" : "BENIGN";

    // Update DB with automatic result
//    Connection con2 = null;
//    PreparedStatement ps2 = null;
//    try {
//        con2 = DBConnectionn.getConnection();
//        ps2 = con2.prepareStatement("UPDATE files SET file_status=? WHERE file_id=?");
//        ps2.setString(1, autoStatus);
//        ps2.setInt(2, fileId);
//        ps2.executeUpdate();
//    } catch(Exception e){ e.printStackTrace(); }
//    finally {
//        if(ps2!=null) try{ps2.close();}catch(Exception e){}
//        if(con2!=null) try{con2.close();}catch(Exception e){}
//    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View File - <%=fileName%></title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; padding: 20px; background:#f4f6f9; }
        .file-container { max-width:800px; margin:auto; background:white; padding:30px; border-radius:12px; box-shadow:0 3px 10px rgba(0,0,0,0.2);}
        .file-container h2 { color:#007BFF; text-align:center; margin-bottom:20px;}
        iframe { width:100%; height:400px; border:1px solid #ddd; margin-bottom:20px;}
        .btn { padding:10px 20px; margin:0 10px; border:none; border-radius:6px; cursor:pointer; font-weight:bold; color:white; }
        .approve { background:green; }
        .approve:hover { background:darkgreen; }
        .reject { background:red; }
        .reject:hover { background:darkred; }
        .file-container a {
            display: inline-block;
            padding: 10px 20px;
            margin: 0 10px;
            border-radius: 6px;
            background: #007BFF;
            color: white;
            text-decoration: none;
            font-weight: bold;
            transition: 0.3s;
        }
        .file-container a:hover { background: #0056b3; }
    </style>
</head>
<body>
    <div class="file-container">
        <h2>File: <%=fileName%></h2>
        <p>Uploaded by: <b><%=uploadedBy%></b></p>
        <p>Automatic Scan Result: 
            <b style="color:<%= autoStatus.equals("BENIGN") ? "green" : "red" %>;">
                <%= autoStatus %>
            </b>
        </p>

        <!-- Show file preview -->
        <iframe src="<%=filePath%>"></iframe>

        <!-- Approve / Reject -->
        <form action="ApproveRejectFileServlet" method="post">
            <input type="hidden" name="file_id" value="<%=fileId%>">
            <button type="submit" name="action" value="APPROVE" class="btn approve"
                <%= isNotSafe ? "disabled title='Cannot approve TROJAN file'" : "" %>>
                Approve
            </button>
            <button type="submit" name="action" value="REJECT" class="btn reject">Reject</button>
            <a href="adminDashboard.jsp">Back</a>
        </form>
    </div>
</body>
</html>
