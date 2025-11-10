<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="dao.OrderDao, model.Order, model.OrderItem, util.DBConnection" %>
<%@ page import="java.util.List" %>
<%
    String orderIdStr = request.getParameter("orderId");
    if (orderIdStr == null) {
        response.sendRedirect("user_orders.jsp?msg=invalid_order");
        return;
    }

    int orderId = Integer.parseInt(orderIdStr);

    OrderDao dao = new OrderDao(DBConnection.getConnection());
    Order order = dao.getOrderById(orderId);
    List<OrderItem> items = dao.getOrderItems(orderId);

    if (order == null) {
        response.sendRedirect("user_orders.jsp?msg=not_found");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Invoice - Order #<%= order.getId() %></title>
    <link rel="stylesheet" href="assets/css/bootstrap.min.css">
</head>
<body class="bg-light">
<div class="container my-5 p-4 bg-white shadow rounded">
    <h2 class="text-center mb-4">🧾 Canteen Order Invoice</h2>

    <div class="mb-3">
        <strong>Order ID:</strong> <%= order.getId() %><br>
        <strong>Customer:</strong> <%= order.getUserName() %><br>
        <strong>Date:</strong> <%= order.getTimestamp() %><br>
        <strong>Status:</strong> <%= order.getOrderStatus() %>
    </div>

    <table class="table table-bordered">
        <thead>
            <tr>
                <th>Item Name</th>
                <th>Quantity</th>
                <th>Price (₹)</th>
                <th>Subtotal (₹)</th>
            </tr>
        </thead>
        <tbody>
        <% double grandTotal = 0.0;
           for (OrderItem item : items) {
               double subtotal = item.getPrice() * item.getQuantity();
               grandTotal += subtotal;
        %>
            <tr>
                <td><%= item.getItemName() %></td>
                <td><%= item.getQuantity() %></td>
                <td><%= String.format("%.2f", item.getPrice()) %></td>
                <td><%= String.format("%.2f", subtotal) %></td>
            </tr>
        <% } %>
        </tbody>
        <tfoot>
            <tr>
                <th colspan="3" class="text-end">Total:</th>
                <th>₹<%= String.format("%.2f", grandTotal) %></th>
            </tr>
        </tfoot>
    </table>

    <div class="text-center mt-4">
        <button class="btn btn-primary" onclick="window.print()">🖨️ Print / Save as PDF</button>
        <a href="user_orders.jsp" class="btn btn-secondary">⬅ Back to Orders</a>
    </div>
</div>
</body>
</html>
