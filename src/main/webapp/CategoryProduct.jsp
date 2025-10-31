


<%@ page import="com.model.*, java.util.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" session="true" %>

<%
    String category = request.getParameter("cat");
    if(category == null || category.trim().isEmpty()) category = "Products";

    ProductDAO dao = new ProductDAO();
    List<Product> products = dao.getProductsByCategory(category);

    String username = (String) session.getAttribute("email");
    List<Product> cart = (List<Product>) session.getAttribute("cart");
    if(cart == null) cart = new ArrayList<>();

    String pid = request.getParameter("productId");
    String msg = "";
    if(pid != null){
        if(username != null){
            int productId = Integer.parseInt(pid);
            Product p = dao.getProductById(productId);
            if(p != null){
                cart.add(p);
                session.setAttribute("cart", cart);
                msg = "Product added to cart ✅";
            }
        } else {
            msg = "Please login or register to add products to cart.";
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title><%= category %> - SmartCart</title>
<style>
    /* 🌈 Background and Layout */
    body {
        font-family: 'Segoe UI', sans-serif;
        background: linear-gradient(135deg, #cfe9ff, #a5b4fc, #d8b4fe);
        min-height: 100vh;
        padding: 30px 20px;
        color: #333;
        background-attachment: fixed;
        background-repeat: no-repeat;
    }

    h2 {
        text-align: center;
        margin-bottom: 30px;
        font-size: 36px;
        font-weight: 700;
        color: #1e3a8a;
        text-shadow: 1px 1px 6px rgba(0,0,0,0.2);
    }

    /* 🔙 Back Button */
    .back-btn {
        display: inline-block;
        background: linear-gradient(135deg, #3b82f6, #1e40af);
        color: #fff;
        padding: 10px 18px;
        border-radius: 10px;
        text-decoration: none;
        margin-bottom: 20px;
        font-size: 15px;
        font-weight: 600;
        transition: 0.3s ease;
        box-shadow: 0 4px 10px rgba(0,0,0,0.25);
    }
    .back-btn:hover {
        background: linear-gradient(135deg, #2563eb, #1d4ed8);
        transform: translateY(-2px);
        box-shadow: 0 6px 18px rgba(0,0,0,0.3);
    }

    /* 🛍️ Product Grid */
    .products-container {
        width: 90%;
        margin: 0 auto;
        display: grid;
        grid-template-columns: repeat(3, 1fr);
        gap: 30px;
    }

    /* 🧺 Product Card */
    .product-card {
        background: #ffffff;
        border-radius: 16px;
        padding: 18px;
        text-align: center;
        box-shadow: 0 6px 15px rgba(0,0,0,0.12);
        transition: all 0.3s ease-in-out;
    }
    .product-card:hover {
        transform: translateY(-6px);
        box-shadow: 0 10px 25px rgba(0,0,0,0.25);
    }

    .product-card img {
        width: 210px;
        height: 230px;
        border-radius: 14px;
        object-fit: cover;
        margin-bottom: 12px;
        box-shadow: 0 5px 12px rgba(0,0,0,0.15);
        transition: transform 0.3s ease;
    }
    .product-card:hover img {
        transform: scale(1.05);
    }

    .product-card h3 {
        font-size: 20px;
        color: #1e293b;
        margin-bottom: 8px;
    }

    .product-card p.price {
        font-size: 18px;
        font-weight: 600;
        color: #2563eb;
        margin-bottom: 12px;
    }

    /* 🔘 Buttons */
    .add-cart {
        padding: 10px 15px;
        background: linear-gradient(135deg, #4f46e5, #6366f1);
        color: #fff;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        width: 100%;
        font-size: 15px;
        font-weight: 600;
        transition: 0.3s ease;
        box-shadow: 0 4px 10px rgba(0,0,0,0.2);
    }
    .add-cart:hover {
        background: linear-gradient(135deg, #3730a3, #4338ca);
        transform: translateY(-2px);
        box-shadow: 0 6px 18px rgba(0,0,0,0.3);
    }

    .go-cart-btn {
        display: inline-block;
        background: linear-gradient(135deg, #16a34a, #22c55e);
        color: #fff;
        padding: 12px 25px;
        border-radius: 8px;
        text-decoration: none;
        font-size: 17px;
        font-weight: 600;
        transition: 0.3s ease;
        box-shadow: 0 4px 10px rgba(0,0,0,0.25);
    }
    .go-cart-btn:hover {
        background: linear-gradient(135deg, #15803d, #16a34a);
        transform: translateY(-2px);
    }

    .msg {
        text-align: center;
        margin-bottom: 25px;
        font-size: 16px;
        font-weight: 600;
        color: #16a34a;
    }
    .msg.error {
        color: #dc2626;
    }

    /* 💳 Buy Now & Login Buttons */
    a, button {
        transition: all 0.3s ease;
    }

    a[href*="ViewProduct.jsp"] {
        background: linear-gradient(135deg, #3b82f6, #1e40af);
        display: block;
        margin-bottom: 10px;
        color: #fff;
        padding: 8px 14px;
        border-radius: 8px;
        text-decoration: none;
        font-size: 15px;
        font-weight: 500;
        box-shadow: 0 4px 8px rgba(0,0,0,0.15);
    }
    a[href*="ViewProduct.jsp"]:hover {
        background: linear-gradient(135deg, #2563eb, #1d4ed8);
        transform: translateY(-2px);
    }

    button[type="submit"][style*="f59e0b"] {
        background: linear-gradient(135deg, #f59e0b, #fbbf24) !important;
        font-weight: 600;
        transition: all 0.3s ease;
    }
    button[type="submit"][style*="f59e0b"]:hover {
        background: linear-gradient(135deg, #d97706, #f59e0b) !important;
        transform: translateY(-2px);
    }

    a[href*="Login.jsp"][style*="f87171"] {
        background: linear-gradient(135deg, #ef4444, #f87171) !important;
        font-weight: 600;
    }
    a[href*="Login.jsp"][style*="f87171"]:hover {
        background: linear-gradient(135deg, #dc2626, #ef4444) !important;
        transform: translateY(-2px);
    }

    /* Responsive */
    @media (max-width: 1100px) {
        .products-container {
            grid-template-columns: repeat(2, 1fr);
        }
    }
    @media (max-width: 700px) {
        .products-container {
            grid-template-columns: repeat(1, 1fr);
        }
    }
</style>
</head>
<body>

<a href="Categories.jsp" class="back-btn">⬅ Back to Categories</a>
<h2><%= category %> Products</h2>

<% if(!msg.isEmpty()){ %>
    <p class="msg <%= (username==null) ? "error" : "" %>">
        <%= msg %>
        <% if(username==null){ %>
            <a href="Login.jsp">Login</a> / <a href="SignUp.jsp">Register</a>
        <% } %>
    </p>
<% } %>

<%
    if(msg.equals("Product added to cart ✅")){
%>
    <div style="text-align:center; margin-top:40px;">
        <a href="Cart.jsp" class="go-cart-btn">🛒 Go to Cart</a>
    </div>
<%
    } else {
%>

<div class="products-container">
<%
    if(products == null || products.isEmpty()){
%>
    <p style="grid-column:1/-1; text-align:center; font-size:18px;">
        No products available in this category.
    </p>
<%
    } else {
        for(Product p : products){
%>
    <div class="product-card">
        <img src="<%= p.getImage() %>" alt="<%= p.getName() %>">
        <h3><%= p.getName() %></h3>
        <p class="price">₹ <%= String.format("%.2f", p.getPrice()) %></p>

        <a href="ViewProduct.jsp?id=<%= p.getId() %>">View Details 👀</a>

        <form method="get">
            <input type="hidden" name="cat" value="<%= category %>">
            <input type="hidden" name="productId" value="<%= p.getId() %>">
            <button class="add-cart">Add to Cart 🛒</button>
        </form>

        <% if(username != null) { %>
            <form action="OrderForm.jsp" method="get">
                <input type="hidden" name="productId" value="<%= p.getId() %>">
                <input type="hidden" name="price" value="<%= p.getPrice() %>">
                <button type="submit"
                    style="margin-top:5px; background:#f59e0b; color:white; border:none;
                           padding:8px 14px; border-radius:8px; cursor:pointer;">
                    Buy Now ⚡
                </button>
            </form>
        <% } else { %>
            <a href="Login.jsp"
               style="display:block; background:#f87171; color:white;
                      padding:8px 14px; border-radius:8px; text-decoration:none; margin-top:5px;">
                Login/Register to Buy Now 🔐
            </a>
        <% } %>
    </div>
<%
        }
    }
%>
</div>
<%
    }
%>

</body>
</html>
