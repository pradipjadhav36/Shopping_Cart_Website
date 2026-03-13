<%@ page import="java.sql.*, pronexo.com.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Orders</title>
<style>
    body { 
    font-family: Arial; 
    margin: 20px; 
}
table { 
    width: 100%; 
    border-collapse: collapse;
    margin-top: 20px;
}
th, td { 
    border: 1px solid #ccc; 
    padding: 10px; 
    text-align: center; 
}
th { 
    background: #007bff; 
    color: #fff; 
}
form { 
    display: inline; 
}
input, select { 
    padding: 5px; 
    margin: 2px; 
}

/* ✅ Tablet (≤768px) */
@media (max-width: 768px) {
    body {
        margin: 10px;
    }
    table {
        font-size: 14px;
    }
    th, td {
        padding: 8px;
    }
    input, select {
        width: 100%;
        margin: 5px 0;
    }
}

/* ✅ Mobile (≤480px) */
@media (max-width: 480px) {
    table, thead, tbody, th, td, tr {
        display: block;
        width: 100%;
    }
    thead {
        display: none; /* hide table headers */
    }
    tr {
        margin-bottom: 15px;
        border: 1px solid #ddd;
        border-radius: 6px;
        padding: 8px;
        background: #fff;
    }
    td {
        text-align: left;
        padding: 8px;
        position: relative;
    }
    td::before {
        content: attr(data-label); /* use data-label from HTML */
        font-weight: bold;
        display: block;
        margin-bottom: 4px;
        color: #007bff;
    }
    input, select {
        width: 100%;
        margin: 6px 0;
    }
}

    
</style>
</head>
<body>
<h2>Manage Orders (Admin)</h2>
<table>
    <tr>
        <th>ID</th>
        <th>Username</th>
        <th>Total</th>
        <th>Created</th>
        <th>Status</th>
        <th>Delivery Date</th>
        <th>Action</th>
    </tr>
    <%
        Connection con = null;
        Statement st = null;
        ResultSet rs = null;
        try {
            con = DBConnection.getConnection();
            st = con.createStatement();
            rs = st.executeQuery("SELECT * FROM orders ORDER BY created_at DESC");
            while (rs.next()) {
    %>
        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("username") %></td>
            <td><%= rs.getBigDecimal("total") %></td>
            <td><%= rs.getTimestamp("created_at") %></td>
            <td><%= rs.getString("delivery_status") %></td>
            <td><%= rs.getTimestamp("delivery_date") %></td>
            <td>
                <form action="updateOrder.jsp" method="post">
                    <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
                    <select name="status">
                        <option>Pending</option>
                        <option>Shipped</option>
                        <option>Delivered</option>
                        <option>Cancelled</option>
                    </select>
                    <input type="datetime-local" name="delivery_date">
                    <button type="submit">Update</button>
                </form>
            </td>
        </tr>
    <%
            }
        } catch(Exception e) {
            out.println("<tr><td colspan='7'>Error: " + e.getMessage() + "</td></tr>");
        }
    %>
</table>
</body>
</html>
