package pronexo.com;

import java.io.*;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/DisplayImageServlet")
public class DisplayImageServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT image FROM products WHERE id=?")) {
            
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                byte[] imgBytes = rs.getBytes("image");
                if (imgBytes != null) {
                    response.setContentType("image/jpeg");
                    response.getOutputStream().write(imgBytes);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}

