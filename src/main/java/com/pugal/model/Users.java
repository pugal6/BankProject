package com.pugal.model;

public class Users {
	private int id;
	private String username;

	public Users() {
	}

	public int getId() {
		return id;
	}

	public String getName() {
		return username;
	}

	public void setName(String username) {
		this.username = username;
	}

	public void setId(int id) {
		this.id = id;
	}

	@Override
	public String toString() {
		return "Name: " + username + " Id: " + id;
	}
}
