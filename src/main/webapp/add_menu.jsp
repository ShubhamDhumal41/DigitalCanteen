<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, model.User, util.DBConnection" %>
<%@ page session="true" %>
<%
    User user = (User) session.getAttribute("currentUser");
    if (user == null || !"staff".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }

    Connection conn = DBConnection.getConnection();
    PreparedStatement ps = conn.prepareStatement("SELECT * FROM menu_items");
    ResultSet rs = ps.executeQuery();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Menu</title>
    <link rel="stylesheet" href="assets/css/bootstrap.min.css">
</head>
<body class="bg-light">
<div class="container mt-5">
    <h2>🍽️ Manage Menu Items</h2>

    <% if ("added".equals(request.getParameter("msg"))) { %>
        <div class="alert alert-success">✅ Item added successfully!</div>
    <% } else if ("updated".equals(request.getParameter("msg"))) { %>
        <div class="alert alert-info">📝 Item updated!</div>
    <% } else if ("deleted".equals(request.getParameter("msg"))) { %>
        <div class="alert alert-danger">🗑️ Item deleted!</div>
    <% } %>

		<form action="AddMenuItemServlet" method="post" class="row g-3 mt-3">
			<div class="col-md-3">
				<input type="text" name="name" class="form-control"
					placeholder="Item Name" required>
			</div>
			<div class="col-md-2">
				<input type="number" name="price" class="form-control"
					placeholder="Price (₹)" min="1" required>
			</div>
			<div class="col-md-2">
				<input type="number" name="prep_time" class="form-control"
					placeholder="Prep Time (min)" min="1" required>
			</div>
			<div class="col-md-3">
				<select name="category" class="form-select" required>
					<option value="">Select Category</option>
					<option>Snack's/Breakfast</option>
					<option>Drinks</option>
					<option>Veg Meal</option>
					<option>Non Veg Meal</option>
					<option>Chinese</option>
					<option>South Indian</option>
					<option>Deserts</option>
					<option>Unlimited Thali</option>
					<option>Today’s Special</option>
				</select>
			</div>
			<div class="col-md-2">
				<button type="submit" class="btn btn-primary w-100">➕ Add
					Item</button>
			</div>
		</form>


		<hr class="my-4" />
    <h4>📋 Existing Menu Items</h4>

    <table class="table table-bordered table-striped">
        <thead class="table-dark">
            <tr>
                <th>#ID</th><th>Item</th><th>Price (₹)</th><th>Prep Time</th><th>Available</th><th>Category</th><th>Actions</th>
            </tr>
        </thead>
        <tbody>
        <%
            while (rs.next()) {
        %>
            <tr>
                <form method="post" action="UpdateMenuItemServlet">
                    <td><%= rs.getInt("id") %><input type="hidden" name="id" value="<%= rs.getInt("id") %>"/></td>
                    <td><input type="text" name="name" value="<%= rs.getString("name") %>" class="form-control" required></td>
                    <td><input type="number" name="price" value="<%= rs.getDouble("price") %>" class="form-control" required></td>
                    <td><input type="number" name="prep_time" value="<%= rs.getInt("prep_time") %>" class="form-control" required></td>
                    <td>
                        <input type="checkbox" name="available" <%= rs.getBoolean("available") ? "checked" : "" %> />
                    </td>
					<td><select name="category" class="form-select" required>
								<option value="Today’s Special"
									<%="Today’s Special".equals(rs.getString("category")) ? "selected" : ""%>>Snack's/Breakfast
									</option>
								<option value="Drinks"
									<%="Drinks".equals(rs.getString("category")) ? "selected" : ""%>>Drinks</option>
								<option value="Veg Meal"
									<%="Veg Meal".equals(rs.getString("category")) ? "selected" : ""%>>Veg
									Meal</option>
								<option value="Non Veg Meal"
									<%="Non Veg Meal".equals(rs.getString("category")) ? "selected" : ""%>>Non
									Veg Meal</option>
								<option value="Chinese"
									<%="Chinese".equals(rs.getString("category")) ? "selected" : ""%>>Chinese</option>
								<option value="South Indian"
									<%="South Indian".equals(rs.getString("category")) ? "selected" : ""%>>South
									Indian</option>
								<option value="Deserts"
									<%="Deserts".equals(rs.getString("category")) ? "selected" : ""%>>Deserts</option>
								<option value="Unlimited Thali"
									<%="Unlimited Thali".equals(rs.getString("category")) ? "selected" : ""%>>Unlimited
									Thali</option>
								<option value="Today’s Special"
									<%="Today’s Special".equals(rs.getString("category")) ? "selected" : ""%>>Today’s
									Special</option>
						</select>
					</td>
                    <td>
                        <button type="submit" class="btn btn-sm btn-info">💾 Update</button>
                        <a href="DeleteMenuItemServlet?id=<%= rs.getInt("id") %>" class="btn btn-sm btn-danger" onclick="return confirm('Delete this item?')">🗑️ Delete</a>
                    </td>
                </form>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>
    <a href="staff_dashboard.jsp" class="btn btn-secondary mt-3">⬅ Back to Dashboard</a>
</div>
</body>
</html>
