<%@ page session="true" %>
<%@ page import="java.util.List, java.util.ArrayList, pronexo.com.Product, pronexo.com.DBConnection, java.sql.*" %>

<%
    String admin = (String) session.getAttribute("username");
    String userType = (String) session.getAttribute("role");

    // Check login and admin role
    if (admin == null || !"admin".equalsIgnoreCase(userType)) { 
        response.sendRedirect("Login.jsp?error=Please+login+as+admin"); 
        return; 
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="style.css">
    <link rel="icon" type="image/x-icon" href="<%= request.getContextPath() %>/Images/shopping_cart1.png">
    <style>
.container {
    width: 80%;
    margin: 30px auto;
    background: white;
    padding: 20px;
    border-radius: 8px;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}
table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 15px;
}
th, td {
    border: 1px solid #ddd;
    padding: 10px;
    text-align: left;
}
th {
    background: #3498db;
    color: white;
}
.btn {
    text-decoration: none;
    padding: 6px 10px;
    border-radius: 4px;
    font-size: 14px;
    display: inline-block;
}
.btn-add { background: #27ae60; color: white; }
.btn-edit { background: #f39c12; color: white; }
.btn-delete { background: #e74c3c; color: white; }



/* ✅ Mobile (≤600px) */
@media (max-width: 600px) {
    .container {
        width: 95%;
        margin: 20px auto;
        padding: 12px;
    }
    table, thead, tbody, th, td, tr {
        display: block;
        width: 100%;
    }
    thead {
        display: none; /* Hide table header */
    }
    tr {
        margin-bottom: 15px;
        border: 1px solid #ddd;
        border-radius: 6px;
        padding: 10px;
        background: #fafafa;
    }
    td {
        text-align: right;
        padding-left: 50%;
        position: relative;
        font-size: 14px;
    }
    td::before {
        content: attr(data-label);
        position: absolute;
        left: 10px;
        width: 45%;
        text-align: left;
        font-weight: bold;
        color: #333;
    }
    .btn {
        width: 100%;
        margin-top: 5px;
        text-align: center;
    }
}

/* ✅ Extra Small Screens (≤400px) */
@media (max-width: 400px) {
    .container {
        padding: 10px;
        margin: 10px auto;
    }
    td {
        font-size: 13px;
        padding: 8px;
    }
    .btn {
        font-size: 12px;
        padding: 6px;
    }
}
</style>

</head>
<body>
    <jsp:include page="HeaderAdmin.jsp"/>

    <div class="container">
        <h2>Admin Dashboard ( <%= admin %> )</h2>
        <p><a href="AddProductadmin.jsp" class="btn btn-add">+ Add Product</a></p>

        <h3>Product List</h3>
        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Description</th>
                <th>Price ($)</th>
                <th>Image</th>
                <th>Actions</th>
            </tr>
            <%
                List<Product> products = new ArrayList<>();
                try (Connection conn = DBConnection.getConnection();
                     PreparedStatement ps = conn.prepareStatement("SELECT * FROM products");
                     ResultSet rs = ps.executeQuery()) {

                    while (rs.next()) {
                        products.add(new Product(
                            rs.getInt("id"),
                            rs.getString("name"),
                            rs.getString("description"),
                            rs.getDouble("price"),
                            rs.getString("image")
                        ));
                    }
                } catch (Exception e) { 
                    out.println("<tr><td colspan='6'>Load error: " + e.getMessage() + "</td></tr>");
                }

                for (Product p : products) {
            %>
                <tr>
                    <td><%= p.getId() %></td>
                    <td><%= p.getName() %></td>
                    <td><%= p.getDescription() %></td>
                    <td><%= p.getPrice() %></td>
                    <td><img src="Images/<%= p.getImage() %>" alt="Product" width="60"></td>
                    <td>
                        <a href="updateProduct.jsp?id=<%= p.getId() %>" class="btn btn-edit">Edit</a>
                        <a href="deleteProduct?id=<%= p.getId() %>" class="btn btn-delete" onclick="return confirm('Are you sure you want to delete this product?');">Delete</a>
                    </td>
                </tr>
            <%
                }
            %>
        </table>
    </div>
</body>
</html>
