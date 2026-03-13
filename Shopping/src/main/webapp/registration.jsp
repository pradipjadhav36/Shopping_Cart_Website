<%@ page session="true" %>

<!DOCTYPE html>
<html>
<head>
    <title>User Registration</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" type="image/x-icon" href="<%= request.getContextPath() %>/Images/shopping_cart1.png">
</head>
<style>
.register-container {
    background: #fff;
    padding: 25px 30px;
    border-radius: 10px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.15);
    width: 320px;
    text-align: center;
    animation: fadeIn 0.4s ease-in-out;
    margin: 50px auto;   /* ✅ Centered for all screens */
}

/* Title */
.register-container h2 {
    margin-bottom: 15px;
    font-size: 22px;
    color: #333;
}

/* Labels */
.register-container label {
    display: block;
    text-align: left;
    margin: 8px 0 4px;
    font-size: 13px;
    color: #444;
}

/* Inputs */
.register-container input[type="text"],
.register-container input[type="password"],
.register-container input[type="email"],
.register-container textarea {
    width: 100%;
    padding: 10px;
    margin-bottom: 12px;
    border-radius: 6px;
    border: 1px solid #ccc;
    font-size: 14px;
    outline: none;
    transition: border-color 0.2s;
}

.register-container input:focus,
.register-container textarea:focus {
    border-color: #2575fc;
}

/* Submit button */
.register-container input[type="submit"] {
    width: 100%;
    padding: 12px;
    background: #28a745;
    color: #fff;
    font-size: 15px;
    font-weight: bold;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    transition: background 0.2s ease-in-out;
}

.register-container input[type="submit"]:hover {
    background: #218838;
}

/* Link */
.register-container p {
    margin-top: 10px;
    font-size: 13px;
    color: #555;
}

.register-container a {
    color: #2575fc;
    text-decoration: none;
    font-weight: bold;
    font-size: 13px;
}

.register-container a:hover {
    text-decoration: underline;
}

/* Animation */
@keyframes fadeIn {
    from { opacity: 0; transform: translateY(-8px); }
    to   { opacity: 1; transform: translateY(0); }
}


/* ✅ Responsive for small phones */
@media (max-width: 400px) {
    .register-container {
        width: 95%;
        padding: 15px;
    }
    .register-container h2 {
        font-size: 18px;
    }
    .register-container input[type="submit"] {
        font-size: 14px;
        padding: 10px;
    }
}

</style>
<body>
  <jsp:include page="header.jsp" />
     <div class="register-container">
        <h2>Registration</h2>
        <form action="RegistrationServlet" method="post">
            
            <label>Username:</label>
            <input type="text" name="username" required />

            <label>Password:</label>
            <input type="password" name="password" required />

            <label>Email:</label>
            <input type="email" name="email" required />

            <label>Mobile No:</label>
            <input type="text" name="mobile_no" pattern="[0-9]{10}" 
                   title="Enter 10 digit mobile number" required />

            <label>Pincode:</label>
            <input type="text" name="pincode" pattern="[0-9]{6}" 
                   title="Enter 6 digit pincode" required />

            <label>Address:</label>
            <textarea name="address" rows="3" required></textarea>

            <input type="submit" value="Register" />
        </form>
        <p>Already registered? <a href="Login.jsp">Login here</a></p>
    </div>
</body>
</html>
