

<%@ page import="com.model.*" %>
<%@ page import="java.util.*" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<title>Shop by Category - SmartCart</title>
<style>
    body {
        margin: 0;
        font-family: 'Segoe UI', sans-serif;
        background-color: #e6f0ff; /* soft sky-blue background */
        min-height: 100vh;
        display: flex;
        flex-direction: column;
        align-items: center;
        color: #333;
    }

    h2 {
        text-align: center;
        margin-top: 30px;
        font-size: 36px;
        font-weight: 700;
        color: #1e3a8a;
        text-shadow: 1px 1px 6px rgba(0,0,0,0.15);
    }

    form {
        text-align: center;
        margin: 25px auto;
    }

    input[type="text"] {
        width: 270px;
        padding: 10px 14px;
        border-radius: 10px;
        border: 1px solid #ccc;
        font-size: 15px;
        outline: none;
        box-shadow: 0 3px 8px rgba(0,0,0,0.1);
    }

    input[type="text"]:focus {
        border-color: #2563eb;
        box-shadow: 0 0 8px rgba(37,99,235,0.4);
    }

    button {
        padding: 10px 22px;
        background: #2563eb;
        color: white;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        font-weight: 600;
        margin-left: 8px;
        transition: all 0.3s ease;
        box-shadow: 0 4px 10px rgba(0,0,0,0.2);
    }

    button:hover {
        background: #1e40af;
        transform: translateY(-2px);
        box-shadow: 0 6px 15px rgba(0,0,0,0.25);
    }

    /* ✅ 6 product cards in one row */
    .category-container {
        width: 95%;
        margin: 20px auto 50px;
        display: grid;
        grid-template-columns: repeat(6, 1fr);
        gap: 20px;
        justify-items: center;
    }

    .cat-box {
        background: #ffffff;
        color: #333;
        padding: 15px;
        border-radius: 18px;
        text-align: center;
        font-weight: 600;
        font-size: 16px;
        cursor: pointer;
        transition: all 0.3s ease-in-out;
        width: 180px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.12);
    }

    .cat-box:hover {
        transform: translateY(-8px) scale(1.03);
        background: #2563eb;
        color: #fff;
        box-shadow: 0 10px 25px rgba(0,0,0,0.3);
    }

    .cat-img {
        width: 160px;
        height: 220px;
        border-radius: 14px;
        object-fit: cover;
        margin-bottom: 10px;
        display: block;
        margin-left: auto;
        margin-right: auto;
        box-shadow: 0 6px 12px rgba(0,0,0,0.15);
        transition: transform 0.3s ease;
    }

    .cat-box:hover .cat-img {
        transform: scale(1.07);
    }

    .back-btn {
        display: inline-block;
        background: #1e3a8a;
        color: #fff;
        padding: 10px 18px;
        border-radius: 10px;
        text-decoration: none;
        font-weight: 600;
        transition: all 0.3s ease;
        box-shadow: 0 4px 10px rgba(0,0,0,0.25);
        margin-bottom: 30px;
    }

    .back-btn:hover {
        background: #3b82f6;
        transform: translateY(-3px);
        box-shadow: 0 6px 18px rgba(0,0,0,0.3);
    }

    /* Responsive for smaller screens */
    @media (max-width: 1200px) {
        .category-container {
            grid-template-columns: repeat(4, 1fr);
        }
    }

    @media (max-width: 800px) {
        .category-container {
            grid-template-columns: repeat(2, 1fr);
        }
    }

</style>
</head>
<body>

<h2>Shop by Category 🛍️</h2>

<form action="Categories.jsp" method="get">
    <input type="text" name="search" placeholder="Search Categories...">
    <button type="submit">Search</button>
</form>

<div class="category-container">

<%
String search = request.getParameter("search");
DAO dao = new DAO();
List<Category> categories;

if (search != null && !search.trim().isEmpty()) {
    categories = dao.searchCategories(search);
} else {
    categories = dao.getAllCategories();
}

for(Category c : categories) {
%>
    <div class="cat-box" onclick="go('<%= c.getName() %>')">
        <img src="<%= c.getImage() %>" class="cat-img">
        <%= c.getName() %>
    </div>
<%
}
%>

</div>

<a href="Home.jsp" class="back-btn">⬅ Back to Home</a>

<script>
function go(category){
    window.location.href = "CategoryProduct.jsp?cat=" + encodeURIComponent(category);
}
</script>

</body>
</html>











