<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
	<title>Home - Shopping Center</title>
    <link rel="stylesheet" href="style.css">
    <link rel="icon" type="image/x-icon" href="<%= request.getContextPath() %>/Images/shopping_cart1.png">
</head>
<style>
/* Reset */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: Arial, sans-serif;
}

/* Body */
body {
  background: #f4f6f9;
  color: #333;
  line-height: 1.6;
}

/* Header */
.header {
  background: #2c3e50;
  color: #fff;
  padding: 15px 30px;
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.header .logo {
  font-size: 20px;
  font-weight: bold;
}

.header .nav a {
  color: #fff;
  text-decoration: none;
  margin: 0 12px;
  transition: color 0.3s;
}

.header .nav a:hover {
  color: #f1c40f;
}

/* Banner */
.banner {
  background-color: blue;
  color: #fff;
  text-align: center;
  padding: 60px 10px;
}

.banner h1 {
  font-size: 42px;
  margin-bottom: 10px;
}

.banner p {
  font-size: 20px;
  margin-bottom: 25px;
}

/* Search bar */
.search-bar {
  display: flex;
  justify-content: center;
  max-width: 500px;
  margin: 0 auto;
}

.search-bar input {
  padding: 12px;
  width: 70%;
  border: none;
  border-radius: 5px 0 0 5px;
  outline: none;
}

.search-bar button {
  padding: 12px 20px;
  border: none;
  background: #f1c40f;
  color: #333;
  font-weight: bold;
  border-radius: 0 5px 5px 0;
  cursor: pointer;
  transition: background 0.3s;
}

.search-bar button:hover {
  background: #d4ac0d;
}

/* Responsive */
@media (max-width: 400px) {
  .header {
    flex-direction: column;
    text-align: center;
  }

  .header .nav {
    margin-top: 10px;
  }

  .banner {
    padding: 60px 20px;
  }

  .banner h1 {
    font-size: 28px;
  }

  .banner p {
    font-size: 16px;
  }

  .search-bar {
    flex-direction: column;
  }

  .search-bar input {
    width: 100%;
    border-radius: 5px;
    margin-bottom: 10px;
  }

  .search-bar button {
    border-radius: 5px;
    width: 100%;
  }
}

</style>
<body>
	  <!-- Header -->
	<div class="header">
		<span class="logo">🏠 Shopping Center</span>
		<div class="nav">
			<a href="Index.jsp">Home</a>
			<a href="products.jsp">Products</a>
			<a href="category.jsp">Category</a>
			<a href="Logout.jsp">Logout</a>
		</div>
	</div>
	
	<!-- Banner -->
	<div class="banner">
		<h1>Pradip Digital Zone</h1>
		<p>We specialize in Electronics</p>
		<form class="search-bar">
			<input type="text" placeholder="Search Items">
			<button type="submit">Search</button>
		</form>
	</div>
</body>
</html>

