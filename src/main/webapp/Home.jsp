
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>SmartCart | Home</title>

<link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">

<style>
  * {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
  }

  body {
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #ff7e5f, #ff416c, #ffcc33);
    background-size: 300% 300%;
    animation: bgFlow 12s ease infinite;
    color: #fff;
  }

  @keyframes bgFlow {
    0% {background-position: 0% 50%;}
    50% {background-position: 100% 50%;}
    100% {background-position: 0% 50%;}
  }

  header {
    text-align: center;
    padding: 35px 0;
  }

  h1 {
    font-size: 48px;
    letter-spacing: 2px;
  }

  .tagline {
    font-size: 18px;
    opacity: 0.9;
    margin-top: 6px;
  }

  nav {
    background: rgba(0,0,0,0.25);
    display: flex;
    justify-content: center;
    gap: 35px;
    padding: 15px 0;
    backdrop-filter: blur(6px);
  }

  nav a {
    color: #fff;
    font-size: 18px;
    text-decoration: none;
    font-weight: 600;
    display: flex;
    align-items: center;
    gap: 6px;
    padding: 8px 18px;
    border-radius: 25px;
    transition: 0.3s ease-in-out;
  }

  nav a:hover {
    background: #fff;
    color: #ff416c;
    transform: scale(1.08);
  }

  /* Banner Slider */
  .slider {
    width: 100%;
    height: 420px;
    margin-top: 30px;
    overflow: hidden;
    border-radius: 20px;
    box-shadow: 0px 4px 30px rgba(0,0,0,0.3);
  }

  .slides {
    width: 500%;
    height: 100%;
    display: flex;
    animation: slide 15s infinite;
  }

  .slides img {
    width: 100%;
    height: 100%;
   
    object-fit: cover;
    object-position: center ;
  }

  @keyframes slide {
    0%, 20% {margin-left: 0;}
    25%, 40% {margin-left: -100%;}
    45%, 60% {margin-left: -200%;}
    65%, 80% {margin-left: -300%;}
    85%, 100% {margin-left: -400%;}
  }

  .content {
    text-align: center;
    padding: 45px 0;
    font-size: 26px;
    font-weight: 600;
  }
</style>
</head>

<body>

<header>
  <h1>🛍️ SmartCart</h1>
  <p class="tagline">Trendiest Deals, Happiest Shopping!</p>
</header>

<nav>
  <a href="Home.jsp"><span class="material-icons">home</span>Home</a>
  <a href="Categories.jsp"><span class="material-icons">shopping_bag</span>Categories</a>
  <a href="Cart.jsp"><span class="material-icons">shopping_cart</span>Cart</a>
  <a href="Login.jsp"><span class="material-icons">login</span>Login</a>
  <a href="SignUp.jsp"><span class="material-icons">person_add</span>Register</a>
</nav>

<div class="slider">
  <div class="slides">
    <img src="images/fashoin.jpg" alt="Fashion Sale">
    <img src="images/mobile.jpg" alt="Mobile Offers">
    <img src="images/watch.jpg" alt="Smart Watches Deal">
    <img src="images/home1.jpg" alt="Home Appliances">
    <img src="images/makup.jpg" alt="Makeup Products">
  </div>
</div>

<div class="content">
 ✨ Explore latest arrivals & exclusive offers… just for YOU! ✨
</div>
S
</body>
</html>







 