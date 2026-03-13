<%@ page import="java.util.*, pronexo.com.Product" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Your Cart</title>
    <link rel="stylesheet" href="style.css">
    <link rel="icon" type="image/x-icon" href="<%= request.getContextPath() %>/Images/shopping_cart1.png">
<style>     
body {
  font-family: Arial, sans-serif;
  background: #f9f9f9;
  margin: 0;
  padding: 0;
}

.cart-container {
  max-width: 750px;
  margin: 40px auto;
  padding: 25px;
  background: #fff;
  border-radius: 12px;
  box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
}

.cart-container h2 {
  text-align: center;
  color: #222;
  margin-bottom: 20px;
  font-size: 26px;
}

.empty-cart {
  text-align: center;
  color: #888;
  font-size: 16px;
  padding: 20px;
}

.cart-table {
  width: 100%;
  border-collapse: collapse;
  margin-bottom: 20px;
}

.cart-table th,
.cart-table td {
  padding: 12px 15px;
  text-align: left;
  border-bottom: 1px solid #e5e5e5;
}

.cart-table th {
  background-color: #f4f4f4;
  font-weight: bold;
  color: #444;
}

.cart-table tr:hover {
  background-color: #f9f9f9;
}

.cart-total {
  text-align: right;
  margin: 15px 0;
  font-size: 18px;
  font-weight: bold;
  color: #222;
}

button {
  background-color: #28a745;
  color: #fff;
  padding: 12px 20px;
  border: none;
  border-radius: 8px;
  font-size: 15px;
  cursor: pointer;
  transition: background 0.3s ease;
  margin-top: 10px;
}

button:hover {
  background-color: #218838;
}

.buy-btn {
  background-color: #007bff;
}

.buy-btn:hover {
  background-color: #0056b3;
}

.remove-btn {
  background-color: #dc3545;
}

.remove-btn:hover {
  background-color: #c82333;
}

/* Mobile Responsive */
@media (max-width: 400px) {
  .cart-container {
    padding: 20px;
    margin: 20px;
  }

  .cart-table th, 
  .cart-table td {
    padding: 10px;
    font-size: 14px;
  }

  .cart-table {
    font-size: 14px;
  }

  .cart-total {
    font-size: 16px;
    text-align: center;
  }

  button {
    width: 100%;
    padding: 10px;
    font-size: 14px;
  }
}

@media (max-width: 400px) {
  .cart-container {
    padding: 15px;
  }

  .cart-table th, 
  .cart-table td {
    font-size: 13px;
    padding: 8px;
  }

  .cart-container h2 {
    font-size: 22px;
  }

  .cart-total {
    font-size: 15px;
  }
}
</style>
</head>
<body>
    <jsp:include page="header.jsp" />

    <div class="cart-container">
        <h2>Your Cart</h2>
        <%
            List<Product> cart = (List<Product>) session.getAttribute("cart");
            if (cart == null || cart.isEmpty()) {
        %>
            <p class="empty-cart">Your cart is empty.</p>
        <%
            } else {
                double total = 0;
        %>
            <table class="cart-table">
                <thead>
                    <tr>
                        <th>Product</th>
                        <th>Price</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        for (Product p : cart) {
                            total += p.getPrice();
                    %>
                    <tr>
                        <td><%= p.getName() %></td>
                        <td><%= String.format("%.2f", p.getPrice()) %></td>
                        <td>
                            <form action="RemoveFromCart.jsp" method="post">
							    <input type="hidden" name="productId" value="<%= p.getId() %>">
							    <button type="submit" class="remove-btn">Remove</button>
							</form>
                        </td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>

            <div class="cart-total">
                <p><strong>Total:</strong> <%= String.format("%.2f", total) %></p>
            </div>
            
               <form action="cart" method="post">
                <input type="hidden" name="name" value="Product Name">
                <input type="hidden" name="price" value="500">
                <button type="submit">Add to Cart</button>
            </form>

            <!-- Checkout / Place Order -->
            <form action="checkoutDetail.jsp" method="post">
                <input type="hidden" name="total" value="<%= total %>">
                <button type="submit" class="buy-btn">Proceed to Checkout</button>
            </form>
        <%
            }
        %>
    </div>
</body>
</html>
