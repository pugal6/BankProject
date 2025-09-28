<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="employee_navbar.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Update User</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen flex flex-col items-center justify-center p-6">

<%
    response.setHeader("Cache-control", "no-cache, no-store, must-revalidate");
    String role = (String) session.getAttribute("role");

    if (!"employee".equals(role)) {
        response.sendRedirect("login.jsp");
    }
%>

<div class="bg-white p-8 rounded-xl shadow-md w-full max-w-md mt-16">
    <h2 class="text-2xl font-bold text-center mb-6">Update User Email</h2>

    <form action="UpdateUserServlet" method="post" class="space-y-4">
        <div>
            <label class="block text-gray-700 font-medium mb-1" for="uname">Enter the username:</label>
            <input type="text" name="uname" id="uname" required
                   class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
        </div>

        <div>
            <label class="block text-gray-700 font-medium mb-1" for="mail">Enter email ID to update:</label>
            <input type="email" name="mail" id="mail" required
                   class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
        </div>

        <button type="submit"
                class="w-full bg-green-500 hover:bg-green-600 text-white font-semibold py-2 px-4 rounded-lg transition">
            Update Email
        </button>
    </form>

    <%
        String message = (String) session.getAttribute("message");
        if (message != null) {
    %>
        <div class="mt-4 p-3 bg-blue-100 border border-blue-300 text-blue-700 rounded text-center">
            <%= message %>
        </div>
    <%
        session.removeAttribute("message");
        }
    %>
</div>

</body>
</html>
