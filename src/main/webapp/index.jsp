<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>FoodOrbit</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <style>
    html, body {
      margin: 0;
      padding: 0;
      overflow: hidden;
    }
  </style>
</head>
<body class="bg-gray-50 text-gray-900 h-screen flex flex-col">

  <!-- ✅ Navbar with Logo -->
  <nav class="bg-gray-900 text-white">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 flex items-center justify-between h-16">
      
      <!-- Brand with Logo -->
      <a href="index.jsp" class="flex items-center space-x-2">
        <img src="images/logo.png" alt="FoodOrbit Logo" class="h-8 w-8 rounded-full object-cover">
        <span class="text-lg font-bold">FoodOrbit</span>
      </a>
      
      <!-- Desktop Menu -->
      <div class="hidden md:flex space-x-6">
        <a href="about.jsp" class="hover:text-yellow-400 transition">About</a>
        <a href="contact.jsp" class="hover:text-yellow-400 transition">Contact</a>
        <a href="login.jsp" class="hover:text-yellow-400 transition">Login</a>
      </div>
      
      <!-- Mobile Menu Button -->
      <div class="md:hidden">
        <button id="menu-btn" class="focus:outline-none">
          <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
              d="M4 6h16M4 12h16M4 18h16" />
          </svg>
        </button>
      </div>
    </div>
    
    <!-- Mobile Menu -->
    <div id="mobile-menu" class="hidden md:hidden bg-gray-800 px-4 py-3 space-y-2">
      <a href="about.jsp" class="block text-white hover:text-yellow-400">About</a>
      <a href="contact.jsp" class="block text-white hover:text-yellow-400">Contact</a>
      <a href="login.jsp" class="block text-white hover:text-yellow-400">Login</a>
    </div>
  </nav>

  <!-- ✅ Hero Section: perfectly filling viewport minus navbar/footer -->
  <header class="relative w-full [height:calc(101vh-8rem)] overflow-hidden">
    <!-- Background Image -->
    <img
      src="images/index.jpg"
      alt="Delicious Food"
      class="absolute inset-0 w-full h-full object-cover"
    />

    <!-- Dark Overlay for readability -->
    <div class="absolute inset-0 bg-black bg-opacity-50"></div>

    <!-- Text Content -->
    <div class="relative z-10 flex flex-col items-center md:items-start justify-center h-full max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 text-center md:text-left">
      <h1 class="text-4xl sm:text-5xl md:text-6xl font-bold text-white mb-4">
        Welcome to FoodOrbit
      </h1>
      <p class="text-lg sm:text-xl text-white mb-4 italic">
        Food that revolves around you
      </p>
      <p class="text-white max-w-xl mb-8">
        Order your favorite meals with ease. Track your order in real time. Enjoy a cashless, hygienic, and hassle-free dining experience.
      </p>
      <a href="login.jsp" class="inline-block bg-green-600 text-white px-6 py-3 rounded-lg shadow hover:bg-green-700 transition">
        Get Started
      </a>
    </div>
  </header>

  <!-- ✅ Footer -->
  <footer class="bg-gray-900 text-white text-center py-4">
    &copy; 2025 FoodOrbit. All rights reserved.
  </footer>

  <!-- ✅ Mobile Menu Toggle Script -->
  <script>
    const btn = document.getElementById('menu-btn');
    const menu = document.getElementById('mobile-menu');
    btn.addEventListener('click', () => {
      menu.classList.toggle('hidden');
    });
  </script>
</body>
</html>
