package com.pugal;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.pugal.model.EmployeeDAO;

/**
 * Servlet implementation class AddUserServlet
 */
@WebServlet("/AddUserServlet")
public class AddUserServlet extends HttpServlet {

	EmployeeDAO edao = new EmployeeDAO();

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String name = request.getParameter("uname");
		String pass = request.getParameter("pass");
		HttpSession session = request.getSession();
		if (!edao.checkUser(name)) {
			if (edao.addUser(name, pass)) {
				session.setAttribute("message", "User created successfully");

			} else {
				session.setAttribute("message", "Failed to create User");
			}
		} else {
			session.setAttribute("message", "User already exists");
		}
		response.sendRedirect("AddUser.jsp");

	}
}
