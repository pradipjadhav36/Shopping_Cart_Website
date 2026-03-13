<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Checkout</title>
    <link rel="stylesheet" href="style.css">
    <link rel="icon" type="image/x-icon" href="<%= request.getContextPath() %>/Images/shopping_cart1.png">
</head>
<style>
body {
    font-family: Arial, sans-serif;
    background: #f9f9f9;
    margin: 0;
    padding: 0;
}

.checkout-container {
    max-width: 600px;
    margin: 40px auto;
    padding: 25px;
    background: #ffffff;
    border-radius: 12px;
    box-shadow: 0px 4px 12px rgba(0,0,0,0.1);
}

/* Title */
.checkout-container h2 {
    text-align: center;
    color: #222;
    margin-bottom: 25px;
    font-size: 24px;
}

.checkout-form {
    display: flex;
    flex-direction: column;
    gap: 15px;
}

.checkout-form label {
    font-weight: bold;
    color: #444;
    margin-bottom: 5px;
}

.checkout-form input,
.checkout-form textarea,
.checkout-form select {
    padding: 10px;
    border: 1px solid #ccc;
    border-radius: 8px;
    font-size: 15px;
    width: 100%;
    transition: border-color 0.3s ease;
}

.checkout-form input:focus,
.checkout-form textarea:focus,
.checkout-form select:focus {
    border-color: #007bff;
    outline: none;
}

.buy-btn {
    background-color: #007bff;
    color: #fff;
    padding: 12px 20px;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    cursor: pointer;
    margin-top: 15px;
    transition: background 0.3s ease;
}

.buy-btn:hover {
    background-color: #0056b3;
}
/* ✅ Extra small mobiles (400px and below) */
@media (max-width: 400px) {
    .checkout-container {
        margin: 15px;
        padding: 15px;
    }

    .checkout-container h2 {
        font-size: 18px;
    }

    .buy-btn {
        font-size: 14px;
        padding: 8px;
    }
}
</style>
<body>
    <jsp:include page="header.jsp" />

    <div class="checkout-container">
        <h2>Enter Your Details</h2>
        <form action="processOrder.jsp" method="post" class="checkout-form">
            <input type="hidden" name="total" value="<%= request.getParameter("total") %>">

            <label>Full Name</label>
            <input type="text" name="name" required>

            <label>Email</label>
            <input type="email" name="email" required>

            <label>Address</label>
            <textarea name="address" required></textarea>

            <label>Payment Method</label>
            <select name="payment" required>
                <option value="Credit Card">Credit Card</option>
                <option value="UPI">UPI</option>
                <option value="Cash on Delivery">Cash on Delivery</option>
            </select>

            <button type="submit" class="buy-btn">Confirm & Pay</button>
        </form>
    </div>
</body>
</html>
