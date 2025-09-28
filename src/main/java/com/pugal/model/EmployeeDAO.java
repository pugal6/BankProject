package com.pugal.model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class EmployeeDAO {

	public boolean checkEmployee(String uname) {
		String sql = "select * from employees where empname=?";
		try {
			Connection con = DBUtil.getConnection();
			PreparedStatement pst = con.prepareStatement(sql);
			pst.setString(1, uname);
			ResultSet rs = pst.executeQuery();
			if (rs.next()) {
				return true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	public boolean createEmployee(String uname, String pass) {
		String sql = "insert into employees(empname,emppass) values (?,?)";
		try {
			Connection con = DBUtil.getConnection();
			PreparedStatement pst = con.prepareStatement(sql);
			pst.setString(1, uname);
			pst.setString(2, pass);
			int rows = pst.executeUpdate();
			if (rows > 0) {
				return true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	public boolean checkUser(String name) {
		String sql = "select * from users where username=?";
		try {
			Connection con = DBUtil.getConnection();
			PreparedStatement pst = con.prepareStatement(sql);
			pst.setString(1, name);
			ResultSet rs = pst.executeQuery();
			if (rs.next()) {
				return true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	public boolean addUser(String uname, String pass) {
		String sql = "insert into users(username,password) values (?,?)";
		try {
			Connection con = DBUtil.getConnection();
			PreparedStatement pst = con.prepareStatement(sql);
			pst.setString(1, uname);
			pst.setString(2, pass);
			int rows = pst.executeUpdate();
			if (rows > 0) {
				return true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	public List<Users> getUsers() {
		ArrayList<Users> users = new ArrayList<>();
		String sql = "select * from users";
		try {
			Connection con = DBUtil.getConnection();
			Statement st = con.createStatement();
			ResultSet rs = st.executeQuery(sql);
			while (rs.next()) {
				Users user = new Users();
				String uname = rs.getString("username");
				int id = rs.getInt("id");
				user.setId(id);
				user.setName(uname);
				users.add(user);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return users;
	}

	public boolean deleteUser(String uname) {
		String sql = "delete from users where username=?";
		try {
			Connection con = DBUtil.getConnection();
			PreparedStatement pst = con.prepareStatement(sql);
			pst.setString(1, uname);
			int rows = pst.executeUpdate();
			if (rows > 0) {
				return true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}

	public boolean updateUser(String uname, String mail) {
		String sql = "update users set email=? where username=?";
		try {
			Connection con = DBUtil.getConnection();
			PreparedStatement pst = con.prepareStatement(sql);
			pst.setString(1, mail);
			pst.setString(2, uname);
			int rows = pst.executeUpdate();
			if (rows > 0) {
				return true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}
}
