package pronexo.com;

import java.io.*;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;


@WebServlet("/UpdateProductServlet")
@MultipartConfig(maxFileSize = 16177215) // ~16MB
public class UpdateProductServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Form fields
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        double price = Double.parseDouble(request.getParameter("price"));

        Part filePart = request.getPart("image");
        InputStream inputStream = null;

        if (filePart != null && filePart.getSize() > 0) {
            inputStream = filePart.getInputStream();
        }

        Connection con = null;
        PreparedStatement ps = null;

        try {
            con = DBConnection.getConnection();

            if (inputStream != null) {
                ps = con.prepareStatement(
                        "UPDATE products SET name=?, description=?, price=?, image=? WHERE id=?");
                ps.setString(1, name);
                ps.setString(2, description);
                ps.setDouble(3, price);
                ps.setBinaryStream(4, inputStream, (int) filePart.getSize());
                ps.setInt(5, id);
            } else {
                ps = con.prepareStatement(
                        "UPDATE products SET name=?, description=?, price=? WHERE id=?");
                ps.setString(1, name);
                ps.setString(2, description);
                ps.setDouble(3, price);
                ps.setInt(4, id);
            }

            int row = ps.executeUpdate();

            if (row > 0) {
                response.sendRedirect("adminHome.jsp?msg=Product+Updated+Successfully");
            } else {
                response.sendRedirect("adminHome.jsp?msg=Update+Failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        } finally {
            try { if (ps != null) ps.close(); } catch (Exception ignored) {}
            try { if (con != null) con.close(); } catch (Exception ignored) {}
        }
    }
}
