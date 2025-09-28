<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%@ include file="employee_navbar.jsp" %>

<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Delete User</title>
    <script>
        if (window.history.replaceState) {
            window.history.replaceState(null, null, window.location.href);
        }
    </script>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen flex flex-col items-center justify-center p-4">

<%
    response.setHeader("Cache-control", "no-cache, no-store, must-revalidate");
    String role = (String) session.getAttribute("role");

    if (!"employee".equals(role)) {
        response.sendRedirect("login.jsp");
    }
%>

<div class="bg-white p-8 rounded-xl shadow-md w-full max-w-md">
    <h2 class="text-2xl font-bold text-center mb-6">Delete User</h2>

    <form action="DeleteUserServlet" method="post" class="space-y-4">
        <label for="uname" class="block text-gray-700 font-medium mb-1">Enter username to delete:</label>
        <input type="text" name="uname" id="uname" required
               class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500" />
        <button type="submit"
                class="w-full bg-red-500 hover:bg-red-600 text-white font-semibold py-2 rounded-lg transition">
            Delete User
        </button>
    </form>

    <%
        String message = (String) session.getAttribute("message");
        if (message != null) {
    %>
        <div class="mt-4 p-3 bg-blue-100 border border-blue-300 text-blue-700 rounded-lg text-center">
            <%= message %>
        </div>
    <%
            session.removeAttribute("message");
        }
    %>

    <form action="ViewUserServlet" method="get" class="mt-6 text-center">
        <button type="submit"
                class="bg-green-500 hover:bg-green-600 text-white font-semibold py-2 px-4 rounded-lg transition">
            View Users
        </button>
    </form>
</div>

</body>
</html>
