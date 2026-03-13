package pronexo.com;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/placeOrder")
public class PlaceOrderCartServlet extends HttpServlet {
  @Override
  protected void doPost(HttpServletRequest request, HttpServletResponse response)
          throws ServletException, IOException {

      HttpSession session = request.getSession(false);
      if (session == null || session.getAttribute("cart") == null) {
          response.sendRedirect("cart.jsp");
          return;
      }

      List<Product> cart = (List<Product>) session.getAttribute("cart");
      double total = Double.parseDouble(request.getParameter("total"));


      // Clear cart
      session.removeAttribute("cart");

      // Send data to JSP
      request.setAttribute("total", total);
      request.getRequestDispatcher("OrderSuccessCart.jsp").forward(request, response);
  }
}
