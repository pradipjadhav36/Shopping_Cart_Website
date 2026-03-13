package pronexo.com;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/productList")
public class ProductListServlet extends HttpServlet {

  private static final String DB_URL = "jdbc:mysql://localhost:3306/ shopping_card";
  private static final String DB_USER = "root";
  private static final String DB_PASS = "12345";

  @Override
  protected void doGet(HttpServletRequest request, HttpServletResponse response)
          throws ServletException, IOException {
      List<Product> products = new ArrayList<>();

      try {
          Class.forName("com.mysql.cj.jdbc.Driver");
          try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {
              String sql = "SELECT * FROM products";
              Statement stmt = conn.createStatement();
              ResultSet rs = stmt.executeQuery(sql);

              while (rs.next()) {
                  Product p = new Product();
                  p.setId(rs.getInt("id"));
                  p.setName(rs.getString("name"));
                  p.setPrice(rs.getDouble("price"));
                  products.add(p);
              }
          }
      } catch (Exception e) {
          e.printStackTrace();
      }

      request.setAttribute("productList", products);
      request.getRequestDispatcher("ProductList.jsp").forward(request, response);
  }
}
