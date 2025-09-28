package com.pugal;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.pugal.model.EmployeeDAO;
import com.pugal.model.Users;

@WebServlet("/ViewUserServlet")
public class ViewUserServlet extends HttpServlet {
	EmployeeDAO edao = new EmployeeDAO();

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session = request.getSession();
		List<Users> userlist = (ArrayList<Users>) edao.getUsers();
		session.setAttribute("userlist", userlist);
		response.sendRedirect("ViewUser.jsp");
	}

}
