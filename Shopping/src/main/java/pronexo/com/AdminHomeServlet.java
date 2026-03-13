package pronexo.com;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/AdminHomeServlet")
public class AdminHomeServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);

        // If session doesn't exist or user is not admin -> redirect to login
        if (session == null || !"admin".equals(session.getAttribute("role"))) {
            response.sendRedirect("Login.jsp?error=Please+login+as+admin");
            return;
        }

        // Forward to admin home JSP
        request.getRequestDispatcher("adminHome.jsp").forward(request, response);
    }
}
