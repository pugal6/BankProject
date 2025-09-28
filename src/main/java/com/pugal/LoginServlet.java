package com.pugal;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.pugal.model.EmployeeDAO;
import com.pugal.model.UsersDAO;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	UsersDAO udao = new UsersDAO();
	EmployeeDAO edao = new EmployeeDAO();

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String name = request.getParameter("uname");
		String pass = request.getParameter("pass");
		String role = request.getParameter("role");
		HttpSession session = request.getSession();
		if ("user".equals(role)) {
			if (edao.checkUser(name)) {
				session.setAttribute("uname", name);
				session.setAttribute("role", role);
				response.sendRedirect("Userhome.jsp");
			} else {
				session.setAttribute("error", "Invalid Username/password");
				response.sendRedirect("login.jsp");
			}
		}

		else if ("employee".equals(role)) {
			if (edao.checkEmployee(name)) {
				session.setAttribute("uname", name);
				session.setAttribute("role", role);
				response.sendRedirect("Employeehome.jsp");
			} else {
				session.setAttribute("error", "Invalid username/password");
				response.sendRedirect("login.jsp");
			}
		}

	}
}
