<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true"%>
<%
    // Invalidate the current session
    if (session != null) {
        session.invalidate();
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Logout</title>
    <script type="text/javascript">
        // Redirect to login page after 2 seconds
        setTimeout(function() {
            window.location.href = "Login.jsp";
        }, 2000);
    </script>
    <style>
        body {
            font-family: Arial, sans-serif;
            text-align: center;
            margin-top: 100px;
        }
        .message {
            font-size: 20px;
            color: #333;
        }
    </style>
</head>
<body>
    <div class="message">
        You have successfully logged out.<br>
        Redirecting to login page...
    </div>
</body>
</html>
