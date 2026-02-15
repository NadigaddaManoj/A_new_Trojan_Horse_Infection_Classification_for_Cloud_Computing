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
import com.app.utility.DBConnectionn;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/registerservlet")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        System.out.println("in RegisterServlet.java");

        String name = req.getParameter("name");
        String password = req.getParameter("password");
        String email = req.getParameter("email");
        String mobile = req.getParameter("mobile");
        String dob = req.getParameter("dob");
        String gender = req.getParameter("gender");
        String pincode = req.getParameter("pincode");
        String location = req.getParameter("location");
        

        Connection con = null;
        PreparedStatement ps = null;

        try {
            con = DBConnectionn.getConnection();
//            String sql = "INSERT INTO users (name, password, email, mobile, dob, gender, pincode, location,activation) "
//                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
            String sql = "INSERT INTO users (name, password, email, mobile, dob, gender, pincode, location, status) "
           + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
            ps = con.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, password);
            ps.setString(3, email);
            ps.setString(4, mobile);
            ps.setString(5, dob);
            ps.setString(6, gender);
            ps.setString(7, pincode);
            ps.setString(8, location);
            ps.setString(9, "PENDING");

            int row = ps.executeUpdate();
//System.out.println(row);
            if (row > 0) {
                // ✅ Success → forward to login.jsp?role=USER
                req.setAttribute("message", "Registration successful! Please login.");
//                System.out.println("going to login.jsp");
                resp.getWriter().println("<script type='text/javascript'>");
                resp.getWriter().println("alert('Registered Successfully');");
                resp.getWriter().println("window.location='login.jsp?role=USER';");
                resp.getWriter().println("</script>");

//                RequestDispatcher rd = req.getRequestDispatcher("login.jsp?role=USER");
//                rd.forward(req, resp);

            } else {
                // ❌ Failure → stay on register.jsp
                req.setAttribute("message", "Registration failed. Try again.");
                RequestDispatcher rd = req.getRequestDispatcher("register.jsp");
                rd.forward(req, resp);
            }

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("message", "Database Error: " + e.getMessage());
            RequestDispatcher rd = req.getRequestDispatcher("register.jsp");
            rd.forward(req, resp);
        } finally {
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
