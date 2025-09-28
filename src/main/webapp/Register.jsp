<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Login</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="flex items-center justify-center min-h-screen bg-gray-100">
  <form class="bg-white p-6 rounded-lg shadow-md w-80 space-y-4" action = "RegisterServlet" method = "post">
    <h2 class="text-xl font-semibold text-center">Register</h2>

    <div>
      <label for="username" class="block text-sm font-medium text-gray-700">Employee name</label>
      <input type="text" id="username" name="uname" required
             class="mt-1 w-full px-3 py-2 border rounded focus:outline-none focus:ring-2 focus:ring-blue-400" />
    </div>

    <div>
      <label for="password" class="block text-sm font-medium text-gray-700">Password</label>
      <input type="password" id="password" name="pass" required
             class="mt-1 w-full px-3 py-2 border rounded focus:outline-none focus:ring-2 focus:ring-blue-400" />
    </div>

    <button type="submit"
            class="w-full bg-blue-500 text-white py-2 rounded hover:bg-blue-600 transition">
      Register
    </button>

    <div class="text-right text-sm">
      <a href="login.jsp" class="text-blue-500 hover:underline">Login</a>
    </div>
  </form>
</body>
</html>

