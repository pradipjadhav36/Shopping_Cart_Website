<%@ page session="true" %>
<%
    String admin = (String) session.getAttribute("username");
    String userType = (String) session.getAttribute("role");

    // Only allow logged-in admin
    if (admin == null || !"admin".equalsIgnoreCase(userType)) { 
        response.sendRedirect("Login.jsp?error=Please+login+as+admin"); 
        return; 
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Product</title>
    <link rel="icon" type="image/x-icon" href="<%= request.getContextPath() %>/Images/shopping_cart1.png">
    <style>
        /* General Page Style */
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f8;
            margin: 0;
            padding: 0;
        }

        /* Container */
        .container {
            max-width: 500px;
            margin: 50px auto;
            background: #fff;
            padding: 25px 30px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }

        /* Title */
        .container h2 {
            text-align: center;
            color: #333;
            margin-bottom: 20px;
        }

        /* Form Labels */
        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
            color: #555;
        }

        /* Input Fields */
        input[type="text"],
        input[type="number"],
        input[type="file"] {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 6px;
            outline: none;
            transition: border-color 0.3s;
        }

        /* Focus Effect */
        input:focus {
            border-color: #007bff;
        }

        /* Submit Button */
        input[type="submit"] {
            width: 100%;
            padding: 12px;
            background: #007bff;
            color: #fff;
            border: none;
            border-radius: 6px;
            margin-top: 20px;
            font-size: 16px;
            cursor: pointer;
            transition: background 0.3s ease-in-out;
        }

        /* Hover Effect for Button */
        input[type="submit"]:hover {
            background: #0056b3;
        }

        /* Responsive Design */
        @media (max-width: 400px) {
            .container {
                margin: 20px;
                padding: 20px;
            }
        }
    </style>
</head>
<body>
    <jsp:include page="HeaderAdmin.jsp"/>

    <div class="container">
        <h2>Add Product</h2>

        <!-- enctype needed for file upload -->
        <form action="addProduct" method="post" enctype="multipart/form-data">
            <label>Name</label>
            <input type="text" name="name" required />

            <label>Description</label>
            <input type="text" name="description" />

            <label>Price</label>
            <input type="number" step="0.01" name="price" required />

            <label for="image">Choose Product Image:</label>
            <!-- corrected: name should match servlet & accept="image/*" -->
            <input type="file" id="image" name="image" accept="image/*" required />

            <input type="submit" value="Add Product">
        </form>
    </div>
</body>
</html>
