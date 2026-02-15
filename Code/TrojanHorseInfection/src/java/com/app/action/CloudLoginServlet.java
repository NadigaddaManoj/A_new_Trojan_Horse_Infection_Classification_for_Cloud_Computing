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
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/CloudLoginServlet")
public class CloudLoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if("cloud".equals(username) && "cloud".equals(password)) {
            // Success: redirect to cloud.jsp
            HttpSession session = request.getSession();
            session.setAttribute("cloudAdmin", username);
            response.sendRedirect("cloud.jsp");
        } else {
            // Failure: redirect back to login with error
            response.sendRedirect("cloudLogin.jsp?error=1");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
