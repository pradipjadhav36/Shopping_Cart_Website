package pronexo.com;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.sql.*;

@WebServlet("/addProduct")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
                 maxFileSize = 1024 * 1024 * 10,      // 10MB
                 maxRequestSize = 1024 * 1024 * 50)   // 50MB
public class AddProductAServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Read form fields
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        double price = Double.parseDouble(request.getParameter("price"));

        // Handle file upload
        Part filePart = request.getPart("image");
        String fileName = extractFileName(filePart);

        // Save uploaded file to "Images" folder inside the webapp
        String uploadPath = getServletContext().getRealPath("") + File.separator + "Images";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdir();

        filePart.write(uploadPath + File.separator + fileName);

        // Save product into DB
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "INSERT INTO products (name, description, price, image) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, description);
            ps.setDouble(3, price);
            ps.setString(4, fileName);

            int row = ps.executeUpdate();
            if (row > 0) {
                response.sendRedirect("adminHome.jsp?success=Product+Added+Successfully");
            } else {
                response.sendRedirect("addProduct.jsp?error=Failed+to+Add+Product");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("addProduct.jsp?error=Something+went+wrong");
        }
    }

    // Utility method to extract file name
    private String extractFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        for (String s : contentDisp.split(";")) {
            if (s.trim().startsWith("filename")) {
                return s.substring(s.indexOf("=") + 2, s.length() - 1);
            }
        }
        return "default.png";
    }
}
