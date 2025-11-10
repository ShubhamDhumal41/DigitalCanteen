<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, model.User, dao.OrderDao, util.DBConnection" %>
<%@ page session="true" %>
<%
    User user = (User) session.getAttribute("currentUser");
    if (user == null || !"staff".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }

    OrderDao dao = new OrderDao(DBConnection.getConnection());
    ResultSet rs = dao.getAllPendingOrders();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Staff Dashboard</title>
    <link rel="stylesheet" href="assets/css/bootstrap.min.css">
</head>
<body class="bg-light">
<div class="container mt-5">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2>Welcome, <%= user.getName() %> (Staff)</h2>
        <div>
            <a href="add_menu.jsp" class="btn btn-success me-2">🍽️ Manage Menu</a>
            <a href="logout.jsp" class="btn btn-danger">🚪 Logout</a>
        </div>
    </div>

    <h4>📡 Live Order Queue</h4>

    <% if ("updated".equals(request.getParameter("msg"))) { %>
        <div class="alert alert-success">✅ Order status updated!</div>
    <% } else if ("error".equals(request.getParameter("msg"))) { %>
        <div class="alert alert-danger">⚠️ Failed to update order status!</div>
    <% } %>

    <table class="table table-bordered table-striped mt-3">
        <thead class="table-dark">
            <tr>
                <th>Order ID</th>
                <th>Customer</th>
                <th>Total (₹)</th>
                <th>Status</th>
                <th>Time</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
        <%
            boolean hasOrders = false;
            while (rs != null && rs.next()) {
                hasOrders = true;
        %>
            <tr>
                <td><%= rs.getInt("order_id") %></td>
                <td><%= rs.getString("customer_name") %></td>
                <td><%= rs.getDouble("total_amount") %></td>
                <td><%= rs.getString("order_status") %></td>
                <td><%= rs.getTimestamp("timestamp") %></td>
                <td>
                    <form method="post" action="updateOrderStatus" style="display:inline-block;">
                        <input type="hidden" name="orderId" value="<%= rs.getInt("order_id") %>"/>
                        <select name="status" class="form-select" required>
                            <option value="In Progress">In Progress</option>
                            <option value="Completed">Completed</option>
                        </select>
                        <button type="submit" class="btn btn-sm btn-primary mt-1">Update</button>
                    </form>
                </td>
            </tr>
        <%
            }
            if (!hasOrders) {
        %>
            <tr>
                <td colspan="6" class="text-center text-muted">🙁 No pending orders in the queue.</td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>
</div>
</body>
</html>
