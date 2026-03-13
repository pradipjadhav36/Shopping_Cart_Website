<%@ page import="java.sql.*, pronexo.com.DBConnection" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    String status = request.getParameter("status");
    String deliveryDate = request.getParameter("delivery_date");

    Connection con = null;
    PreparedStatement ps = null;

    try {
        con = DBConnection.getConnection();
        String sql = "UPDATE orders SET delivery_status=?, delivery_date=? WHERE id=?";
        ps = con.prepareStatement(sql);
        ps.setString(1, status);
        ps.setString(2, deliveryDate);
        ps.setInt(3, id);
        ps.executeUpdate();
        response.sendRedirect("manageOrders.jsp");
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    } finally {
        try { if (ps != null) ps.close(); } catch(Exception e){}
        try { if (con != null) con.close(); } catch(Exception e){}
    }
%>
