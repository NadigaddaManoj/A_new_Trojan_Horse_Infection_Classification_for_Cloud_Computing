package com.app.action;

import com.app.utility.DBConnectionn;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/loginservlet")
public class Login_Servlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        System.out.println("in login_servlet");

        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String role = req.getParameter("role");

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            con = DBConnectionn.getConnection();

            String sql;
            if ("ADMIN".equalsIgnoreCase(role)) {
                sql = "SELECT * FROM admin WHERE name=? AND password=?";

            } else {
                sql = "SELECT * FROM users WHERE email=? AND password=?";

            }
            ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);

            rs = ps.executeQuery();

            if (rs.next()) {
                HttpSession session = req.getSession();
                session.setAttribute("email", email);
                session.setAttribute("role", role);

                if ("ADMIN".equalsIgnoreCase(role)) {
                    resp.sendRedirect("adminDashboard.jsp");
                } else {
                    // store status (ACTIVATED / PENDING / REJECTED)
                    session.setAttribute("status", rs.getString("status"));
                    session.setAttribute("name", rs.getString("name")); // optional for dashboard welcome
                    resp.sendRedirect("userDashboard.jsp");
                }
            } else {
                // ❌ Invalid login
                resp.getWriter().println("<script type='text/javascript'>");
                resp.getWriter().println("alert('Invalid username or password for " + role + "');");
                resp.getWriter().println("window.location='login.jsp?role=" + role + "';");
                resp.getWriter().println("</script>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().println("Database Error: " + e.getMessage());
        } finally {
            try {
                if (rs != null) {
                    rs.close();
                }
            } catch (Exception e) {
            }
            try {
                if (ps != null) {
                    ps.close();
                }
            } catch (Exception e) {
            }
            try {
                if (con != null) {
                    con.close();
                }
            } catch (Exception e) {
            }
        }
    }
}
