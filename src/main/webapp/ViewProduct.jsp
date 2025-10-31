


<%@ page import="com.model.*" %>
<%@ page import="java.util.*" %>
<%@ page session="true" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    ProductDAO dao = new ProductDAO();
    Product p = dao.getProductById(id);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta charset="UTF-8">

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<title><%= p.getName() %></title>
<style>
    body { font-family:'Segoe UI',sans-serif; background:#f7f8fc; padding:20px; }
    .product-box { width:70%; margin:40px auto; display:flex; gap:30px; }
    img { width:350px; height:450px; object-fit:cover; border-radius:15px; }
    .details { flex:1; }
    .details h1 { font-size:28px; margin-bottom:15px; }
    .price { font-size:26px; font-weight:bold; color:#4f46e5; margin-bottom:15px; }
    .add-cart-btn { margin-top:15px; padding:12px 20px; background:#e63946; color:#fff; border:none; border-radius:10px; cursor:pointer; font-size:16px; }
    .add-cart-btn:hover { background:#b02a37; }
    .login-msg { color:#e63946; font-size:18px; }
    .back-btn { display:inline-block; margin-bottom:20px; background:#444; color:#fff; padding:8px 15px; border-radius:8px; text-decoration:none; }
    .back-btn:hover { background:#000; }
</style>
</head>
<body>


<a href="Categories.jsp" class="back-btn">⬅ Back to Products</a>


<div class="product-box">
    <img src="<%= p.getImage() %>">
    <div class="details">
        <h1><%= p.getName() %></h1>
        <p class="price">₹ <%= p.getPrice() %></p>
        <p><%= p.getDescription() %></p>

        
    </div>
</div>

</body>
</html>
