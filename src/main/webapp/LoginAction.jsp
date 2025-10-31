
<%@page import="java.util.List"%>
<%@page import="com.model.DAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    String email = request.getParameter("email");
    String password = request.getParameter("password");
    
    // Ye hidden field se aayega, jisme user pehle kaunsa page dekh raha tha
    String redirectPage = request.getParameter("redirect");

    DAO ss = new DAO();
    List li = ss.validate(); // tumhare DAO me email/password list

    if(li.contains(email) && li.contains(password)){
        session.setAttribute("email", email);
        session.setAttribute("password", password);

        // Agar redirect page available hai → uspe bhej do
        if(redirectPage != null && !redirectPage.isEmpty()){
            response.sendRedirect(redirectPage);
        } else {
            response.sendRedirect("Home.jsp"); // default page agar redirect nahi
        }
    } else {
        response.sendRedirect("Login.jsp?msg=invalid");
    }
%>
