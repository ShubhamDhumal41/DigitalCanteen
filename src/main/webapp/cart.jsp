<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="model.User,model.Cart, java.util.*, java.text.DecimalFormat" %>
<%@ page session="true" %>
<%
    User user = (User) session.getAttribute("currentUser");
    if (user == null || !"user".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }

    DecimalFormat df = new DecimalFormat("0.00");
    ArrayList<Cart> cartList = (ArrayList<Cart>) session.getAttribute("cart-list");
    double total = 0;
    if (cartList != null) {
        for (Cart c : cartList) {
            total += c.getPrice() * c.getQuantity();
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Your Cart</title>
    <link rel="stylesheet" href="assets/css/bootstrap.min.css">
</head>
<body class="bg-light">
<div class="container mt-5">
    <h2>🛒 Your Cart</h2>
    <div class="d-flex py-3">
        <h4>Total Price: ₹ <%= df.format(total) %></h4>
        <a class="btn btn-primary mx-3" href="cart-checkout.jsp">Check Out</a>
        <a class="btn btn-secondary" href="menu.jsp">⬅ Back to Menu</a>
    </div>
    <table class="table table-bordered">
        <thead class="table-dark">
            <tr>
                <th>Item</th>
                <th>Price (₹)</th>
                <th>Quantity</th>
                <th>Subtotal</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
        <%
            if (cartList != null && !cartList.isEmpty()) {
                for (Cart c : cartList) {
        %>
            <tr>
                <td><%= c.getName() %></td>
                <td>₹<%= df.format(c.getPrice()) %></td>
                <td>
                    <a class="btn btn-sm btn-outline-danger" href="UpdateCartServlet?action=dec&id=<%= c.getId() %>">−</a>
                    <span class="mx-2"><%= c.getQuantity() %></span>
                    <a class="btn btn-sm btn-outline-success" href="UpdateCartServlet?action=inc&id=<%= c.getId() %>">+</a>
                </td>
                <td>₹<%= df.format(c.getPrice() * c.getQuantity()) %></td>
                <td><a class="btn btn-sm btn-danger" href="RemoveFromCartServlet?id=<%= c.getId() %>">🗑 Remove</a></td>
            </tr>
        <%
                }
            } else {
        %>
            <tr><td colspan="5" class="text-center text-muted">🛒 Your cart is empty</td></tr>
        <%
            }
        %>
        </tbody>
    </table>
</div>
</body>
</html>
