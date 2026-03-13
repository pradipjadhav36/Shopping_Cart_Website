package pronexo.com;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/LoginServlet")
public class LoginServlets extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String role = request.getParameter("role"); // "CUSTOMER" or "ADMIN"
        
        
      try (Connection conn = DBConnection.getConnection()) 
      {
    	  if ("ADMIN".equalsIgnoreCase(role)) 
    	  {
	          String sql = "SELECT * FROM admin WHERE username=? AND password=?";
	          PreparedStatement ps = conn.prepareStatement(sql);
	          ps.setString(1, username);
	          ps.setString(2, password);
	          
	          ResultSet rs = ps.executeQuery();
	          
           if (rs.next())
           {
        	  HttpSession session = request.getSession();
              session.setAttribute("username", username);
              session.setAttribute("role", "ADMIN");
              response.sendRedirect("adminHome.jsp");
              return;
          }
      } else {
    	  
          String sql = "SELECT * FROM user WHERE username=? AND password=?";
          PreparedStatement ps = conn.prepareStatement(sql);
          ps.setString(1, username);
          ps.setString(2, password);
          
          ResultSet rs = ps.executeQuery();
          
          if (rs.next()) {
              HttpSession session = request.getSession();
              session.setAttribute("username", username);
              session.setAttribute("role", "CUSTOMER");
              response.sendRedirect("Index.jsp");
              return;
          }
      }

      request.setAttribute("error", "Invalid credentials");
      request.getRequestDispatcher("Login.jsp").forward(request, response);
        } catch(Exception e) {
            e.printStackTrace();
            response.sendRedirect("Login.jsp?error=Something+went+wrong");
        }
    }
}
