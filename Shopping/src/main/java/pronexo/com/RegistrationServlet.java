package pronexo.com;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RegistrationServlet")
public class RegistrationServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,HttpServletResponse response) throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        // Get values from registration.jsp form
        String email = request.getParameter("email");
        String username = request.getParameter("username");
        String mobile_no = request.getParameter("mobile_no");
        String pincode = request.getParameter("pincode");
        String address = request.getParameter("address");
        String password = request.getParameter("password");
        String user_id = request.getParameter("user_id");

        Connection con = null;
        PreparedStatement pst = null;

        try {
            // Load driver and get connection
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/shopping_card","root","12345");

            String sql = "INSERT INTO user (username, password, email, mobile_no, pincode, address) VALUES (?, ?, ?, ?, ?, ?)";

            pst = con.prepareStatement(sql);
            
            
            pst.setString(1, username);
            pst.setString(2, password);
            pst.setString(3, email);
            pst.setString(4, mobile_no);
            pst.setString(5, pincode);
            pst.setString(6, address);
            

            int row = pst.executeUpdate();

            if (row > 0) {
                // Registration success -> go to login page
                response.sendRedirect("Login.jsp?msg=registered");
            } else {
                // If failed -> show error page
                response.sendRedirect("error.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        } finally {
            try { if (pst != null) pst.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }
    }
}
