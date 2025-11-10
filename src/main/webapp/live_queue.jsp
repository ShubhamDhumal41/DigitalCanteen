<%@ page import="model.User" %>
<%@ page session="true" %>
<%
    User user = (User) session.getAttribute("currentUser");
    if (user == null || !"staff".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Live Queue</title>
    <link rel="stylesheet" href="assets/css/bootstrap.min.css">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
</head>
<body class="bg-light">
<div class="container mt-5">
    <h2>📡 Live Order Queue (Auto-refresh every 10s)</h2>
    <table class="table table-bordered mt-4">
        <thead>
            <tr>
                <th>Order ID</th>
                <th>Customer</th>
                <th>Total (₹)</th>
                <th>Status</th>
                <th>Time</th>
            </tr>
        </thead>
        <tbody id="orderTableBody">
            <!-- Filled dynamically -->
        </tbody>
    </table>
</div>

<script>
    function fetchQueue() {
        $.get("liveQueue", function(data) {
            let tableHTML = "";
            data.forEach(order => {
                tableHTML += `<tr>
                    <td>${order.order_id}</td>
                    <td>${order.customer_name}</td>
                    <td>₹${order.total_amount}</td>
                    <td>${order.order_status}</td>
                    <td>${order.timestamp}</td>
                </tr>`;
            });
            $("#orderTableBody").html(tableHTML);
        });
    }

    fetchQueue(); // Initial call
    setInterval(fetchQueue, 10000); // Refresh every 10s
</script>
</body>
</html>
