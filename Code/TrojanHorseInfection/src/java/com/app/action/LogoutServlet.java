/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.app.action;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author admin
 */
@WebServlet("/logoutServlet")
public class LogoutServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        req.getSession().invalidate();  // destroy session
        PrintWriter out=resp.getWriter();
        resp.setContentType("text/html");
        out.println("<script type='text/javascript'>");
        out.println("alert('Logout successful!');");
        out.println("window.location='login.jsp';");
        out.println("</script>");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getSession().invalidate();  // destroy session
        PrintWriter out=resp.getWriter();
        resp.setContentType("text/html");
        out.println("<script type='text/javascript'>");
        out.println("alert('Logout successful!');");
        out.println("window.location='login.jsp';");
        out.println("</script>");
    }
    
    
}
