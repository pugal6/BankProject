package com.pugal;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.pugal.model.UsersDAO;

@WebServlet("/WithdrawServlet")
public class WithdrawServlet extends HttpServlet {
	UsersDAO udao = new UsersDAO();

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session = request.getSession();
		String uname = (String) session.getAttribute("uname");
		int wdAmount = Integer.parseInt(request.getParameter("wdAmount"));
		if (udao.withDraw(uname, wdAmount)) {
			session.setAttribute("message", "Amount withdrawn successfully");
			session.setAttribute("amount", wdAmount);
		} else {
			session.setAttribute("message", "Insufficient balance");
		}
		response.sendRedirect("Withdraw.jsp");
	}

}
