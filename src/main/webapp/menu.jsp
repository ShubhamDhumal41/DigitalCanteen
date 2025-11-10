<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, model.User, util.DBConnection" %>
<%@ page session="true" %>
<%
    User user = (User) session.getAttribute("currentUser");
    if (user == null || !"user".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    String selectedCategory = request.getParameter("category");

    try {
        conn = DBConnection.getConnection();

        if (conn == null) {
            throw new Exception("Database connection failed.");
        }

        if (selectedCategory != null && !selectedCategory.trim().isEmpty() && !"All".equals(selectedCategory)) {
            ps = conn.prepareStatement("SELECT * FROM menu_items WHERE available = TRUE AND category = ? ORDER BY prep_time ASC");
            ps.setString(1, selectedCategory);
        } else {
            ps = conn.prepareStatement("SELECT * FROM menu_items WHERE available = TRUE ORDER BY prep_time ASC");
        }

        rs = ps.executeQuery();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Menu</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
    <style>
        body {
            background: url('https://images.unsplash.com/photo-1600891964599-f61ba0e24092?ixlib=rb-4.0.3&auto=format&fit=crop&w=1950&q=80') no-repeat center center fixed;
            background-size: cover;
        }
        .overlay {
            background-color: rgba(0, 0, 0, 0.6);
        }
    </style>
</head>
<body class="min-h-screen flex items-center justify-center">
<div class="overlay min-h-screen w-full flex flex-col p-4 animate__animated animate__fadeIn">
    <div class="max-w-6xl mx-auto w-full">
        <h2 class="text-4xl md:text-5xl text-center text-white font-bold mb-6">🍽️ Menu - Select Your Items</h2>

        <% if ("added".equals(request.getParameter("msg"))) { %>
            <div class="mb-4 max-w-lg mx-auto p-3 rounded bg-green-100 text-green-800 border border-green-300 text-center">
                ✅ Item added to cart!
            </div>
        <% } %>
        <% if ("error".equals(request.getParameter("msg"))) { %>
            <div class="mb-4 max-w-lg mx-auto p-3 rounded bg-red-100 text-red-800 border border-red-300 text-center">
                ⚠️ Failed to add item. Please try again.
            </div>
        <% } %>

        <!-- Category Filter Buttons -->
        <div class="flex flex-wrap justify-center mb-4 space-x-2">
            <%
                String activeStyle = "bg-yellow-400 text-white";
                String normalStyle = "bg-white text-gray-800 hover:bg-gray-200";
            %>
            <a href="menu.jsp" class="px-4 py-2 rounded transition <%= (selectedCategory == null || "All".equals(selectedCategory)) ? activeStyle : normalStyle %>">All Categories</a>
            <a href="menu.jsp?category=Snack's/Breakfast" class="px-4 py-2 rounded transition <%= "Snack's/Breakfast".equals(selectedCategory) ? activeStyle : normalStyle %>">Snack's/Breakfast</a>
            <a href="menu.jsp?category=Drinks" class="px-4 py-2 rounded transition <%= "Drinks".equals(selectedCategory) ? activeStyle : normalStyle %>">Drinks</a>
            <a href="menu.jsp?category=Veg Meal" class="px-4 py-2 rounded transition <%= "Veg Meal".equals(selectedCategory) ? activeStyle : normalStyle %>">Veg Meal</a>
            <a href="menu.jsp?category=Non Veg Meal" class="px-4 py-2 rounded transition <%= "Non Veg Meal".equals(selectedCategory) ? activeStyle : normalStyle %>">Non Veg Meal</a>
            <a href="menu.jsp?category=Chinese" class="px-4 py-2 rounded transition <%= "Chinese".equals(selectedCategory) ? activeStyle : normalStyle %>">Chinese</a>
            <a href="menu.jsp?category=South Indian" class="px-4 py-2 rounded transition <%= "South Indian".equals(selectedCategory) ? activeStyle : normalStyle %>">South Indian</a>
            <a href="menu.jsp?category=Deserts" class="px-4 py-2 rounded transition <%= "Deserts".equals(selectedCategory) ? activeStyle : normalStyle %>">Deserts</a>
            <a href="menu.jsp?category=Unlimited Thali" class="px-4 py-2 rounded transition <%= "Unlimited Thali".equals(selectedCategory) ? activeStyle : normalStyle %>">Unlimited Thali</a>
        </div>
        <div class="flex justify-center mt-3">
            <a href="menu.jsp?category=Today’s Special" class="px-4 py-2 rounded transition <%= "Today’s Special".equals(selectedCategory) ? activeStyle : normalStyle %>">Today’s Special</a>
        </div><br>

        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6">
        <%
            boolean hasItems = false;
            while (rs.next()) {
                hasItems = true;
                int id = rs.getInt("id");
                String rawName = rs.getString("name");
                double price = rs.getDouble("price");
                int prep = rs.getInt("prep_time");
        %>
            <div class="bg-white bg-opacity-90 rounded-xl shadow-lg p-6 flex flex-col animate__animated animate__fadeInUp">
                <h5 class="text-xl font-semibold text-gray-800 mb-2"><%= rawName %></h5>
                <p class="text-gray-700 mb-4">₹<%= String.format("%.2f", price) %> • ⏱ <%= prep %> min</p>
                <form action="AddToCartServlet" method="post" class="mt-auto">
                    <input type="hidden" name="itemId" value="<%= id %>">
                    <input type="hidden" name="itemName" value="<%= rawName %>">
                    <input type="hidden" name="itemPrice" value="<%= price %>">
                    <button type="submit" class="w-full bg-green-500 hover:bg-green-600 text-white py-2 rounded transition transform hover:scale-105">🛒 Add to Cart</button>
                </form>
            </div>
        <%
            }
            if (!hasItems) {
        %>
            <div class="col-span-full text-center text-white text-lg mt-8">No items available in this category.</div>
        <%
            }
        %>
        </div>

        <div class="flex flex-col sm:flex-row justify-center gap-4 mt-8">
            <a href="user_dashboard.jsp" class="bg-gray-600 hover:bg-gray-700 text-white px-6 py-2 rounded transition transform hover:scale-105 text-center">⬅ To Dashboard</a>
            <a href="cart.jsp" class="bg-blue-500 hover:bg-blue-600 text-white px-6 py-2 rounded transition transform hover:scale-105 text-center">🛒 View Cart</a>
        </div>
    </div>
</div>
</body>
</html>
<%
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try { if (rs != null) rs.close(); } catch (Exception ex) {}
        try { if (ps != null) ps.close(); } catch (Exception ex) {}
        try { if (conn != null) conn.close(); } catch (Exception ex) {}
    }
%>
