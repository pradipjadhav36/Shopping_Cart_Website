package pronexo.com;



import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.sql.*;

@WebServlet("/deleteProduct")
public class DeleteProductServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String id = request.getParameter("id");

        try (Connection conn = DBConnection.getConnection()) {
            // First, get the image file name so we can delete it from server folder
            String getImageQuery = "SELECT image FROM products WHERE id=?";
            PreparedStatement ps1 = conn.prepareStatement(getImageQuery);
            ps1.setInt(1, Integer.parseInt(id));
            ResultSet rs = ps1.executeQuery();

            String fileName = null;
            if (rs.next()) {
                fileName = rs.getString("image");
            }
            rs.close();
            ps1.close();

            // Delete product from database
            String sql = "DELETE FROM products WHERE id=?";
            PreparedStatement ps2 = conn.prepareStatement(sql);
            ps2.setInt(1, Integer.parseInt(id));

            int row = ps2.executeUpdate();
            ps2.close();

            if (row > 0) {
                // Also remove image from /Images folder (optional)
                if (fileName != null) {
                    String uploadPath = getServletContext().getRealPath("") + File.separator + "Images";
                    File imageFile = new File(uploadPath + File.separator + fileName);
                    if (imageFile.exists()) {
                        imageFile.delete();
                    }
                }
                response.sendRedirect("adminHome.jsp?success=Product+Deleted");
            } else {
                response.sendRedirect("adminHome.jsp?error=Failed+to+Delete+Product");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("adminHome.jsp?error=Something+went+wrong");
        }
    }
}

