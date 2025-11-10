<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.*, model.Cart" %>
<%@ page session="true" %>
<%
    ArrayList<Cart> cartList = (ArrayList<Cart>) session.getAttribute("cart-list");
    double totalAmount = 0.0;
%>
<!DOCTYPE html>
<html>
<head>
    <title>Checkout</title>
    <link rel="stylesheet" href="assets/css/bootstrap.min.css">
</head>
<body class="bg-light">
<div class="container mt-4">

    <h2 class="mb-4">🛒 Checkout</h2>

    <% if (cartList == null || cartList.isEmpty()) { %>
        <div class="alert alert-warning">
            Your cart is empty! <a href="menu.jsp">Go back to menu</a> to add items.
        </div>
    <% } else { %>

    <% if ("error".equals(request.getParameter("msg"))) { %>
        <div class="alert alert-danger">⚠️ Failed to place order. Please try again.</div>
    <% } %>

    <table class="table table-bordered table-striped">
        <thead class="table-dark">
            <tr>
                <th>Item Name</th>
                <th>Price (₹)</th>
                <th>Quantity</th>
                <th>Subtotal (₹)</th>
            </tr>
        </thead>
        <tbody>
        <% 
            for (Cart c : cartList) {
                double subtotal = c.getPrice() * c.getQuantity();
                totalAmount += subtotal;
        %>
            <tr>
                <td><%= c.getName() %></td>
                <td>₹ <%= String.format("%.2f", c.getPrice()) %></td>
                <td><%= c.getQuantity() %></td>
                <td>₹ <%= String.format("%.2f", subtotal) %></td>
            </tr>
        <% } %>
        </tbody>
        <tfoot>
            <tr>
                <th colspan="3" class="text-end">Total:</th>
                <th>₹ <%= String.format("%.2f", totalAmount) %></th>
            </tr>
        </tfoot>
    </table>

		<form action="PlaceOrderServlet" method="post">
			<%
			for (Cart c : cartList) {
			%>
			<input type="hidden" name="itemIds" value="<%=c.getId()%>">
			<input type="hidden" name="qty_<%=c.getId()%>"
				value="<%=c.getQuantity()%>">
			<%
			}
			%>
			<input type="hidden" name="totalAmount" value="<%=totalAmount%>">
			<button type="submit" class="btn btn-success">✅ Confirm &
				Place Order</button>
			<a href="cart.jsp" class="btn btn-secondary">⬅ Back to Cart</a>
		</form>


		<% } %>

</div>
</body>
</html>
