<%@ page import="java.sql.*" %>
<%@ page import="com.model.DAO" %>
<%@ page import="com.model.Data" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login - Online Shopping</title>
    <style>
        body {
            margin: 0;
            padding: 0;
            height: 100vh;
            background: linear-gradient(135deg, #00c6ff, #0072ff);
            font-family: 'Segoe UI', sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .login-container {
            background: #ffffffee;
            padding: 35px 30px;
            width: 340px;
            border-radius: 15px;
            box-shadow: 0px 6px 20px rgba(0,0,0,0.3);
            text-align: center;
            animation: slideUp 0.8s ease;
        }

        @keyframes slideUp {
            from { transform: translateY(40px); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }

        h2 {
            color: #0048b1;
            margin-bottom: 20px;
        }

        .inputBox {
            position: relative;
            width: 100%;
            margin-bottom: 15px;
        }

        input {
            width: 100%;
            padding: 12px 40px 12px 12px;
            border: none;
            border-radius: 8px;
            background: #e9f3ff;
            font-size: 15px;
            box-sizing: border-box;
        }

        .icon {
            position: absolute;
            right: 12px;
            top: 14px;
            font-size: 18px;
            color: #0072ff;
        }

        input[type=submit] {
            background: #0072ff;
            color: white;
            cursor: pointer;
            font-weight: bold;
            transition: 0.3s;
            padding: 12px;
        }

        input[type=submit]:hover {
            background: #0056d6;
        }

        .msg {
            margin-top: 12px;
            font-size: 16px;
            font-weight: bold;
        }

        a {
            display: block;
            margin-top: 15px;
            color: #0048b1;
            font-size: 14px;
            text-decoration: none;
        }

        a:hover {
            text-decoration: underline;
        }

    </style>
</head>
<body>

<div class="login-container">
    <h2>Welcome Back</h2>

    <form method="post" action="LoginAction.jsp">
            <input type="hidden" name="redirect" value="<%= request.getHeader("Referer") %>">
            <input type="text" name="email" placeholder="Enter Email" required>
            <br><br>
            
            <input type="password" name="password" placeholder="Enter Password" required>
           <br><br>

        <input type="submit" value="Login">
    </form>

    <a href="SignUp.jsp">New User? Create Account</a>

    <%
        String msg=request.getParameter("msg");
        if("valid".equals(msg)) { %>
            <div class="msg" style="color:green;"> Login Successful</div>
    <% } else if("invalid".equals(msg)) { %>
            <div class="msg" style="color:red;"> Invalid Credentials</div>
    <% } %>
</div>

</body>
</html>
