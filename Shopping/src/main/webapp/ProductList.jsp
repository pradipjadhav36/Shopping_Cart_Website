<%@ page session="true" %>
<%@ page import="java.util.List, pronexo.com.Product" %>
<!DOCTYPE html>
<html>
<head>
    <title>Products</title>
    <link rel="icon" type="image/x-icon" href="<%= request.getContextPath() %>/Images/shopping_cart1.png">
</head>
<body>
    <h2>Available Products</h2>

    <table border="1" cellpadding="10">
        <tr>
            <th>Name</th>
            <th>Price</th>
            <th>Action</th>
        </tr>
        <%
            List<Product> products = (List<Product>) request.getAttribute("products");
            if (products != null && !products.isEmpty()) {
                for (Product p : products) {
        %>
            <tr>
                <td><%= p.getName() %></td>
                <td>₹<%= p.getPrice() %></td>
                <td>
                    <form action="cart" method="post">
                        <input type="hidden" name="productId" value="<%= p.getId() %>">
                        <input type="hidden" name="action" value="add">
                        <input type="submit" value="Add to Cart">
                    </form>
                </td>
            </tr>
        <%
                }
            } else {
        %>
            <tr><td colspan="3">No products available</td></tr>
        <%
            }
        %>
    </table>

    <br>
    <a href="viewCart.jsp">View Cart</a>
</body>
</html>
