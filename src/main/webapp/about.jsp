<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>About - FoodOrbit</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 text-gray-800">

  <!-- Navbar -->
  <nav class="bg-gray-900 text-white">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 flex items-center justify-between h-16">
      <a href="index.jsp" class="text-lg font-bold">FoodOrbit</a>
      <div class="flex space-x-4">
        <a href="contact.jsp" class="hover:text-yellow-400 transition">Contact</a>
        <a href="login.jsp" class="hover:text-yellow-400 transition">Login</a>
      </div>
    </div>
  </nav>

  <!-- Hero Section -->
  <section class="relative bg-gradient-to-r from-green-50 via-white to-green-50 overflow-hidden">
  <!-- Background SVG -->
  <svg class="absolute bottom-0 left-0 w-full h-auto opacity-30" viewBox="0 0 1440 320" preserveAspectRatio="none">
    <path fill="#34d399" fill-opacity="1" d="M0,96L60,85.3C120,75,240,53,360,64C480,75,600,117,720,138.7C840,160,960,160,1080,165.3C1200,171,1320,181,1380,186.7L1440,192L1440,320L1380,320C1320,320,1200,320,1080,320C960,320,840,320,720,320C600,320,480,320,360,320C240,320,120,320,60,320L0,320Z"></path>
  </svg>

  <!-- Foreground Content -->
  <div class="relative z-10 max-w-4xl mx-auto px-4 py-20 text-center">
    <h2 class="text-4xl sm:text-5xl font-bold text-green-800 mb-4">About FoodOrbit </h2>
    <p class="text-lg sm:text-xl text-gray-700">
      A modern web-based food ordering system designed for college campuses and workplaces.
      Students and staff can browse menus, place orders, and track their status in real-time.
    </p>
  </div>
</section>


  <!-- Content Section -->
  <section class="max-w-4xl mx-auto px-4 py-10 space-y-6">
    <div class="bg-white rounded-lg shadow-md p-6 sm:p-8">
      <h3 class="text-2xl font-semibold text-green-700 mb-4">Our Mission</h3>
      <p class="text-gray-700">
        The goal is to reduce queues, improve hygiene, and ensure faster service. Digital Canteen aims to
        make the food ordering experience seamless and efficient for everyone on campus or at work.
      </p>
    </div>

    <div class="bg-white rounded-lg shadow-md p-6 sm:p-8">
      <h3 class="text-2xl font-semibold text-green-700 mb-4">Technology</h3>
      <p class="text-gray-700">
        Built using Java Servlet, JSP, and MySQL, this project demonstrates a complete MVC-based web
        application suitable for deployment on campus networks or the cloud.
      </p>
    </div>
  </section>

  <!-- Footer -->
  <footer class="bg-gray-900 text-white text-center py-4">
    &copy; 2025 FoodOrbit. Developed by MCA Students.
  </footer>

</body>
</html>
