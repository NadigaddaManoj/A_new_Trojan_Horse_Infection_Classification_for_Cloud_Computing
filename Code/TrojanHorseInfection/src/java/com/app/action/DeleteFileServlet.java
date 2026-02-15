/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.app.action;

import com.app.utility.DBConnectionn;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/deleteFileServlet")
public class DeleteFileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("email") == null) {
            response.sendRedirect("login.jsp?role=USER");
            return;
        }

        String email = (String) session.getAttribute("email");
        String fileIdParam = request.getParameter("fileId");

        if (fileIdParam == null || fileIdParam.isEmpty()) {
            response.sendRedirect("myFiles.jsp?msg=Invalid+file");
            return;
        }

        int fileId = Integer.parseInt(fileIdParam);

        Connection con = null;
        PreparedStatement ps = null;

        try {
            con = DBConnectionn.getConnection();

            String sql = "DELETE f FROM files f JOIN users u ON f.user_id = u.user_id "
                    + "WHERE f.file_id = ? AND u.email = ?";

            ps = con.prepareStatement(sql);
            ps.setInt(1, fileId);
            ps.setString(2, email);

            int rows = ps.executeUpdate();

            response.setContentType("text/html");
            PrintWriter out = response.getWriter();

            if (rows > 0) {
                out.println("<script>");
                out.println("alert('File deleted successfully');");
                out.println("window.location='myFiles.jsp';");
                out.println("</script>");
            } else {
                out.println("<script>");
                out.println("alert('Failed to delete file');");
                out.println("window.location='myFiles.jsp';");
                out.println("</script>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("myFiles.jsp?msg=Error:" + e.getMessage());
        } finally {
            try {
                if (ps != null) {
                    ps.close();
                }
            } catch (Exception ignored) {
            }
            try {
                if (con != null) {
                    con.close();
                }
            } catch (Exception ignored) {
            }
        }
    }
}
