package com.pugal.model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class UsersDAO {

	public boolean deposit(String uname, int amount) {
		try {
			String sql = "update users set balance=balance + ? where username = ?";
			Connection con = DBUtil.getConnection();
			PreparedStatement pst = con.prepareStatement(sql);
			pst.setInt(1, amount);
			pst.setString(2, uname);
			int rows = pst.executeUpdate();
			if (rows > 0) {
				insertStatement(uname, "deposit", amount);
				return true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	public boolean withDraw(String uname, int amount) {
		try {
			String sql = "update users set balance = balance - ? where username = ? and balance >= ?";
			Connection con = DBUtil.getConnection();
			PreparedStatement pst = con.prepareStatement(sql);
			pst.setInt(1, amount);
			pst.setString(2, uname);
			pst.setInt(3, amount);
			int rows = pst.executeUpdate();
			if (rows > 0) {
				insertStatement(uname, "withdraw", amount);
				return true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	private void insertStatement(String uname, String action, int amount) {
		try {
			String sql = "insert into statements(username, action, amount) values(?,?,?)";
			Connection con = DBUtil.getConnection();
			PreparedStatement pst = con.prepareStatement(sql);
			pst.setString(1, uname);
			pst.setString(2, action);
			pst.setInt(3, amount);
			pst.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}

	}

	public List<Statements> getStatements(String uname) {
		List<Statements> list = new ArrayList<>();
		String sql = "select action, amount, timestamp from statements where username = ?";
		try {
			Connection con = DBUtil.getConnection();
			PreparedStatement pst = con.prepareStatement(sql);
			pst.setString(1, uname);
			ResultSet rs = pst.executeQuery();
			while (rs.next()) {
				Statements st = new Statements();
				st.setAction(rs.getString("action"));
				st.setAmount(rs.getInt("amount"));
				st.setTimestamp(rs.getTimestamp("timestamp"));
				list.add(st);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}
}
