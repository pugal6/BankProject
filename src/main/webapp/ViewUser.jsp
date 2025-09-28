<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.pugal.model.Users" %>
<%@ include file="employee_navbar.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>View Users</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen p-6 flex flex-col items-center">

<%
    response.setHeader("Cache-control", "no-cache, no-store, must-revalidate");
    String role = (String) session.getAttribute("role");
    String message = (String) session.getAttribute("message");

    if (!"employee".equals(role)) {
        response.sendRedirect("login.jsp");
    }

    List<Users> users = (List<Users>) session.getAttribute("userlist");
%>

<div class="w-full max-w-3xl bg-white shadow-lg rounded-xl p-6 mt-16">
    <h2 class="text-2xl font-bold text-center mb-6">User List</h2>

    <form action="ViewUserServlet" method="get" class="text-center mb-6">
        <button type="submit"
                class="bg-blue-500 hover:bg-blue-600 text-white font-semibold py-2 px-6 rounded-lg transition">
            Click to See All Users
        </button>
    </form>

    <%
        if (message != null) {
    %>
        <div class="mb-4 p-3 bg-yellow-100 border border-yellow-300 text-yellow-700 rounded text-center">
            <%= message %>
        </div>
    <%
        session.removeAttribute("message");
        }

        if (users != null) {
            if (!users.isEmpty()) {
    %>

    <table class="w-full table-auto border border-gray-300 mt-4">
        <thead class="bg-gray-200 text-gray-700">
            <tr>
                <th class="border px-4 py-2 text-left">Name</th>
                <th class="border px-4 py-2 text-left">ID</th>
            </tr>
        </thead>
        <tbody>
            <%
                for (Users user : users) {
            %>
            <tr class="hover:bg-gray-50">
                <td class="border px-4 py-2"><%= user.getName() %></td>
                <td class="border px-4 py-2"><%= user.getId() %></td>
            </tr>
            <%
                }
            %>
        </tbody>
    </table>

    <%
            } else {
    %>
        <p class="text-center text-gray-600 mt-4">No users found.</p>
    <%
            }
            session.removeAttribute("userlist");
        }
    %>
</div>

</body>
</html>
