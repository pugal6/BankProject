<nav class="fixed top-0 left-0 right-0 bg-blue-50 border-b border-blue-200 px-6 py-4 flex justify-between items-center shadow-sm z-50">
  <div class="text-2xl font-bold text-blue-800 tracking-wide">
    Bank Management System
  </div>

  <ul class="flex items-center space-x-6 text-blue-700 font-medium">
    <li><a href="Userhome.jsp" class="hover:text-blue-900 transition duration-200">Home</a></li>
    <li><a href="Deposit.jsp" class="hover:text-blue-900 transition duration-200">Deposit</a></li>
    <li><a href="Withdraw.jsp" class="hover:text-blue-900 transition duration-200">Withdraw</a></li>
    <li><a href="ViewStatement.jsp" class="hover:text-blue-900 transition duration-200">View Statement</a></li>
    <li>
      <form action="LogoutServlet" method="post" onsubmit="return confirm('Are you sure you want to logout?');">
        <button type="submit" class="text-green-700 hover:text-green-900 transition duration-200">
          Logout
        </button>
      </form>
    </li>
  </ul>
</nav>

