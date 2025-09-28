package com.pugal;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.pugal.model.EmployeeDAO;

@WebServlet("/DeleteUserServlet")
public class DeleteUserServlet extends HttpServlet {
	EmployeeDAO edao = new EmployeeDAO();

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session = request.getSession();
		String uname = (String) request.getParameter("uname");
		if (edao.deleteUser(uname)) {
			session.setAttribute("message", "User deleted successfully");
			response.sendRedirect("deleteUser.jsp");
		} else {
			session.setAttribute("message", "Invalid Username");
			response.sendRedirect("deleteUser.jsp");
		}
	}

}
