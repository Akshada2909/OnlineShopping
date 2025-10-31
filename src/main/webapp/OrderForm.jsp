




<%@ page import="com.model.ProductDAO, com.model.Product" %>
<%@ page import="java.util.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" session="true" %>

<%
    // Check login
    String email = (String) session.getAttribute("email");
    if(email == null){
        // Not logged in → redirect to login with redirect back to this page
        String redirectURL = "OrderForm.jsp?productId=" + request.getParameter("productId");
        response.sendRedirect("Login.jsp?redirect=" + redirectURL);
        return;
    }

    // Get product details
    String pid = request.getParameter("productId");
    Product product = null;
    if(pid != null){
        int productId = Integer.parseInt(pid);
        ProductDAO dao = new ProductDAO();
        product = dao.getProductById(productId);
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Buy Now - Order Form</title>
<style>
    body {
        font-family: 'Segoe UI', sans-serif;
        background: linear-gradient(135deg, #e0e7ff, #eef2ff);
        margin: 0;
        padding: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 100vh;
    }

    .container {
        width: 420px;
        background: #fff;
        padding: 30px;
        border-radius: 16px;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
        animation: fadeIn 0.6s ease-in-out;
    }

    h2 {
        text-align: center;
        color: #4f46e5;
        margin-bottom: 20px;
        font-size: 28px;
    }

    p {
        font-size: 16px;
        color: #333;
        margin: 8px 0;
    }

    label {
        font-weight: 600;
        color: #555;
        display: block;
        margin-top: 10px;
    }

    input, textarea {
        width: 100%;
        padding: 10px 12px;
        margin-top: 6px;
        border-radius: 10px;
        border: 1.5px solid #c7d2fe;
        outline: none;
        font-size: 15px;
        transition: border-color 0.3s ease;
    }

    input:focus, textarea:focus {
        border-color: #4f46e5;
        box-shadow: 0 0 5px rgba(79, 70, 229, 0.3);
    }

    textarea {
        resize: none;
        height: 80px;
    }

    button {
        width: 100%;
        padding: 12px;
        background: linear-gradient(90deg, #4f46e5, #6366f1);
        color: #fff;
        border: none;
        border-radius: 10px;
        cursor: pointer;
        font-size: 17px;
        font-weight: 600;
        margin-top: 20px;
        transition: all 0.3s ease;
    }

    button:hover {
        background: linear-gradient(90deg, #4338ca, #4f46e5);
        transform: translateY(-2px);
        box-shadow: 0 5px 12px rgba(79, 70, 229, 0.3);
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>
<body>

<div class="container">
    <h2>Buy Now 🛍️</h2>
    <% if(product != null){ %>
        <p><b>Product:</b> <%= product.getName() %></p>
        <p><b>Price:</b> ₹<%= product.getPrice() %></p>
 
        <form action="ConfirmOrderAction.jsp" method="post">
            <input type="hidden" name="productId" value="<%= product.getId() %>">
            <%-- <input type="hidden" name="productName" value="<%= product.getName() %>">--%>
            <input type="hidden" name="price" value="<%= product.getPrice() %>">
            
            <label>Quantity:</label>
            <input type="number" name="quantity" min="1" value="1" required>

            <label>Address:</label>
            <textarea name="address" placeholder="Enter your address" required></textarea>

            <label>Mobile No:</label>
            <input type="text" name="mobile" placeholder="Enter mobile number" pattern="[0-9]{10}" required>

            <button type="submit">Confirm Order ✅</button>
        </form>
      
    <% } else { %>
        <p>Product not found!</p>
    <% } %>
</div>

</body>
</html>
