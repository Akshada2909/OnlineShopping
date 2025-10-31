<%@ page import="com.model.Product" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.model.DAO" %>
<%@ page import="java.time.LocalDateTime" %>
<%@ page import="java.time.format.DateTimeFormatter" %>
<%@ page import="java.util.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true"%>

<%
    // 1️⃣ Login check
    String email = (String) session.getAttribute("email");
    if (email == null) {
        response.sendRedirect("Login.jsp?msg=pleaseLogin");
        return;
    }

    // 2️⃣ Fetch form data
    String productId = request.getParameter("productId");
    //String productName = request.getParameter("productName");
    String price = request.getParameter("price");
    String quantity = request.getParameter("quantity");
    String address = request.getParameter("address");
    String mobile = request.getParameter("mobile");

    boolean missingInfo = productId==null  || price==null || quantity==null || address==null || mobile==null;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Confirm Order - SmartCart</title>
<style>
    body { font-family:'Segoe UI',sans-serif; background:#f2f2f2; padding:30px; }
    .container { max-width:500px; margin: auto; background:white; padding:30px; border-radius:12px; box-shadow:0 6px 20px rgba(0,0,0,0.15); }
    h2 { text-align:center; margin-bottom:25px; color:#4f46e5; }
    label { display:block; margin-bottom:6px; font-weight:600; }
    input, textarea { width:100%; padding:10px; margin-bottom:15px; border:1px solid #ccc; border-radius:6px; font-size:15px; box-sizing:border-box; }
    button { width:100%; padding:12px; background:#22c55e; color:white; border:none; border-radius:8px; font-size:16px; cursor:pointer; transition:0.3s; }
    button:hover { background:#16a34a; }
    .error { color:red; text-align:center; margin-bottom:15px; }
</style>
</head>
<body>

<div class="container">
    <h2>Confirm Your Order 🛒</h2>

<%
if(missingInfo){
%>
    <p class="error">Missing required order information! Please go back and try again.</p>
<%
} else {
%>
    <form method="post">
        <input type="hidden" name="productId" value="<%= productId %>">
        <%-- <input type="hidden" name="productName" value="<%= productName %>">--%>
        <input type="hidden" name="price" value="<%= price %>">

        <label>Quantity</label>
        <input type="number" name="quantity" value="<%= quantity %>" min="1" required>

        <label>Delivery Address</label>
        <textarea name="address" rows="3" required><%= address %></textarea>

        <label>Mobile Number</label>
        <input type="text" name="mobile" value="<%= mobile %>" pattern="[0-9]{10}" required>

        <button type="submit">Confirm Order ✅</button>
    </form>
<%
    // If form submitted
    if(request.getMethod().equalsIgnoreCase("POST")){
        try{
            LocalDateTime now = LocalDateTime.now();
            DateTimeFormatter format = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
            String orderDate = now.format(format);

            DAO dao = new DAO();
            Connection con = dao.getcon();
            String sql = "INSERT INTO orders (user_email, product_id, price, quantity, address, mobile, order_date) VALUES (?,?,?,?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, productId);
            //ps.setString(3, productName);
            ps.setString(3, price);
            ps.setString(4, quantity);
            ps.setString(5, address);
            ps.setString(6, mobile);
            ps.setString(7, orderDate);

            int result = ps.executeUpdate();

            if(result > 0){
                List<Product> cart = (List<Product>) session.getAttribute("cart");
                if(cart != null){
                    cart.removeIf(p -> p.getId() == Integer.parseInt(productId));
                    session.setAttribute("cart", cart);
                }
%>
                <p style="text-align:center; color:green; font-weight:600; margin-top:15px;">
                    Order Confirmed! ✅ <a href="Categories.jsp">Continue Shopping</a>
                </p>
                
<%
                response.sendRedirect("OrderSummary.jsp?productId=" + productId + "&quantity=" + quantity);
            } else {
%>
                <p class="error">Failed to place order. Please try again.</p>
<%
            }
            ps.close();
            con.close();
        } catch(Exception e){
%>
            <p class="error">Error: <%= e.getMessage() %></p>
<%
        }
    }
}
%>

</div>
</body>
</html>
