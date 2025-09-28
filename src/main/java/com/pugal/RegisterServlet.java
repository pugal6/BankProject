package com.pugal;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.pugal.model.EmployeeDAO;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
	EmployeeDAO edao = new EmployeeDAO();

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String uname = request.getParameter("uname");
		String pass = request.getParameter("pass");
		String role = request.getParameter("role");
		HttpSession session = request.getSession();

		if (edao.checkEmployee(uname)) {
			String error = "user already exists. login here";
			session.setAttribute("error", error);
			response.sendRedirect("login.jsp");
		} else if (edao.createEmployee(uname, pass)) {
			session.setAttribute("userexists", "User created successfully. Login here");
			response.sendRedirect("login.jsp");
		} else {
			session.setAttribute("error", "Invalid inputs");
			response.sendRedirect("login.jsp");
		}

	}
}
