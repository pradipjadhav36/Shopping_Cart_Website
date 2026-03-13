<%@ page session="true" %>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("Login.jsp");
        return;
    }
    session.removeAttribute("cart"); // Clear cart after successful order
%>

<!DOCTYPE html>
<html>
<head>
    <title>Order Success</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <jsp:include page="header.jsp" />

    <div class="success-container">
        <h2>Thank you, <%= username %>!</h2>
        <p>Your order has been placed successfully.</p>
        <a href="Index.jsp">Continue Shopping</a>
    </div>

    
</body>
</html>
