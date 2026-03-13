package pronexo.com;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/processOrder")
public class CheckoutOrderServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String address = request.getParameter("address");
        String payment = request.getParameter("payment");
        String total = request.getParameter("total");

        // Save to DB or process payment here

        request.setAttribute("name", name);
        request.setAttribute("total", total);
        request.getRequestDispatcher("OrderSuccessCart.jsp").forward(request, response);
    }
}

