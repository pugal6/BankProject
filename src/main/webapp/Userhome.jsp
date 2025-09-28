<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8" />
  <title>User Home</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen flex flex-col">

  <%@ include file="user_navbar.jsp" %>

  <main class="flex-grow flex flex-col items-center justify-center px-6 py-12 bg-gray-50">
    <%
      response.setHeader("Cache-control", "no-cache, no-store, must-revalidate");
      String name = (String) session.getAttribute("uname");
      String role = (String) session.getAttribute("role");
      if (!"user".equals(role)) {
        response.sendRedirect("login.jsp");
      }
    %>

    <div class="bg-white rounded-lg shadow-md p-12 max-w-3xl w-full text-center">
      <h1 class="text-4xl font-bold text-green-700 mb-6">
        Welcome, <span class="underline decoration-green-400"><%= name != null ? name : "User" %></span>!
      </h1>

      <p class="text-lg text-gray-700 mb-4 leading-relaxed">
        This is your personal dashboard for managing your bank account.
        You can make deposits, withdraw funds, and view your transaction statements using the navigation above.
      </p>

      <p class="text-gray-600">
        Always ensure your account details are secure. Contact support if you notice any suspicious activity.
      </p>
    </div>
  </main>

</body>
</html>
