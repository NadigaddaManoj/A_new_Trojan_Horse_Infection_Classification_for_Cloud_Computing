package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import javax.servlet.http.*;
import javax.servlet.*;

public final class uploadFile_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html;charset=UTF-8");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write('\n');
      out.write('\n');

    HttpSession sess = request.getSession(false);
    if (sess == null || sess.getAttribute("role") == null || !"USER".equalsIgnoreCase((String) sess.getAttribute("role"))) {
        response.sendRedirect("login.jsp?role=USER");
        return;
    }

    String email = (String) sess.getAttribute("email");
    String status = (String) sess.getAttribute("status");

      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html lang=\"en\">\n");
      out.write("<head>\n");
      out.write("    <meta charset=\"UTF-8\">\n");
      out.write("    <title>Upload File - Trojan Detection System</title>\n");
      out.write("    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n");
      out.write("    <style>\n");
      out.write("        body { font-family:'Segoe UI',sans-serif; background:#f4f6f9; margin:0; color:#333; }\n");
      out.write("\n");
      out.write("        /* Navbar */\n");
      out.write("        .navbar { display:flex; justify-content:space-between; align-items:center;\n");
      out.write("                  background:#1a73e8; padding:15px 30px; color:white;\n");
      out.write("                  box-shadow:0 2px 6px rgba(0,0,0,0.2); position:sticky; top:0; z-index:100; }\n");
      out.write("        .navbar h2 { font-size:22px; margin:0; font-weight:700; }\n");
      out.write("        .navbar ul { display:flex; list-style:none; margin:0; padding:0; }\n");
      out.write("        .navbar ul li { margin-left:25px; }\n");
      out.write("        .navbar ul li a { color:white; text-decoration:none; font-weight:500; transition:0.3s; }\n");
      out.write("        .navbar ul li a:hover { color:#ffdd57; }\n");
      out.write("\n");
      out.write("        /* Upload Card */\n");
      out.write("        .upload-container { max-width:700px; margin:60px auto; background:white; padding:40px;\n");
      out.write("                            border-radius:15px; box-shadow:0 6px 20px rgba(0,0,0,0.12); text-align:center; }\n");
      out.write("        .upload-container h2 { color:#1a73e8; margin-bottom:15px; }\n");
      out.write("        .upload-container p { font-size:15px; color:#666; margin-bottom:25px; }\n");
      out.write("\n");
      out.write("        /* Drag Area */\n");
      out.write("        .drag-area { border:2px dashed #1a73e8; border-radius:12px; padding:40px 20px;\n");
      out.write("                     background:#f9fbff; cursor:pointer; transition:0.3s; }\n");
      out.write("        .drag-area:hover { background:#eef5ff; }\n");
      out.write("        .drag-area input { display:none; }\n");
      out.write("        .drag-area label { font-size:16px; color:#1a73e8; font-weight:600; cursor:pointer; }\n");
      out.write("        .drag-area span { display:block; font-size:13px; color:#777; margin-top:8px; }\n");
      out.write("        .file-name { margin-top:12px; font-size:14px; color:#444; font-weight:500; }\n");
      out.write("\n");
      out.write("        /* Upload Button */\n");
      out.write("        .submit-btn { margin-top:25px; padding:12px 28px; background:#1a73e8; border:none; border-radius:8px;\n");
      out.write("                      color:white; font-size:16px; font-weight:600; cursor:pointer; transition:0.3s;\n");
      out.write("                      box-shadow:0 3px 8px rgba(0,0,0,0.2); }\n");
      out.write("        .submit-btn:hover { background:#155ab6; transform:translateY(-2px); }\n");
      out.write("\n");
      out.write("        /* Footer */\n");
      out.write("        .footer { background:#1a73e8; color:white; padding:25px; text-align:center; margin-top:60px; font-size:14px; }\n");
      out.write("        .footer p { margin:5px 0; }\n");
      out.write("    </style>\n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("\n");
      out.write("    <!-- Navbar -->\n");
      out.write("    <div class=\"navbar\">\n");
      out.write("        <h2>☁ Trojan Detection System</h2>\n");
      out.write("        <ul>\n");
      out.write("            <li><a href=\"userDashboard.jsp\">Home</a></li>\n");
      out.write("            <li><a href=\"profile.jsp\">Profile</a></li>\n");
      out.write("            <li><a href=\"about.jsp\">About</a></li>\n");
      out.write("            ");
 if ("ACTIVATED".equalsIgnoreCase(status)) { 
      out.write("\n");
      out.write("                <li><a href=\"uploadFile.jsp\">Upload File</a></li>\n");
      out.write("            ");
 } 
      out.write("\n");
      out.write("            <li><a href=\"logoutServlet\">Logout</a></li>\n");
      out.write("        </ul>\n");
      out.write("    </div>\n");
      out.write("\n");
      out.write("    <!-- Upload Form -->\n");
      out.write("    <div class=\"upload-container\">\n");
      out.write("        <h2>Upload Your File</h2>\n");
      out.write("        <p>Select a file to upload for Trojan detection. Supported: <b>.exe, .pdf, .txt</b> (max 10MB)</p>\n");
      out.write("\n");
      out.write("        <form action=\"UploadFileServlet\" method=\"post\" enctype=\"multipart/form-data\">\n");
      out.write("            <div class=\"drag-area\">\n");
      out.write("                <label for=\"file\">📂 Click to choose a file</label>\n");
      out.write("                <input type=\"file\" id=\"file\" name=\"file\" required>\n");
      out.write("                <span>or drag & drop your file here</span>\n");
      out.write("                <div id=\"file-name\" class=\"file-name\"></div>\n");
      out.write("            </div>\n");
      out.write("            <button type=\"submit\" class=\"submit-btn\">🚀 Upload File</button>\n");
      out.write("        </form>\n");
      out.write("    </div>\n");
      out.write("\n");
      out.write("    <!-- Footer -->\n");
      out.write("    <div class=\"footer\">\n");
      out.write("        <p>☁ Trojan Detection System © 2025</p>\n");
      out.write("        <p>Secure Cloud · Safe Files · Smart Detection</p>\n");
      out.write("    </div>\n");
      out.write("\n");
      out.write("    <script>\n");
      out.write("        // Show file name after selection\n");
      out.write("        const fileInput = document.getElementById('file');\n");
      out.write("        const fileNameDiv = document.getElementById('file-name');\n");
      out.write("        \n");
      out.write("        fileInput.addEventListener('change', function() {\n");
      out.write("            if (this.files.length > 0) {\n");
      out.write("                fileNameDiv.textContent = \"✅ Selected File: \" + this.files[0].name;\n");
      out.write("            } else {\n");
      out.write("                fileNameDiv.textContent = \"\";\n");
      out.write("            }\n");
      out.write("        });\n");
      out.write("    </script>\n");
      out.write("\n");
      out.write("</body>\n");
      out.write("</html>\n");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
