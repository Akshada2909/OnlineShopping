

<%@ page import="java.util.*" %>
<%@ page import="com.model.Product" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<meta charset="UTF-8">
<title>Your Cart</title>
<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background: #f3f4f6;
    padding: 40px;
}
.container {
    background: #fff;
    padding: 20px;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    width: 80%;
    margin: auto;
}
h2 {
    text-align: center;
    color: #333;
}
table {
    width: 100%;
    border-collapse: collapse;
}
th, td {
    border: 1px solid #ddd;
    padding: 10px;
    text-align: center;
}
th {
    background: #4f46e5;
    color: white;
}
.buy-btn {
    background: #22c55e;
    color: white;
    border: none;
    padding: 8px 16px;
    border-radius: 6px;
    cursor: pointer;
}
.buy-btn:hover {
    background: #16a34a;
}
</style>
</head>
<body>
<div class="container">
    <h2>Your Cart 🛍️</h2>
    <%
        String msg = request.getParameter("msg");
        if ("added".equals(msg)) {
            out.println("<p style='color:green;text-align:center;'>Product added to cart successfully!</p>");
        }

        List<Product> cart = (List<Product>) session.getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            out.println("<p style='text-align:center;'>No items in your cart yet!</p>");
        } else {
    %>
    <table>
        <tr>
            <th>Product</th>
            <th>Price</th>
            <th>Action</th>
        </tr>
        <%
            for (Product p : cart) {
        %>
        <tr>
            <td><%= p.getName() %></td>
            <td>₹<%= p.getPrice() %></td>
            <td>
                <form action="OrderForm.jsp" method="post">
                    <input type="hidden" name="productId" value="<%= p.getId() %>">
                    <input type="hidden" name="productName" value="<%= p.getName() %>">
                    <input type="hidden" name="price" value="<%= p.getPrice() %>">
                    <button type="submit" class="buy-btn">Buy Now</button>
                </form>
            </td>
        </tr>
        <% } %>
    </table>
    <% } %>
</div>
</body>
</html>
