package pronexo.com;

import java.io.IOException;
import java.util.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class AddToCartServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();

        // Get product info from form
        int productId = Integer.parseInt(request.getParameter("productId"));
        String productName = request.getParameter("productName");
        double price = Double.parseDouble(request.getParameter("price"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        // Cart stored as List of Maps in session
        List<Map<String, Object>> cart = (List<Map<String,Object>>) session.getAttribute("cart");
        if(cart == null) {
            cart = new ArrayList<>();
        }

        // Check if product already exists in cart
        boolean found = false;
        for(Map<String,Object> item : cart) {
            if((int)item.get("productId") == productId) {
                int oldQty = (int)item.get("quantity");
                item.put("quantity", oldQty + quantity);
                found = true;
                break;
            }
        }

        if(!found) {
            Map<String,Object> item = new HashMap<>();
            item.put("productId", productId);
            item.put("productName", productName);
            item.put("price", price);
            item.put("quantity", quantity);
            cart.add(item);
        }

        session.setAttribute("cart", cart);

        // Redirect to cart page
        response.sendRedirect("Cart.jsp");
    }
}
