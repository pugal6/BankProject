package com.pugal;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.pugal.model.EmployeeDAO;

@WebServlet("/UpdateUserServlet")
public class UpdateUserServlet extends HttpServlet {
	EmployeeDAO edao = new EmployeeDAO();

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session = request.getSession();
		String mail = request.getParameter("mail");
		String uname = request.getParameter("uname");

		if (edao.updateUser(uname, mail)) {
			session.setAttribute("message", "email updated successfully");
		} else {
			session.setAttribute("message", "invalid username");
		}
		response.sendRedirect("UpdateUser.jsp");
	}

}
