<%@ page import="java.sql.*, pronexo.com.DBConnection"%>
<%@ page session="true"%>
<!DOCTYPE html>
<html>
<head>
<title>ShoppingCart</title>
<link rel="stylesheet" href="style.css">
<link rel="icon" type="image/x-icon"
	href="<%=request.getContextPath()%>/Images/shopping_cart1.png">
</head>
<style>
body {
	margin: 0;
	padding: 0;
	font-family: Arial, Helvetica, sans-serif;
	background-color: #f9f9f9;
	color: #333;
}

/* Page content */
.content {
	width: 90%;
	max-width: 1200px;
	margin: 20px auto;
	padding: 10px;
}

/* Page title */
.page-title {
	font-size: 28px;
	margin-bottom: 20px;
	text-align: center;
	color: #222;
}

/* Cart container */
.cart-container {
	display: grid;
	grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
	gap: 20px;
}

/* Each product card */
.cart-item {
	background: #fff;
	border-radius: 12px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
	padding: 15px;
	transition: transform 0.2s ease, box-shadow 0.2s ease;
}

.cart-item:hover {
	transform: translateY(-4px);
	box-shadow: 0 6px 16px rgba(0, 0, 0, 0.15);
}

/* Product image */
.cart-item img {
	width: 100%;
	height: 200px;
	object-fit: cover;
	border-radius: 12px;
	margin-bottom: 10px;
}

/* Product details */
.cart-details {
	text-align: center;
}

.cart-details h3 {
	font-size: 20px;
	margin: 10px 0 5px;
	color: #444;
}

.cart-details p {
	font-size: 14px;
	margin: 5px 0;
	color: #666;
}

/* Price */
.cart-details p:nth-of-type(2) {
	font-weight: bold;
	color: #000;
}

/* Button */
button {
	background-color: #28a745;
	border: none;
	padding: 10px 18px;
	border-radius: 8px;
	color: #fff;
	font-size: 14px;
	cursor: pointer;
	transition: background 0.2s ease;
}

button:hover {
	background-color: #218838;
}

/* ===================== */
/* 📱 Responsive Media Queries */
/* ===================== */

/* Small phones (<= 400px) */
@media (max-width: 400px) {
	.page-title {
		font-size: 20px;
	}
	button {
		width: 100%; /* button full width */
		padding: 12px;
		font-size: 15px;
	}
	.cart-item img {
		height: 140px;
	}
}

</style>
<body>
	<jsp:include page="header.jsp" />

	<div class="content">
		<h2 class="page-title">Products</h2>

		<div class="cart-container">
			<%
			try (Connection conn = DBConnection.getConnection();
					PreparedStatement ps = conn.prepareStatement("SELECT * FROM products");
					ResultSet rs = ps.executeQuery()) {

				while (rs.next()) {
			%>
			<div class="cart-item">
				<img
					src="<%=request.getContextPath()%>/Images/<%=rs.getString("image")%>"
					alt="<%=rs.getString("name")%>" />

				<div class="cart-details">
					<h3><%=rs.getString("name")%></h3>
					<p><%=rs.getString("description")%></p>
					<p>
						Price:
						<%=rs.getDouble("price")%></p>

					<form action="cart" method="post"
						onsubmit="return checkLogin(event)">
						<input type="hidden" name="productId" value="<%=rs.getInt("id")%>" />
						<button type="submit">Add to Cart</button>
					</form>
				</div>
			</div>

			<%
			}
			} catch (Exception e) {
			out.println("<p style='color:red;'>Product load failed: " + e.getMessage() + "</p>");
			}
			%>
		</div>
		<!-- End cart-container -->
	</div>
	<!-- End content -->

	<script type="text/javascript">
		function checkLogin(event) {
			var isLoggedIn =
	<%=(session.getAttribute("role") != null ? "true" : "false")%>
		;
			if (!isLoggedIn) {
				event.preventDefault();
				sessionStorage.setItem('returnUrl', window.location.href);
				window.location.href = 'Login.jsp';
				return false;
			}
			return true;
		}
	</script>
</body>
</html>
