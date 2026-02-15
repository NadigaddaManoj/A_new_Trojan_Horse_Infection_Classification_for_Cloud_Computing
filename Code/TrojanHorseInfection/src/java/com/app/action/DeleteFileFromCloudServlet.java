/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.app.action;

/**
 *
 * @author admin
 */

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.app.utility.DBConnectionn;

@WebServlet("/deleteFileFromCloudServlet")
public class DeleteFileFromCloudServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idStr = request.getParameter("id");

        if (idStr != null) {
            int fileId = Integer.parseInt(idStr);

            try {
                Connection con = DBConnectionn.getConnection();
                String sql = "DELETE FROM files WHERE file_id=?";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setInt(1, fileId);
                int rows = ps.executeUpdate();

                if (rows > 0) {
                    // File deleted successfully
                    response.sendRedirect("cloud.jsp");
                } else {
                    // File not found or not deleted
                    response.sendRedirect("cloud.jsp?error=notdeleted");
                }
                ps.close();
                con.close();
            } catch (Exception e) {
                e.printStackTrace();
                response.sendRedirect("cloud.jsp?error=exception");
            }
        } else {
            response.sendRedirect("cloud.jsp?error=invalidid");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
