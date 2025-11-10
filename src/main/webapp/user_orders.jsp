<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, model.User,model.Order, dao.OrderDao, util.DBConnection" %>
<%@ page session="true" %>
<%
    User user = (User) session.getAttribute("currentUser");
    if (user == null || !"user".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }

    OrderDao dao = new OrderDao(DBConnection.getConnection());
    ResultSet rs = dao.getUserOrders(user.getId());
%>

<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
    <title>Your Orders</title>
    <link rel="stylesheet" href="assets/css/bootstrap.min.css">
</head>
<body class="bg-light">
<div class="container mt-5">
    <h2>Your Order History</h2>

    <table class="table table-striped mt-4">
        <thead>
            <tr>
                <th>Order ID</th>
                <th>Total Amount (₹)</th>
                <th>Status</th>
                <th>Date & Time</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
        <%
            while (rs != null && rs.next()) {
        %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getDouble("total_amount") %></td>
                <td><%= rs.getString("order_status") %></td>
                <td><%= rs.getTimestamp("timestamp") %></td>
                <td>
                    <a href="InvoiceServlet?orderId=<%= rs.getInt("id") %>" class="btn btn-sm btn-info">View Invoice</a>
                </td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>

    <a href="user_dashboard.jsp" class="btn btn-secondary">Back to Dashboard</a>
</div>
</body>
</html>
