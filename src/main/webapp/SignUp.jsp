<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>SmartCart | Sign Up</title>

<link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">

<style>
    body {
        font-family: 'Segoe UI', sans-serif;
        background: linear-gradient(135deg, #ff7e5f, #ff416c, #ffcc33);
        background-size: 300% 300%;
        animation: bgFlow 12s ease infinite;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
        color: #fff;
    }

    @keyframes bgFlow {
        0% {background-position: 0% 50%;}
        50% {background-position: 100% 50%;}
        100% {background-position: 0% 50%;}
    }

    .form-box {
        width: 400px;
        background: rgba(255,255,255,0.15);
        padding: 35px;
        border-radius: 20px;
        backdrop-filter: blur(12px);
        box-shadow: 0 8px 25px rgba(0,0,0,0.3);
        text-align: center;
        animation: fadeIn 1s ease;
    }

    @keyframes fadeIn {
        from {opacity: 0; transform: translateY(20px);}
        to {opacity: 1; transform: translateY(0);}
    }

    h3 {
        font-size: 27px;
        margin-bottom: 22px;
        font-weight: bold;
    }

    label {
        display: block;
        text-align: left;
        font-size: 15px;
        margin: 10px 0 4px;
        font-weight: 500;
    }

    input {
        width: 100%;
        padding: 12px;
        border-radius: 10px;
        border: none;
        outline: none;
        font-size: 15px;
    }

    .gender-box {
        display: flex;
        justify-content: start;
        gap: 20px;
        margin-top: 10px;
    }

    .gender-box label {
        display: flex;
        align-items: center;
        gap: 8px;
        font-weight: 500;
    }

    button {
        width: 100%;
        background: #ff2e63;
        padding: 12px;
        border: none;
        border-radius: 25px;
        color: #fff;
        font-size: 18px;
        font-weight: bold;
        margin-top: 18px;
        cursor: pointer;
        transition: 0.3s ease-in-out;
    }

    button:hover {
        background: #ffcc33;
        color: #000;
        transform: scale(1.07);
    }

    .msg-success {
        color: #00ff00;
        margin-top: 10px;
        font-weight: bold;
    }

    .msg-error {
        color: #ff0000;
        margin-top: 10px;
        font-weight: bold;
    }
</style>

</head>
<body>

<div class="form-box">
    <h3><span class="material-icons">person_add</span> Create Account</h3>

    <form action="SignUpActionjsp.jsp" method="post">

        <label>User Id:</label>
        <input type="text" name="uid" required>

        <label>Full Name:</label>
        <input type="text" name="name" required>

        <label>Email:</label>
        <input type="email" name="email" required>

        <label>Password:</label>
        <input type="password" name="password" required>

        <label>Date of Birth:</label>
        <input type="date" name="dob" required>

        <label>Phone:</label>
        <input type="text" name="phno" required>

        <label>Gender:</label>
        <div class="gender-box">
            <label><input type="radio" name="gender" value="Male"> Male</label>
            <label><input type="radio" name="gender" value="Female"> Female</label>
        </div>

        <button type="submit">Register</button>
    </form>

    <%
        String msg = request.getParameter("msg");
        if("valid".equals(msg)){ %>
            <p class="msg-success">✅ Account Registered Successfully!</p>
    <% } 
        if("invalid".equals(msg)){ %>
            <p class="msg-error">❌ Registration Failed! Try Again.</p>
    <% } %>
    
    <a href="Home.jsp" class="back-btn">⬅ Back to Home</a>
</div>

</body>
</html>
