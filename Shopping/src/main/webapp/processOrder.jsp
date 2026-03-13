<%@ page import="java.sql.*, pronexo.com.DBConnection, java.text.SimpleDateFormat, java.util.*" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Order Confirmation</title>
    <link rel="stylesheet" href="style.css">
    <link rel="icon" type="image/x-icon" href="<%= request.getContextPath() %>/Images/shopping_cart1.png">
</head>
<style>
body {
    font-family: Arial, sans-serif;
    background: #f2f2f2;
    margin: 0;
    padding: 0;
}
.confirm-container {
    max-width: 600px;
    margin: 50px auto;
    padding: 25px;
    background: #fff;
    border-radius: 12px;
    box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
    text-align: center;
}
.confirm-container h2 {
    color: #28a745;
    margin-bottom: 20px;
    font-size: 24px;
}
.confirm-container p {
    font-size: 16px;
    margin: 10px 0;
}
.back-btn {
    margin-top: 20px;
    display: inline-block;
    background: #007bff;
    color: #fff;
    padding: 10px 18px;
    text-decoration: none;
    border-radius: 8px;
    transition: background 0.3s ease;
}
.back-btn:hover {
    background: #0056b3;
}

/* ✅ Extra small mobile (≤400px) */
@media (max-width: 400px) {
    .confirm-container {
        margin: 15px;
        padding: 15px;
    }
    .confirm-container h2 {
        font-size: 18px;
    }
    .confirm-container p {
        font-size: 13px;
    }
    .back-btn {
        font-size: 14px;
        padding: 10px;
    }
}
</style>

<body>
    <jsp:include page="header.jsp" />

    <div class="confirm-container">
        <%
            String name = request.getParameter("name");
            String total = request.getParameter("total");

            // Calculate delivery date = today + 2 days
            Calendar cal = Calendar.getInstance();
            cal.add(Calendar.DATE, 2);
            java.sql.Timestamp deliveryDate = new java.sql.Timestamp(cal.getTimeInMillis());
            SimpleDateFormat sdf = new SimpleDateFormat("dd-MMM-yyyy hh:mm a");

            Connection con = null;
            PreparedStatement ps = null;

            try {
                con = DBConnection.getConnection();
                String sql = "INSERT INTO orders (username, total, delivery_status, delivery_date) VALUES (?, ?, ?, ?)";
                ps = con.prepareStatement(sql);
                ps.setString(1, name);
                ps.setBigDecimal(2, new java.math.BigDecimal(total));
                ps.setString(3, "Pending");
                ps.setTimestamp(4, deliveryDate);

                int rows = ps.executeUpdate();
                if (rows > 0) {
        %>
                    <h2>Order Placed Successfully!</h2>
                    <p>Thank you, <b><%= name %></b>.</p>
                    <p>Your order total: <b><%= total %></b></p>
                    <p>Order Date: <%= new java.util.Date() %></p>
                    <p>Estimated Delivery: <b><%= sdf.format(deliveryDate) %></b></p>
                    <a href="Index.jsp" class="back-btn">Continue Shopping</a>
        <%
                } else {
        %>
                    <h2 style="color:red;">Order Failed</h2>
                    <p>Please try again.</p>
        <%
                }
            } catch (Exception e) {
                out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
            } finally {
                try { if (ps != null) ps.close(); } catch (Exception e) {}
                try { if (con != null) con.close(); } catch (Exception e) {}
            }
        %>
    </div>
</body>
</html>
