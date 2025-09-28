<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Deposit Amount</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 min-h-screen pt-20 flex flex-col items-center justify-start p-6">

  <%
    response.setHeader("Cache-control", "no-cache, no-store, must-revalidate");
    String name = (String) session.getAttribute("uname");
    String role = (String) session.getAttribute("role");
    if (!"user".equals(role)) {
        response.sendRedirect("login.jsp");
    }
  %>

  <%@ include file="user_navbar.jsp" %>
  <div class="w-full max-w-lg bg-white shadow-lg rounded-lg p-8 space-y-6 mt-6">

    <div class="flex justify-between items-center">
      <h2 class="text-2xl font-bold text-gray-800">Deposit Funds</h2>
      <form action="ViewStatementServlet" method="get">
        <button type="submit"
                class="text-sm bg-gray-100 hover:bg-gray-200 text-blue-700 px-3 py-1 rounded shadow-sm">
          View Statements
        </button>
      </form>
    </div>

    <% 
      String message = (String) session.getAttribute("message");
      if (message != null) {
    %>
      <div class="p-4 bg-blue-100 border border-blue-300 text-blue-800 rounded">
        <%= message %>
      </div>
    <%
        session.removeAttribute("message");
      }
    %>

    <form action="DepositServlet" method="post" class="space-y-4">
      <div>
        <label for="depAmount" class="block text-gray-700 font-medium mb-1">Enter amount to deposit</label>
        <input type="number" name="depAmount" id="depAmount" min="100" required
               class="w-full px-4 py-2 border border-gray-300 rounded focus:outline-none focus:ring-2 focus:ring-blue-400" />
      </div>

      <button type="submit"
              class="w-full bg-blue-600 text-white py-2 rounded hover:bg-blue-700 transition duration-300">
        Deposit
      </button>
    </form>

  </div>

</body>
</html>
