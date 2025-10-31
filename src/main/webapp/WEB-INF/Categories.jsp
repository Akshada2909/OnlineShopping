<%@ page import="com.model.*" %>
<%@ page import="java.util.*" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Shop by Category - SmartCart</title>
<style>
    body {
        margin:0;
        font-family: 'Segoe UI', sans-serif;
        background:#f7f8fc;
    }
    h2 {
        text-align:center;
        margin-top:30px;
        font-size:32px;
        font-weight:700;
    }
    .category-container {
        width:90%;
        margin:30px auto;
        display:grid;
        grid-template-columns:repeat(auto-fit, minmax(180px, 1fr));
        gap:22px;
    }
    .cat-box {
        background:#fff;
        padding:10px;
        border-radius:18px;
        text-align:center;
        font-weight:600;
        font-size:17px;
        cursor:pointer;
        transition:0.3s ease-in-out;
        box-shadow:0 4px 10px rgba(0,0,0,0.08);
    }
    .cat-box:hover {
        transform:translateY(-6px);
        background:#4f46e5;
        color:#fff;
        box-shadow:0 6px 18px rgba(0,0,0,0.25);
    }
    .cat-img {
        width:100%;
        height:220px;
        border-radius:12px;
        object-fit:cover;
        margin-bottom:10px;
    }
</style>
</head>
<body>

<h2>Shop by Category 🛍️ </h2>

<div class="category-container">

<%
    DAO dao = new DAO();
    List<Category> categories = dao.getCategories();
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

<script>
function go(category){
    window.location.href = "CategoryProducts.jsp?cat=" + encodeURIComponent(category);
}
</script>

</body>
</html>
