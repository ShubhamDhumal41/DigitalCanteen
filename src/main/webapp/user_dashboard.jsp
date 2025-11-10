<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="util.DBConnection" %>
<%@ page import="model.User" %>
<%@ page session="true" %>
<%
    User user = (User) session.getAttribute("currentUser");
    if (user == null || !"user".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<%
    int totalOrders = 0;
    int pendingOrders = 0;
    int completedOrders = 0;

    try {
        Connection conn = DBConnection.getConnection();

        PreparedStatement psTotal = conn.prepareStatement(
            "SELECT COUNT(*) FROM orders WHERE user_id = ?"
        );
        psTotal.setInt(1, user.getId());
        ResultSet rsTotal = psTotal.executeQuery();
        if (rsTotal.next()) {
            totalOrders = rsTotal.getInt(1);
        }

        PreparedStatement psPending = conn.prepareStatement(
            "SELECT COUNT(*) FROM orders WHERE user_id = ? AND order_status = 'Pending'"
        );
        psPending.setInt(1, user.getId());
        ResultSet rsPending = psPending.executeQuery();
        if (rsPending.next()) {
            pendingOrders = rsPending.getInt(1);
        }

        PreparedStatement psCompleted = conn.prepareStatement(
            "SELECT COUNT(*) FROM orders WHERE user_id = ? AND order_status = 'Completed'"
        );
        psCompleted.setInt(1, user.getId());
        ResultSet rsCompleted = psCompleted.executeQuery();
        if (rsCompleted.next()) {
            completedOrders = rsCompleted.getInt(1);
        }

        rsTotal.close();
        rsPending.close();
        rsCompleted.close();
        psTotal.close();
        psPending.close();
        psCompleted.close();
        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>
<%
// Fetch Today's Special Items
String todaysSpecial = "";
try {
    Connection conn = DBConnection.getConnection();
    PreparedStatement psSpecial = conn.prepareStatement(
        "SELECT name, price FROM menu_items WHERE available = TRUE AND category = 'Today’s Special' ORDER BY prep_time ASC"
    );
    ResultSet rsSpecial = psSpecial.executeQuery();
    StringBuilder sb = new StringBuilder();
    while (rsSpecial.next()) {
        if (sb.length() > 0) sb.append(", ");
        sb.append(rsSpecial.getString("name"))
          .append(" at ₹")
          .append(String.format("%.2f", rsSpecial.getDouble("price")));
    }
    todaysSpecial = sb.toString();
    rsSpecial.close();
    psSpecial.close();
    conn.close();
} catch(Exception e) {
    e.printStackTrace();
    todaysSpecial = "No specials available today!";
}
%>
<%
// Fetch Recent Orders
List<Map<String, String>> recentOrders = new ArrayList<>();
try {
    Connection conn = DBConnection.getConnection();
    PreparedStatement psOrders = conn.prepareStatement(
        "SELECT o.id, o.order_status, o.timestamp, o.total_amount " +
        "FROM orders o " +
        "WHERE o.user_id = ? " +
        "ORDER BY o.timestamp DESC LIMIT 5"
    );
    psOrders.setInt(1, user.getId());
    ResultSet rsOrders = psOrders.executeQuery();
    while (rsOrders.next()) {
        Map<String, String> order = new HashMap<>();
        order.put("id", String.valueOf(rsOrders.getInt("id")));
        order.put("status", rsOrders.getString("order_status"));
        order.put("date", rsOrders.getTimestamp("timestamp").toString().substring(0, 10));
        order.put("total", String.format("₹%.2f", rsOrders.getDouble("total_amount")));
        recentOrders.add(order);
    }
    rsOrders.close();
    psOrders.close();
    conn.close();
} catch(Exception e) {
    e.printStackTrace();
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>User Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Animate.css -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
    <style>
        body {
            background: url('https://images.unsplash.com/photo-1508780709619-79562169bc64?auto=format&fit=crop&w=1950&q=80') no-repeat center center fixed;
            background-size: cover;
        }
        .overlay {
            background-color: rgba(0, 0, 0, 0.6);
        }
    </style>
</head>
<body class="min-h-screen flex">
<!-- Sidebar -->
<div class="w-64 bg-white bg-opacity-90 text-gray-800 p-4 flex flex-col justify-between shadow-lg animate__animated animate__fadeInLeft hidden md:flex">
    <div>
        <h2 class="text-2xl font-bold mb-4">☰ Menu</h2>
        <!-- Profile Section -->
        <div class="mb-6">
            <h3 class="font-semibold text-lg mb-1">👤 Profile</h3>
            <p class="text-sm"><strong>Name:</strong> <%= user.getName() %></p>
            <p class="text-sm"><strong>Email:</strong> <%= user.getEmail() %></p>
            <p class="text-sm"><strong>Role:</strong> <%= user.getRole() %></p>
            <div class="mt-2 space-y-1">
                <a href="edit_profile.jsp" class="text-blue-600 hover:underline text-sm block">Edit Profile</a>
                <a href="change_password.jsp" class="text-blue-600 hover:underline text-sm block">Change Password</a>
            </div>
        </div>
        <!-- Navigation -->
        <nav class="space-y-2">
            <a href="menu.jsp" class="block px-3 py-2 bg-green-100 rounded hover:bg-green-200">🍽 Place Order</a>
            <a href="user_orders.jsp" class="block px-3 py-2 bg-blue-100 rounded hover:bg-blue-200">📦 My Orders</a>
            <a href="cart.jsp" class="block px-3 py-2 bg-purple-100 rounded hover:bg-purple-200">🛒 My Cart</a>
            <a href="feedback.jsp" class="block px-3 py-2 bg-yellow-100 rounded hover:bg-yellow-200">✍️ Feedback</a>
        </nav>
    </div>
    <a href="logout.jsp" class="mt-6 block bg-red-500 text-white px-4 py-2 text-center rounded hover:bg-red-600">
        Logout
    </a>
</div>

<!-- Mobile Hamburger Button -->
<div class="fixed top-4 left-4 z-50 md:hidden">
    <button id="toggleSidebar" class="bg-white text-gray-800 p-2 rounded shadow">
        ☰
    </button>
</div>

<!-- Overlay Content -->
<div class="overlay flex-1 p-4 animate__animated animate__fadeInRight">
    <div class="max-w-6xl mx-auto bg-white bg-opacity-90 rounded-xl shadow-lg p-6">
        <!-- Welcome -->
        <h2 class="text-3xl font-bold text-gray-800 mb-4">Welcome, <%= user.getName() %>!</h2>

        <% if ("order_placed".equals(request.getParameter("msg"))) { %>
            <div class="mb-4 p-3 rounded bg-green-100 text-green-800 border border-green-300 text-center">
                ✅ Your order has been placed successfully!
            </div>
        <% } %>

        <!-- Stats -->
        <div class="grid grid-cols-1 sm:grid-cols-3 gap-4 mb-6">
            <div class="bg-blue-100 p-4 rounded shadow text-center">
                <p class="text-lg font-semibold text-gray-700">Total Orders</p>
                <p class="text-2xl font-bold text-blue-700 mt-2"><%= totalOrders %></p>
            </div>
            <div class="bg-yellow-100 p-4 rounded shadow text-center">
                <p class="text-lg font-semibold text-gray-700">Pending</p>
                <p class="text-2xl font-bold text-yellow-700 mt-2"><%= pendingOrders %></p>
            </div>
            <div class="bg-green-100 p-4 rounded shadow text-center">
                <p class="text-lg font-semibold text-gray-700">Completed</p>
                <p class="text-2xl font-bold text-green-700 mt-2"><%= completedOrders %></p>
            </div>
        </div>

        <!-- Special -->
        <div class="mb-6 bg-orange-100 border-l-4 border-orange-500 text-orange-700 p-4 rounded">
    		🌟 <strong>Today's Special:</strong> <%= todaysSpecial.isEmpty() ? "No specials available today!" : todaysSpecial %>
		</div>


        <!-- Recent Orders -->
        <div class="bg-white shadow rounded-lg overflow-hidden">
            <div class="bg-gray-100 px-4 py-2 font-semibold text-gray-700">Recent Orders</div>
            <div class="overflow-x-auto">
                <table class="min-w-full text-sm text-gray-700">
                    <thead class="bg-gray-200 text-gray-800">
                        <tr>
                            <th class="px-4 py-2 text-left">#</th>
                            <th class="px-4 py-2 text-left">Item</th>
                            <th class="px-4 py-2 text-left">Status</th>
                            <th class="px-4 py-2 text-left">Date</th>
                            <th class="px-4 py-2 text-left">Total</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-gray-200">
							<%
							int serial = 1;
							for (Map<String, String> order : recentOrders) {
							%>
							<tr>
								<td class="px-4 py-2"><%=serial++%></td>
								<td class="px-4 py-2">Order #<%=order.get("id")%></td>
								<td class="px-4 py-2"><%=order.get("status")%></td>
								<td class="px-4 py-2"><%=order.get("date")%></td>
								<td class="px-4 py-2"><%=order.get("total")%></td>
							</tr>
							<%
							}
							if (recentOrders.isEmpty()) {
							%>
							<tr>
								<td colspan="5" class="px-4 py-2 text-center">No recent
									orders found.</td>
							</tr>
							<%
							}
							%>
					</tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<!-- Toggle Sidebar Script -->
<script>
    const toggleBtn = document.getElementById("toggleSidebar");
    const sidebar = document.querySelector("div.w-64");

    toggleBtn.addEventListener("click", () => {
        sidebar.classList.toggle("hidden");
        sidebar.classList.toggle("fixed");
        sidebar.classList.toggle("top-0");
        sidebar.classList.toggle("left-0");
        sidebar.classList.toggle("h-full");
        sidebar.classList.toggle("z-50");
    });
</script>
</body>
</html>
