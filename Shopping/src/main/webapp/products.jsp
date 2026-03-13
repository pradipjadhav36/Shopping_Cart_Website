<%@ page import="java.sql.*, javax.sql.*" %>
<%@ page import="pronexo.com.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>Products</title>
    <link rel="stylesheet" href="style.css">
    <link rel="icon" type="image/x-icon" href="<%= request.getContextPath() %>/Images/shopping_cart1.png">
</head>
<style>
body {
    font-family: Arial, sans-serif;
    margin: 0;
    padding: 0;
    background: #f8f9fa;
}

h2 {
    text-align: center;
    margin: 20px 0;
    color: #333;
}

/* Product Container */
.product-container {
    display: flex;
    flex-wrap: wrap;
    justify-content: center;
    gap: 20px;
    padding: 20px;
}

/* Product Card */
.product-card {
    border: 1px solid #ccc;
    border-radius: 10px;
    padding: 15px;
    width: 250px;
    text-align: center;
    box-shadow: 2px 2px 10px rgba(0,0,0,0.1);
    transition: transform 0.2s ease;
    background: #fff;
}

.product-card:hover {
    transform: scale(1.05);
}

/* Product Image */
.product-card img {
    width: 100%;
    height: 200px;
    object-fit: cover;
    border-radius: 12px;
    margin-bottom: 10px;
}

/* Buttons */
.btn {
    display: inline-block;
    padding: 10px 15px;
    background-color: #28a745;
    color: white;
    text-decoration: none;
    border-radius: 5px;
    margin-top: 10px;
    transition: background 0.2s ease-in-out;
}

.btn:hover {
    background-color: #218838;
}


/* Mobile Phones (≤ 480px) */
@media screen and (max-width: 400px) {
    .product-container {
        flex-direction: column;
        align-items: center;
    }
    .product-card {
        width: 90%;   /* full width */
    }
    h2 {
        font-size: 18px;
    }
    .btn {
        width: 100%; /* button takes full width */
    }
}


</style>
<body>
    <jsp:include page="header.jsp" />

    <h2>Available Products</h2>
    <div class="product-container">
        <%
            Connection con = null;
            Statement st = null;
            ResultSet rs = null;

            try {
                con = DBConnection.getConnection(); // Make sure DBConnection class is correct
                st = con.createStatement();
                rs = st.executeQuery("SELECT * FROM products");

                while(rs.next()) {
                    String name = rs.getString("name");
                    String description = rs.getString("description");
                    double price = rs.getDouble("price");
                    String image = rs.getString("image"); // Assuming you store image path

        %>
                    <div class="product-card">
                        <img src="<%=request.getContextPath()%>/Images/<%=rs.getString("image")%>"
					         alt="<%=rs.getString("name")%>" />
                                  
                        <h3><%= name %></h3>
                        <p><%= description %></p>
                        <p>Price: <%= price %></p>
                        <a href="Cart.jsp?id=<%= rs.getInt("id") %>" class="btn">Add to Cart</a>
                    </div>
        <%
                }
            } catch(Exception e) {
                out.println("Error: " + e.getMessage());
            } finally {
                if(rs != null) rs.close();
                if(st != null) st.close();
                if(con != null) con.close();
            }
        %>
    </div>

  
</body>
</html>
