//package com.app.action;
//
//import com.app.utility.DBConnectionn;
//import java.io.IOException;
//import java.sql.*;
//import javax.servlet.ServletException;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.*;
//
//@WebServlet("/ApproveRejectFileServlet")
//public class ApproveRejectFileServlet extends HttpServlet {
//
//    protected void doPost(HttpServletRequest request, HttpServletResponse response)
//            throws ServletException, IOException {
//
//        HttpSession session = request.getSession(false);
//        if (session == null || session.getAttribute("role") == null
//                || !"ADMIN".equalsIgnoreCase((String) session.getAttribute("role"))) {
//            response.sendRedirect("adminLogin.jsp");
//            return;
//        }
//
//        int fileId = Integer.parseInt(request.getParameter("file_id"));
//        String action = request.getParameter("action"); // APPROVE or REJECT
//
//        try (Connection con = DBConnectionn.getConnection();
//             PreparedStatement ps = con.prepareStatement(
//                     "UPDATE files SET file_status=? WHERE file_id=?")) {
//
//            if ("APPROVE".equalsIgnoreCase(action)) {
//                ps.setString(1, "APPROVED");
//            } else if ("REJECT".equalsIgnoreCase(action)) {
//                ps.setString(1, "REJECTED");
//            } else {
//                response.sendRedirect("adminDashboard.jsp");
//                return;
//            }
//
//            ps.setInt(2, fileId);
//            ps.executeUpdate();
//
//        } catch (Exception e) {
//            e.printStackTrace();
//        }
//
//        // After updating, redirect back to admin dashboard or file view page
//        response.sendRedirect("adminDashboard.jsp?msg=updated");
//    }
//}




package com.app.action;

import com.app.utility.DBConnectionn;
import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
@WebServlet("/ApproveRejectFileServlet")
public class ApproveRejectFileServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action"); // APPROVE or REJECT
        int fileId = Integer.parseInt(request.getParameter("file_id"));

        String newStatus = "BENIGN"; // default approve status
        if ("REJECT".equalsIgnoreCase(action)) {
            newStatus = "TROJAN"; // mark as TROJAN if rejected
        }

        try {
            Connection con = DBConnectionn.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "UPDATE files SET file_status=? WHERE file_id=?"
            );
            ps.setString(1, newStatus);
            ps.setInt(2, fileId);
            ps.executeUpdate();
            ps.close();
            con.close();

            response.sendRedirect("adminDashboard.jsp?msg=success");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("adminDashboard.jsp?msg=error");
        }
    }
}
