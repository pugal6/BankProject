package com.pugal;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.pugal.model.UsersDAO;

@WebServlet("/DepositServlet")
public class DepositServlet extends HttpServlet {
	UsersDAO udao = new UsersDAO();

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session = request.getSession();
		String uname = (String) session.getAttribute("uname");
		int depAmount = Integer.parseInt(request.getParameter("depAmount"));
		if (udao.deposit(uname, depAmount)) {
			session.setAttribute("message", "Balance updated successfully");
		} else {
			session.setAttribute("message", "cannot update your balance");

		}
		response.sendRedirect("Deposit.jsp");
	}

}
