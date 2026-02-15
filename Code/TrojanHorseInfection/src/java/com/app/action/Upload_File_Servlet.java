package com.app.action;

import com.app.utility.DBConnectionn;
import java.io.*;
import java.sql.*;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import javax.servlet.*;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/UploadFileServlet")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 1,
        maxFileSize = 1024 * 1024 * 10,
        maxRequestSize = 1024 * 1024 * 15)
public class Upload_File_Servlet extends HttpServlet {

    private static final String UPLOAD_DIR = "uploaded_files";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("UploadFileServlet");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("role") == null
                || !"USER".equalsIgnoreCase((String) session.getAttribute("role"))) {
            response.sendRedirect("login.jsp?role=USER");
            return;
        }

        String email = (String) session.getAttribute("email");

        // Get the file part
        Part filePart = request.getPart("file");
        String fileName = filePart.getSubmittedFileName();
        
        System.out.println(filePart);    //org.apache.catalina.core.ApplicationPart@10784c0d

        System.out.println("start");
        System.out.println(getServletContext());    //org.apache.catalina.core.ApplicationContextFacade@574d854f
        System.out.println(getServletContext().getRealPath(""));    //I:\learning material\netbeans\TrojanHorseInfection\build\web\
        System.out.println(File.separator);   //\
        System.out.println(File.separator+UPLOAD_DIR);    /*  uploaded_files*/
        System.out.println("end");

        // Create upload directory if not exists
        String uploadPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIR;
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdir();
        }
        System.out.println(uploadPath);        //I:\learning material\netbeans\TrojanHorseInfection\build\web\\uploaded_files
        
        // Save the file on server
        String filePath = uploadPath + File.separator + fileName;
        filePart.write(filePath);
        
        System.out.println(filePath);      //I:\learning material\netbeans\TrojanHorseInfection\build\web\\uploaded_files\piclumen-1758682189302.png

        // Insert file info into database
        try {
            Connection con = DBConnectionn.getConnection();

            // Get user_id from users table
            PreparedStatement psUser = con.prepareStatement("SELECT user_id FROM users WHERE email=?");
            psUser.setString(1, email);
            ResultSet rs = psUser.executeQuery();
            int userId = 0;
            if (rs.next()) {
                userId = rs.getInt("user_id");
            }

            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO files(file_name, file_path, file_status, user_id, uploaded_at) VALUES(?, ?, ?, ?, ?)"
            );
            ps.setString(1, fileName);
            ps.setString(2, UPLOAD_DIR + "/" + fileName);
            ps.setString(3, "PENDING"); // initial status
            ps.setInt(4, userId);
            ps.setString(5, LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss")));

            ps.executeUpdate();
            ps.close();
            con.close();

            PrintWriter out = response.getWriter();
            out.println("<script>");
            out.println("alert('File uploaded successfully');");
            out.println("window.location='userDashboard.jsp?msg=success';");
            out.println("</script>");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("uploadFile.jsp?msg=error");
        }
    }
}
