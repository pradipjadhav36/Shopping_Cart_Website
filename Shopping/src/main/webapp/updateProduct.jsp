<%@ page import="java.sql.*" %>
<%@ page import="pronexo.com.DBConnection" %>
<%@ page session="true" %>

<%
    // Check session
    String admin = (String) session.getAttribute("username");
    if (admin == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    int id = Integer.parseInt(request.getParameter("id"));
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
%>
<!DOCTYPE html>
<html>
<head>
    <title>Update Product</title>
    <link rel="icon" type="image/x-icon" href="<%= request.getContextPath() %>/Images/shopping_cart1.png">
  <style>
    body {
    font-family: Arial, sans-serif;
    background: #f4f6f8;
	}
	.container {
	    max-width: 500px;
	    margin: 50px auto;
	    background: #fff;
	    padding: 25px;
	    border-radius: 8px;
	    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
	}
	label {
	    display: block;
	    margin-top: 12px;
	    font-weight: bold;
	}
	input[type="text"], 
	input[type="number"], 
	input[type="file"] {
	    width: 100%;
	    padding: 10px;
	    margin-top: 5px;
	    border: 1px solid #ccc;
	    border-radius: 5px;
	}
	input[type="submit"] {
	    margin-top: 20px;
	    width: 100%;
	    padding: 12px;
	    background: #007bff;
	    border: none;
	    border-radius: 5px;
	    color: white;
	    font-size: 16px;
	    cursor: pointer;
	}
	input[type="submit"]:hover {
	    background: #0056b3;
	}
	
	/* ✅ Mobile (≤480px) */
	@media (max-width: 480px) {
	    .container {
	        max-width: 95%;
	        margin: 20px auto;
	        padding: 15px;
	        border-radius: 6px;
	    }
	    label {
	        font-size: 14px;
	        margin-top: 10px;
	    }
	    input[type="text"], 
	    input[type="number"], 
	    input[type="file"] {
	        font-size: 14px;
	        padding: 8px;
	    }
	    input[type="submit"] {
	        font-size: 14px;
	        padding: 10px;
	    }
	}
  </style>
</head>
<body>
 <jsp:include page="HeaderAdmin.jsp"/>
	<div class="container">
   		 <h2>Update Product</h2>
<%
    try {
        con = DBConnection.getConnection();
        ps = con.prepareStatement("SELECT * FROM products WHERE id=?");
        ps.setInt(1, id);
        rs = ps.executeQuery();

        if (rs.next()) {
%>
    <form action="UpdateProductServlet" method="post" enctype="multipart/form-data">
        <input type="hidden" name="id" value="<%= rs.getInt("id") %>" />

        <label>Name:</label>
        <input type="text" name="name" value="<%= rs.getString("name") %>" required />

        <label>Description:</label>
        <input type="text" name="description" value="<%= rs.getString("description") %>" />

        <label>Price:</label>
        <input type="number" step="0.01" name="price" value="<%= rs.getDouble("price") %>" required />

        <label>Change Image:</label>
        <input type="file" name="image" />

        <input type="submit" value="Update Product" />
    </form>
<%
        } else {
%>
        <p style="color:red;">Product not found!</p>
<%
        }
    } catch (Exception e) {
        out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
    } finally {
        if (rs != null) try { rs.close(); } catch (Exception ignored) {}
        if (ps != null) try { ps.close(); } catch (Exception ignored) {}
        if (con != null) try { con.close(); } catch (Exception ignored) {}
    }
%>
</div>
</body>
</html>
