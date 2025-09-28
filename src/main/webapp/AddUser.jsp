<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="employee_navbar.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8" />
    <title>Add User</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="pt-20 bg-gradient-to-r from-blue-50 via-white to-blue-50 min-h-screen flex items-center justify-center">

<%
    response.setHeader("Cache-control", "no-cache, no-store, must-revalidate");
    String role = (String) session.getAttribute("role");
    String message = (String) session.getAttribute("message");
    if (!"employee".equals(role)) {
        response.sendRedirect("login.jsp");
    }
%>

<div class="bg-white shadow-xl rounded-2xl p-10 w-full max-w-lg">
    <h2 class="text-3xl font-extrabold mb-8 text-center text-blue-900 tracking-wide">Add New User</h2>

    <form action="AddUserServlet" method="post" class="space-y-6">
        <div>
            <label for="uname" class="block text-gray-800 font-semibold mb-2">Username</label>
            <input type="text" name="uname" id="uname" required
                class="w-full px-5 py-3 border border-gray-300 rounded-lg text-gray-900 placeholder-gray-400 focus:outline-none focus:ring-4 focus:ring-blue-400 focus:border-blue-600 transition duration-300" 
                placeholder="Enter username" />
        </div>

        <div>
            <label for="pass" class="block text-gray-800 font-semibold mb-2">Password</label>
            <input type="password" name="pass" id="pass" required
                class="w-full px-5 py-3 border border-gray-300 rounded-lg text-gray-900 placeholder-gray-400 focus:outline-none focus:ring-4 focus:ring-blue-400 focus:border-blue-600 transition duration-300"
                placeholder="Enter password" />
        </div>

        <button type="submit"
            class="w-full bg-gradient-to-r from-blue-600 to-blue-700 text-white font-bold py-3 rounded-lg shadow-md hover:from-blue-700 hover:to-blue-800 transition duration-300">
            Create User
        </button>
    </form>

    <% if (message != null) { %>
        <div class="mt-6 p-4 rounded-lg text-white text-center font-semibold
            <%= message.toLowerCase().contains("success") ? "bg-green-600" : "bg-red-600" %> shadow-lg">
            <%= message %>
        </div>
        <%
            session.removeAttribute("message");
        %>
    <% } %>
</div>

</body>
</html>
