package com.pugal.model;

import java.sql.Timestamp;

public class Statements {
	private Timestamp timestamp;
	private String action;
	private int amount;

	public Timestamp getTimestamp() {
		return timestamp;
	}

	public String getAction() {
		return action;
	}

	public int getAmount() {
		return amount;
	}

	public void setTimestamp(Timestamp timestamp) {
		this.timestamp = timestamp;
	}

	public void setAction(String action) {
		this.action = action;
	}

	public void setAmount(int amount) {
		this.amount = amount;
	}
}
