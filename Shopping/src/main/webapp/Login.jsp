<%@ page session="true" %>

<!DOCTYPE html>
<html>
<head>
    <title>User Login</title>
    <link rel="stylesheet" href="style.css">
    <link rel="icon" type="image/x-icon" href="<%= request.getContextPath() %>/Images/shopping_cart1.png">
</head>
<style>

.login-container {
    background: #fff;
    padding: 30px 40px;
    border-radius: 12px;
    box-shadow: 0 6px 20px rgba(0,0,0,0.15);
    width: 350px;
    text-align: center;
    margin: 50px auto;  /* centered */
}

/* Title */
.login-container h2 {
    margin-bottom: 20px;
    color: #333;
    font-size: 24px;
}

/* Labels */
.login-container label {
    display: block;
    text-align: left;
    margin: 10px 0 5px;
    font-size: 14px;
    color: #444;
}

/* Inputs and Select */
.login-container input[type="text"],
.login-container input[type="password"],
.login-container select {
    width: 100%;
    padding: 12px;
    margin-bottom: 15px;
    border-radius: 8px;
    border: 1px solid #ccc;
    font-size: 14px;
    outline: none;
    transition: border-color 0.2s;
}

.login-container input[type="text"]:focus,
.login-container input[type="password"]:focus,
.login-container select:focus {
    border-color: #2575fc;
}

/* Submit button */
.login-container input[type="submit"] {
    width: 100%;
    padding: 12px;
    background: #2575fc;
    color: #fff;
    font-size: 16px;
    font-weight: bold;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    transition: background 0.2s ease-in-out;
}

.login-container input[type="submit"]:hover {
    background: #1e63d4;
}

/* Register link */
.login-container p {
    margin-top: 15px;
    font-size: 14px;
    color: #555;
}

.login-container a {
    color: #2575fc;
    text-decoration: none;
    font-weight: bold;
}

.login-container a:hover {
    text-decoration: underline;
}


/* ✅ Extra small phones */
@media (max-width: 400px) {
    .login-container {
        width: 95%;
        padding: 15px;
    }
    .login-container h2 {
        font-size: 18px;
    }
    .login-container input[type="submit"] {
        font-size: 14px;
        padding: 10px;
    }
}



</style>

<body>
    <jsp:include page="header.jsp" />

    <div class="login-container">
        <h2>User Login</h2>
        <form action="LoginServlet" method="post">
            <label>Username:</label>
            <input type="text" name="username" required />

            <label>Password:</label>
            <input type="password" name="password" required />

			  <label>User Type:</label>
		      <select name="role">
			      <option value="CUSTOMER">CUSTOMER</option>
			      <option value="ADMIN">ADMIN</option>
	    	</select>

            <input type="submit" value="Login" />
        </form>
          <p style="color:red;">
        <%= request.getAttribute("error") != null ? request.getAttribute("error") : "" %>
    </p>
        <p>New user? <a href="registration.jsp">Register here</a></p>
    </div>    
</body>
</html>
