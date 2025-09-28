<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8" />
  <title>Employee Home</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen flex flex-col">

  <%@ include file="employee_navbar.jsp" %>

  <main class="flex-grow flex flex-col items-center justify-center px-6 py-12 bg-gray-50">
  <%
    response.setHeader("Cache-control", "no-cache, no-store, must-revalidate");
    String name = (String) session.getAttribute("uname");
    String role = (String) session.getAttribute("role");
    if (!"employee".equals(role)) {
      response.sendRedirect("login.jsp");
    }
  %>

  <div class="bg-white rounded-lg shadow-md p-12 max-w-4xl w-full">
    <h1 class="text-5xl font-extrabold text-blue-700 mb-8">
      Welcome, <span class="underline decoration-blue-400"><%= name != null ? name : "Employee" %></span>!
    </h1>

    <p class="text-xl text-gray-700 mb-6 leading-relaxed">
      Welcome to the Bank Management System Employee Dashboard.
      Here you can efficiently manage user accounts, update records, and monitor transactions.
      Use the navigation bar above to access different functions.
    </p>

    <p class="text-lg text-gray-600 mb-8">
      Remember to handle user information securely and adhere to company policies. For any assistance, contact your supervisor or check the internal documentation.
    </p>

    <div class="grid grid-cols-1 sm:grid-cols-2 gap-8">
      <div class="p-6 bg-blue-50 rounded shadow-sm border border-blue-100">
        <h2 class="text-2xl font-semibold mb-2 text-blue-700">User Management</h2>
        <p class="text-gray-600">
          Quickly add, update, or delete user accounts using the navigation options above.
        </p>
      </div>

      <div class="p-6 bg-blue-50 rounded shadow-sm border border-blue-100">
        <h2 class="text-2xl font-semibold mb-2 text-blue-700">Security & Compliance</h2>
        <p class="text-gray-600">
          Ensure that all data management is compliant with banking regulations and internal guidelines.
        </p>
      </div>
    </div>
  </div>
</main>


</body>
</html>
