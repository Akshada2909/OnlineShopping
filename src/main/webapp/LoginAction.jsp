<%@page import="java.util.List"%>
<%@page import="com.model.DAO"%>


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

String email=request.getParameter("email");
String password=request.getParameter("password");

DAO ss=new DAO();
List li=ss.validate();


if(li.contains(email)  && li.contains(password)){
	
	session.setAttribute("email", email);
	session.setAttribute("password", password);
	
	//RequestDispatcher rd=request.getRequestDispatcher("FetchAction.jsp");
	//rd.forward(request, response);
	
	response.sendRedirect("Login.jsp?msg=valid");
	
}else{
	response.sendRedirect("Login.jsp?msg=invalid");
}




%>

</body>
</html>