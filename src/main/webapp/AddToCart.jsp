<%@ page import="java.util.*" %>
<%@ page import="com.model.Product" %>
<%@ page import="com.model.ProductDAO" %>

<%
    String email = (String) session.getAttribute("email");
    String productId = request.getParameter("productId");

    if (email == null) {
        // not logged in
        response.sendRedirect("Login.jsp?msg=pleaseLogin");
        return;
    }

    if (productId != null) {
        ProductDAO dao = new ProductDAO();
        Product p = dao.getProductById(Integer.parseInt(productId));

        if (p != null) {
            List<Product> cart = (List<Product>) session.getAttribute("cart");
            if (cart == null) cart = new ArrayList<>();

            cart.add(p);
            session.setAttribute("cart", cart);

            // redirect to cart page with success message
            response.sendRedirect("Cart.jsp?msg=added");
        } else {
            out.println("<h3 style='color:red;text-align:center;'>Invalid product!</h3>");
        }
    }
%>
