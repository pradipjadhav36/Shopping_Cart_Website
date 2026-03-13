package pronexo.com;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

  @Override
  protected void doPost(HttpServletRequest request, HttpServletResponse response)
          throws ServletException, IOException {

      String productIdParam = request.getParameter("productId");
      if (productIdParam == null) {
          response.sendRedirect("Index.jsp");
          return;
      }

      int productId = Integer.parseInt(productIdParam);

      Product product = null;
      try (Connection conn = DBConnection.getConnection()) {
          String sql = "SELECT * FROM products WHERE id = ?";
          PreparedStatement ps = conn.prepareStatement(sql);
          ps.setInt(1, productId);
          ResultSet rs = ps.executeQuery();
          if (rs.next()) {
              product = new Product(
                      rs.getInt("id"),
                      rs.getString("name"),
                      rs.getString("description"),
                      rs.getDouble("price"),
                      rs.getString("image")
              );
          }
      } catch (Exception e) {
          throw new ServletException(e);
      }

      if (product != null) {
          HttpSession session = request.getSession();
          List<Product> cart = (List<Product>) session.getAttribute("cart");
          if (cart == null) {
              cart = new ArrayList<>();
          }

          // ✅ Check if product already exists in the cart
          boolean alreadyInCart = false;
          for (Product p : cart) {
              if (p.getId() == product.getId()) {
                  alreadyInCart = true;
                  break;
              }
          }

          // Only add if it's not already in the cart
          if (!alreadyInCart) {
              cart.add(product);
          }

          session.setAttribute("cart", cart);
      }

      response.sendRedirect("Cart.jsp");
  }
}
