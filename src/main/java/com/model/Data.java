package com.model;

public class Data {
	
	private Integer UId;
    private String name;
    private String email;
    private String password;
    private String dob;
    private Long phoneno;
	private String gender;

	
	public Data() {
		super();
		// TODO Auto-generated constructor stub
		
	}


	public Data(Integer UId, String name, String email, String password, String dob, long  phoneno, String gender) {
		super();
		this.UId = UId;
		this.name = name;
		this.email = email;
		this.password = password;
		this.dob = dob;
		this.phoneno = phoneno;
		this.gender = gender;
	}


	public Integer getUId() {
		return UId;
	}


	public void setUId(Integer UId) {
		this.UId = UId;
	}


	public String getName() {
		return name;
	}


	public void setName(String name) {
		this.name = name;
	}


	public String getEmail() {
		return email;
	}


	public void setEmail(String email) {
		this.email = email;
	}


	public String getPassword() {
		return password;
	}


	public void setPassword(String password) {
		this.password = password;
	}


	public String getDob() {
		return dob;
	}


	public void setDob(String dob) {
		this.dob = dob;
	}


	public Long getPhoneno() {
		return phoneno;
	}
	
	public void setPhoneno(Long phoneno) {
		this.phoneno = phoneno;
	}


	public String getGender() {
		return gender;
	}


	public void setGender(String gender) {
		this.gender = gender;
	}
	
	

}