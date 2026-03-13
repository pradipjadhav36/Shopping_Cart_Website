<%@ page isErrorPage="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Error</title>
    <link rel="stylesheet" href="style.css">
    <link rel="icon" type="image/x-icon" href="<%= request.getContextPath() %>/Images/shopping_cart1.png">
</head>
<style>
.error-container {
    max-width: 500px;
    margin: 100px auto;
    background: #fff;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 6px 20px rgba(0,0,0,0.15);
    text-align: center;
    animation: fadeIn 0.6s ease-in-out;
}

/* Heading */
.error-container h2 {
    color: #d9534f;  /* red tone */
    font-size: 26px;
    margin-bottom: 15px;
}

/* Paragraph */
.error-container p {
    font-size: 16px;
    color: #555;
    margin-bottom: 20px;
}

/* Back link */
.error-container a {
    display: inline-block;
    padding: 12px 20px;
    background: #2575fc;
    color: #fff;
    border-radius: 8px;
    font-size: 15px;
    text-decoration: none;
    transition: background 0.3s ease;
}

.error-container a:hover {
    background: #1e63d4;
}

/* Fade-in animation */
@keyframes fadeIn {
    from { opacity: 0; transform: translateY(-10px); }
    to { opacity: 1; transform: translateY(0); }
}

</style>
<body>
<jsp:include page="header.jsp" />
    <div class="error-container">
        <h2>Oops! Something went wrong</h2>
        <p>Incorrect Details.</p>

        <%-- Show error details only in development (not in production) --%>
        <%
            if (exception != null) {
                out.println("<p style='color:red;'>Error: " + exception.getMessage() + "</p>");
            }
        %>

        <a href="Login.jsp">Back to Home</a>
    </div>
</body>
</html>
