
<%@page import="com.model.DAO"%>
<%@page import="com.model.Data"%>


<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%
try
{
String uid=request.getParameter("uid");
Integer UId=Integer.parseInt(uid);
String name=request.getParameter("name");
String email=request.getParameter("email");
String password=request.getParameter("password");
String dob=request.getParameter("dob");
String phno=request.getParameter("phno");
Long phoneno=Long.parseLong(phno);
String gender=request.getParameter("gender");


Data d=new Data();
d.setUId(UId);
d.setName(name);
d.setEmail(email);
d.setPassword(password);
d.setDob(dob);
d.setPhoneno(phoneno);
d.setGender(gender);

/*
out.println(Fisrt_Name);
out.println(Last_Name);
out.println(Email);
out.println(Password);
//out.println(Mobile_No);
out.println(Gender);
out.println(DOB);
*/
DAO ss=new DAO();

int res=ss.signUp(d);
    
    
if(res>0){
	response.sendRedirect("SignUp.jsp?msg=valid");
}else{
	response.sendRedirect("SignUp.jsp?msg=invalid");
}


}catch(Exception e){
     
	response.sendRedirect("SignUp.jsp?msg=invalid");
	e.printStackTrace();
}


%>

</body>
</html>



 