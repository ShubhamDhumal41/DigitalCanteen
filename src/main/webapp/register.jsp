<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>User Registration</title>
    <!-- Tailwind CSS CDN -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Animate.css CDN for animations -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>

    <style>
        body {
            background: linear-gradient(to bottom right, #f0f4f8, #d9e2ec);
        }
    </style>
</head>
<body class="min-h-screen flex items-center justify-center">
    <div class="max-w-md w-full bg-white rounded-xl shadow-lg p-8 animate__animated animate__fadeInUp">
        <h2 class="text-3xl font-bold mb-6 text-center text-blue-600">User Registration</h2>

        <% if (request.getParameter("msg") != null && request.getParameter("msg").equals("error")) { %>
            <div class="mb-4 p-3 rounded bg-red-100 text-red-700 border border-red-300">
                Registration Failed. Try again.
            </div>
        <% } %>

        <form method="post" action="register" class="space-y-4">
            <div>
                <label class="block text-sm font-medium mb-1">Name</label>
                <input type="text" name="name" required
                       class="w-full px-3 py-2 border border-gray-300 rounded focus:outline-none focus:ring-2 focus:ring-blue-400 transition"/>
            </div>
            <div>
                <label class="block text-sm font-medium mb-1">Email</label>
                <input type="email" name="email" required
                       class="w-full px-3 py-2 border border-gray-300 rounded focus:outline-none focus:ring-2 focus:ring-blue-400 transition"/>
            </div>
            <div>
                <label class="block text-sm font-medium mb-1">Password</label>
                <input type="password" name="password" required
                       class="w-full px-3 py-2 border border-gray-300 rounded focus:outline-none focus:ring-2 focus:ring-blue-400 transition"/>
            </div>
            <div>
                <label class="block text-sm font-medium mb-1">Role</label>
                <select name="role" required
                        class="w-full px-3 py-2 border border-gray-300 rounded focus:outline-none focus:ring-2 focus:ring-blue-400 transition">
                    <option value="user">User</option>
                    <option value="staff">Staff</option>
                </select>
            </div>
            <button type="submit"
                    class="w-full bg-blue-500 hover:bg-blue-600 text-white py-2 rounded transition transform hover:scale-105">
                Register
            </button>
            <div class="text-center mt-3">
                <a href="login.jsp" class="text-blue-600 hover:underline">Already registered? Login</a>
            </div>
        </form>
    </div>
</body>
</html>
