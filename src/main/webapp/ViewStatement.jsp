<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%@ page import="java.util.List" %>
<%@ page import="com.pugal.model.Statements" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Transaction History</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 min-h-screen pt-20 p-6">

<%
  response.setHeader("Cache-control", "no-cache, no-store, must-revalidate");
  String name = (String) session.getAttribute("uname");
  String role = (String) session.getAttribute("role");
  if (!"user".equals(role)) {
      response.sendRedirect("login.jsp");
  }
%>

<%@ include file="user_navbar.jsp" %>

<div class="max-w-4xl mx-auto mt-10 bg-white p-8 shadow-lg rounded-lg">
  <h2 class="text-2xl font-bold mb-6 text-gray-800 text-center">Transaction History for <%= name %></h2>

  <%
    List<Statements> statements = (List<Statements>) session.getAttribute("statements");
  %>

  <div class="overflow-x-auto">
    <table class="min-w-full bg-white border border-gray-200 text-left">
      <thead class="bg-gray-100">
        <tr>
          <th class="py-2 px-4 border-b">Action</th>
          <th class="py-2 px-4 border-b">Amount</th>
          <th class="py-2 px-4 border-b">Time</th>
        </tr>
      </thead>
      <tbody>
      <%
        if (statements != null) {
          for (Statements s : statements) {
      %>
        <tr class="hover:bg-gray-50">
          <td class="py-2 px-4 border-b"><%= s.getAction() %></td>
          <td class="py-2 px-4 border-b">₹<%= s.getAmount() %></td>
          <td class="py-2 px-4 border-b"><%= s.getTimestamp() %></td>
        </tr>
      <%
          }
        }
      %>
      </tbody>
    </table>
  </div>
</div>

</body>
</html>
