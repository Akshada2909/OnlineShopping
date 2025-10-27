<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Categories - SmartCart</title>

<style>
    body {
        margin: 0;
        font-family: 'Segoe UI', sans-serif;
        background: #f7f8fc;
    }

    h2 {
        text-align: center;
        color: #333;
        margin-top: 30px;
        font-size: 32px;
        font-weight: 700;
    }

    .category-container {
        width: 90%;
        margin: 30px auto;
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
        gap: 22px;
    }

    .cat-box {
        background: #ffffff;
        padding: 10px;
        border-radius: 18px;
        text-align: center;
        font-weight: 600;
        font-size: 17px;
        cursor: pointer;
        transition: 0.3s ease-in-out;
        box-shadow: 0 4px 10px rgba(0,0,0,0.08);
    }

    .cat-box:hover {
        transform: translateY(-6px);
        background: #4f46e5;
        color: #fff;
        box-shadow: 0 6px 18px rgba(0,0,0,0.25);
    }

    .cat-img {
        width: 100%;
        height: 220px;
        border-radius: 12px;
        object-fit: cover;
        margin-bottom: 10px;
    }
</style>

</head>
<body>

<h2>Shop by Category 🛍️</h2>

<div class="category-container">

    <div class="cat-box" onclick="go('Kurties')">
        <img src="prodimg/kurties.jpg" class="cat-img">
        Kurties & Dresses
    </div>

    <div class="cat-box" onclick="go('Sarees')">
        <img src="prodimg/sarees.jpg" class="cat-img">
        Sarees
    </div>

    <div class="cat-box" onclick="go('WesternWear')">
        <img src="prodimg/western.jpg" class="cat-img">
        Western Wear & T-Shirts
    </div>

    <div class="cat-box" onclick="go('Jewellery')">
        <img src="prodimg/jewellery.jpg" class="cat-img">
        Jewellery
    </div>

    <div class="cat-box" onclick="go('Footwear')">
        <img src="prodimg/footwear.jpg" class="cat-img">
        Footwear
    </div>

    <div class="cat-box" onclick="go('MenFashion')">
        <img src="prodimg/mens.jpg" class="cat-img">
        Men Fashion
    </div>

    <div class="cat-box" onclick="go('Kidstoys')">
        <img src="prodimg/kids.jpg" class="cat-img">
        Kids & Toys
    </div>

    <div class="cat-box" onclick="go('Watchesblutooth')">
        <img src="prodimg/watches.jpg" class="cat-img">
        Watches & Blutooth 
    </div>

    <div class="cat-box" onclick="go('HomeKitchen')">
        <img src="prodimg/kitchen.jpg" class="cat-img">
        Home & Kitchen
    </div>

    <div class="cat-box" onclick="go('SmartPhones')">
        <img src="prodimg/mobiles.jpg" class="cat-img">
        Smart Phones
    </div>

    <div class="cat-box" onclick="go('Beauty')">
        <img src="prodimg/beauty1.jpg" class="cat-img">
        Beauty
    </div>

    <div class="cat-box" onclick="go('Bags')">
        <img src="prodimg/bags1.jpg" class="cat-img">
        Bags & Accessories
    </div>

   

</div>

<script>
function go(category) {
    window.location.href = "CategoryProducts.jsp?cat=" + category;
}
</script>

</body>
</html>
