<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<nav class="fixed top-0 left-0 right-0 bg-blue-50 border-b border-blue-200 px-6 py-4 flex justify-between items-center shadow-sm z-50">
  <div class="text-2xl font-bold text-blue-800 tracking-wide">
    Bank Management System
  </div>

  <ul class="flex items-center space-x-6 text-blue-700 font-medium">
  <li><a href="Employeehome.jsp" class="hover:text-blue-900 transition duration-200">Home</a></li>
    <li><a href="AddUser.jsp" class="hover:text-blue-900 transition duration-200">Add User</a></li>
    <li><a href="ViewUser.jsp" class="hover:text-blue-900 transition duration-200">View Users</a></li>
    <li><a href="UpdateUser.jsp" class="hover:text-blue-900 transition duration-200">Update Users</a></li>
    <li><a href="deleteUser.jsp" class="hover:text-blue-900 transition duration-200">Delete Users</a></li>
   <li>
  <form action="LogoutServlet" method="post" onsubmit="return confirm('Are you sure you want to logout?');" class="inline">
    <button type="submit" class="text-blue-700 hover:text-blue-900 transition duration-200 bg-transparent p-0 m-0 border-0 cursor-pointer font-medium">
      Logout
    </button>
  </form>
</li>

  </ul>
</nav>
