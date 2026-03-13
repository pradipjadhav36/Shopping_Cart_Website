<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true"%>
<%@ page import="java.util.*, pronexo.com.Product" %>
<%
    // Get productId from request
    int productId = Integer.parseInt(request.getParameter("productId"));

    // Get cart from session
    List<Product> cart = (List<Product>) session.getAttribute("cart");

    if(cart != null){
        Iterator<Product> iter = cart.iterator();
        while(iter.hasNext()){
            Product p = iter.next();
            if(p.getId() == productId){
                iter.remove();  // Remove item
                break;
            }
        }
        session.setAttribute("cart", cart); // Update session
    }

    // Redirect back to cart page
    response.sendRedirect("Cart.jsp");
%>
