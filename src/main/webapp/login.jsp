<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>User Login</title>
    <!-- Tailwind CSS CDN -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Animate.css for animation -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>

    <style>
        body {
            background: linear-gradient(to bottom right, #f0f4f8, #d9e2ec);
        }
    </style>
</head>
<body class="min-h-screen flex items-center justify-center">
    <div class="max-w-md w-full bg-white rounded-xl shadow-lg p-8 animate__animated animate__fadeInUp">
        <h2 class="text-3xl font-bold mb-6 text-center text-green-600">Login</h2>

        <% if (request.getParameter("msg") != null && request.getParameter("msg").equals("error")) { %>
            <div class="mb-4 p-3 rounded bg-red-100 text-red-700 border border-red-300">
                Invalid credentials. Try again.
            </div>
        <% } else if (request.getParameter("msg") != null && request.getParameter("msg").equals("success")) { %>
            <div class="mb-4 p-3 rounded bg-green-100 text-green-700 border border-green-300">
                Registration successful. Please login.
            </div>
        <% } %>

        <form method="post" action="login" class="space-y-4">
            <div>
                <label class="block text-sm font-medium mb-1">Email</label>
                <input type="email" name="email" required
                       class="w-full px-3 py-2 border border-gray-300 rounded focus:outline-none focus:ring-2 focus:ring-green-400 transition"/>
            </div>
            <div>
                <label class="block text-sm font-medium mb-1">Password</label>
                <input type="password" name="password" required
                       class="w-full px-3 py-2 border border-gray-300 rounded focus:outline-none focus:ring-2 focus:ring-green-400 transition"/>
            </div>
            <button type="submit"
                    class="w-full bg-green-500 hover:bg-green-600 text-white py-2 rounded transition transform hover:scale-105">
                Login
            </button>
            <div class="text-center mt-3">
                <a href="register.jsp" class="text-green-600 hover:underline">New user? Register here</a>
            </div>
        </form>
    </div>
</body>
</html>
