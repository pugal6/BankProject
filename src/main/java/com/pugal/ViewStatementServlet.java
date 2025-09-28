package com.pugal;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.pugal.model.Statements;
import com.pugal.model.UsersDAO;

@WebServlet("/ViewStatementServlet")
public class ViewStatementServlet extends HttpServlet {
	UsersDAO udao = new UsersDAO();

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session = request.getSession();
		String uname = (String) request.getSession().getAttribute("uname");
		List<Statements> statements = udao.getStatements(uname);
		session.setAttribute("statements", statements);
		response.sendRedirect("ViewStatement.jsp");

	}

}
