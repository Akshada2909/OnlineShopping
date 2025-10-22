<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<center>
		<h3>Welcome to SignUp Page</h3>
		<form action="SignUpActionjsp.jsp" method="post">
		
   <label>User Id:</label>
  <input type="text" name="uid" required><br><br>

  <label>Full Name:</label>
  <input type="text" name="name" required><br><br>

  <label>Email:</label>
  <input type="email" name="email" required><br><br>
  
  <label>Password:</label>
  <input type="password" name="password" required><br><br>
  
   <label>Date Of Birth:</label>
  <input type="date" name="dob" required><br><br>
  

  <label>Phone:</label>
  <input type="text" name="phno" required><br><br>
  
   <label>Gender:</label>
  <input type="radio" name="gender" value="Male"> Male 
  <input type="radio" name="gender" value="Female"> Female
   <br><br>
   
  <button type="submit">Register</button>
			
       </form>

<%
		String msg=request.getParameter("msg");
		if("valid".equals(msg)){
		%>
		<h1 style="color: green;">Account is Registerd Successfully</h1>
		<%}
		if("invalid".equals(msg)){
		%>
		<h1 style="color: red;">Something Went Wrong</h1>
		<%} 
%>

		
	</center>
</body>
</html>