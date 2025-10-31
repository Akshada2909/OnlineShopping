
<%@ page import="java.sql.*" %>
<%@ page import="com.model.DAO" %>
<%@ page import="java.text.DecimalFormat" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    String email = (String) session.getAttribute("email");
    if (email == null) {
        response.sendRedirect("Login.jsp?msg=pleaseLogin");
        return;
    }

    String productId = request.getParameter("productId");
    String qtyParam = request.getParameter("quantity");

    int quantity = (qtyParam != null && !qtyParam.isEmpty()) ? Integer.parseInt(qtyParam) : 1;

    double total = 0;
    String productName = "";
    double price = 0;

    try {
        DAO dao = new DAO();
        Connection con = dao.getcon();

        String query = "SELECT product_name, price FROM products WHERE product_id=?";
        PreparedStatement ps = con.prepareStatement(query);
        ps.setString(1, productId);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            productName = rs.getString("product_name");
            price = rs.getDouble("price");
            total = price * quantity;
        }

        con.close();
    } catch (Exception e) {
        out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Order Summary</title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            background: linear-gradient(135deg, #d6eaff, #a9d6ff);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .summary-box {
            background: #ffffff;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
            width: 400px;
            text-align: center;
            transition: transform 0.3s ease;
        }

        .summary-box:hover {
            transform: scale(1.03);
        }

        h1 {
            color: #22a745; /* Green color */
            margin-bottom: 15px;
            font-size: 26px;
        }

        p {
            font-size: 15px;
            color: #444;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            font-size: 15px;
        }

        td {
            padding: 10px;
            border-bottom: 1px solid #eee;
            color: #333;
        }

        .total {
            font-weight: bold;
            color: #222;
            font-size: 16px;
        }

        .btn {
            display: inline-block;
            margin-top: 25px;
            background: #22a745; /* Green button */
            color: white;
            padding: 10px 22px;
            border-radius: 8px;
            text-decoration: none;
            transition: 0.3s ease;
            font-weight: 600;
        }

        .btn:hover {
            background: #198c38;
            box-shadow: 0 5px 10px rgba(0,0,0,0.2);
        }

        .emoji {
            font-size: 32px;
        }
    </style>
</head>
<body>

<div class="summary-box">
    <div class="emoji">🎉</div>
    <h1>✅ Order Placed Successfully!</h1>
    <p>Thank you, <b><%= email %></b>! Your order details are below:</p>

    <table>
        <tr><td>Product Name:</td><td><%= productName %></td></tr>
        <tr><td>Quantity:</td><td><%= quantity %></td></tr>
        <tr><td>Price per Item:</td><td>₹<%= price %></td></tr>
        <tr class="total"><td>Total Bill:</td><td>₹<%= new java.text.DecimalFormat("#.00").format(total) %></td></tr>
    </table>

    <a href="Home.jsp" class="btn">⬅ Back to Home</a>
</div>

</body>
</html>
