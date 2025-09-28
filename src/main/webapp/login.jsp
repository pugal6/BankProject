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

  <form class="bg-white p-6 rounded-lg shadow-md w-80 space-y-4" action="LoginServlet" method="post">
    <%
      String error = (String) session.getAttribute("error");
      String loggedout = (String) session.getAttribute("loggedout");
      String userExists = (String) session.getAttribute("userexists");
    %>

    <% if (error != null) { %>
      <div class="text-red-500 text-sm text-center">
        <%= error %>
      </div>
      <% session.removeAttribute("error"); %>
    <% } %>

    <% if (loggedout != null) { %>
      <div class="text-green-600 text-sm text-center">
        <%= loggedout %>
      </div>
      <% session.removeAttribute("loggedout"); %>
    <% } %>
    	
    <% if (userExists != null) { %>
      <div class="text-green-600 text-sm text-center">
        <%= userExists %>
      </div>
      <% session.removeAttribute("userexists"); %>
    <% } %>

    <h2 class="text-xl font-semibold text-center">Login</h2>

    <div>
      <label for="username" class="block text-sm font-medium text-gray-700">Username</label>
      <input type="text" id="username" name="uname" required
             class="mt-1 w-full px-3 py-2 border rounded focus:outline-none focus:ring-2 focus:ring-blue-400" />
    </div>

    <div>
      <label for="password" class="block text-sm font-medium text-gray-700">Password</label>
      <input type="password" id="password" name="pass" required
             class="mt-1 w-full px-3 py-2 border rounded focus:outline-none focus:ring-2 focus:ring-blue-400" />
    </div>

    <div>
      <label for="role" class="block text-sm font-medium text-gray-700">Login as</label>
      <select id="role" name="role" required
              class="mt-1 w-full px-3 py-2 border rounded focus:outline-none focus:ring-2 focus:ring-blue-400">
        <option value="">Select Role</option>
        <option value="employee">Employee</option>
        <option value="user">User</option>
      </select>
    </div>

    <button type="submit"
            class="w-full bg-blue-500 text-white py-2 rounded hover:bg-blue-600 transition">
      Login
    </button>

    <div class="text-right text-sm">
      <a href="Register.jsp" class="text-blue-500 hover:underline">Register</a>
    </div>
  </form>

</body>
</html>
