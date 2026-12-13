

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>MADU warehous</title>
<style>
*{box-sizing:border-box;margin:0;padding:0;font-family:Arial,sans-serif}
body{background:#fff8fc;color:#29213b}
header{background:linear-gradient(120deg,#721de0,#f02d91);color:white;padding:22px 6%;display:flex;justify-content:space-between;align-items:center;flex-wrap:wrap;gap:15px}
.logo{font-size:27px;font-weight:bold}
nav a{color:white;text-decoration:none;margin:0 10px;font-weight:bold}
button{cursor:pointer;border:0}
.cart-btn{background:#ffcf32;color:#34204e;padding:12px 18px;border-radius:25px;font-weight:bold}
.hero{padding:75px 8%;background:linear-gradient(120deg,#f8d7ff,#ffe4cb,#fff2a8);display:flex;justify-content:space-between;align-items:center;flex-wrap:wrap;gap:25px}
.hero h1{font-size:45px;color:#7019c8;margin-bottom:15px}
.hero p{font-size:18px;margin-bottom:15px}
.hero-image{font-size:100px}
.shop-btn,.checkout{display:inline-block;background:#ed348e;color:white;padding:14px 25px;border-radius:30px;text-decoration:none;font-weight:bold;margin-top:15px}
section{padding:40px 6%;text-align:center}
h2{font-size:29px;color:#711bd2;margin-bottom:25px}
.category-list{display:flex;justify-content:center;flex-wrap:wrap;gap:15px}
.category{background:white;padding:20px 28px;border-radius:15px;box-shadow:0 3px 12px #ddd;font-weight:bold}
.category:hover{background:#f5e8ff}
.search{width:100%;max-width:450px;padding:14px;border:2px solid #dfc9f9;border-radius:25px;margin-bottom:30px;outline:none}
.product-grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(200px,1fr));gap:25px}
.product{background:white;border-radius:18px;padding:20px;box-shadow:0 4px 15px #e7d8ef}
.product-image{height:140px;border-radius:15px;display:flex;align-items:center;justify-content:center;font-size:75px;background:#f4e5ff;margin-bottom:15px}
.product h3{margin-bottom:10px}
.price{color:#ed348e;font-size:20px;font-weight:bold;margin:12px}
.add-btn{background:#751fda;color:white;padding:12px;width:100%;border-radius:25px;font-weight:bold}
.add-btn:hover{background:#ed348e}
#cart{background:#f1e7ff;text-align:left}
#cart h2{text-align:center}
.cart-item{background:white;padding:15px;border-radius:12px;margin-bottom:10px;display:flex;justify-content:space-between;align-items:center}
.remove-btn{background:#ff4e72;color:white;padding:9px 13px;border-radius:10px}
.total{font-size:24px;color:#711bd2;font-weight:bold;margin-top:20px}
footer{background:#27133e;color:white;padding:35px;text-align:center}
footer p{margin:10px;color:#d9c9ed}
@media(max-width:600px){
header{justify-content:center;text-align:center}
nav{width:100%}
.hero h1{font-size:34px}
.hero-image{font-size:70px}
}
</style>
</head>
<body>

<header>
<div class="logo">🛍️ MADU STORE</div>
<nav>
<a href="#home">Home</a>
<a href="#products">Products</a>
<a href="#categories">Categories</a>
<a href="#cart">Cart</a>
</nav>
<button class="cart-btn" onclick="goToCart()">🛒 Cart (<span id="cart-count">0</span>)</button>
</header>

<div class="hero" id="home">
<div>
<h1>Welcome to MADU fresh meat store!</h1>
<p>Discover amazing products at amazing prices.</p>
<p>✨ Quality Products. Happy Shopping. ✨</p>
<a href="#products" class="shop-btn">Shop Now →</a>
</div>
<div class="hero-image">🛍️🎁👗</div>
</div>

<section id="categories">
<h2>Shop By Category</h2>
<div class="category-list">
<button class="category" onclick="filterCategory('Fashion')">👕 Fashion</button>
<button class="category" onclick="filterCategory('Electronics')">📱 Electronics</button>
<button class="category" onclick="filterCategory('Beauty')">💄 Beauty</button>
<button class="category" onclick="filterCategory('Accessories')">👜 Accessories</button>
<button class="category" onclick="filterCategory('All')">🛍️ All Products</button>
</div>
</section>

<section id="products">
<h2>Our Products</h2>
<input class="search" id="search" placeholder="🔍 Search products..." oninput="searchProducts()">
<div class="product-grid" id="product-grid"></div>
</section>

<section id="cart">
<h2>🛒 Your Shopping Cart</h2>
<div id="cart-items"><p>Your cart is empty.</p></div>
<div class="total">Total: $<span id="total">0.00</span></div>
<button class="checkout" onclick="checkout()">Proceed to Checkout →</button>
</section>

<footer>
<h2 style="color:white">🛍️ MADU STORE</h2>
<p>Your happiness, our priority!</p>
<p>📧 Email: hello@madustore.com</p>
<p>© 2026 MADU STORE. All Rights Reserved.</p>
</footer>

<script>
const products=[
{name:"Classic T-Shirt",price:25,category:"Fashion",emoji:"👕"},
{name:"Running Sneakers",price:65,category:"Fashion",emoji:"👟"},
{name:"Smartphone",price:250,category:"Electronics",emoji:"📱"},
{name:"Wireless Headphones",price:55,category:"Electronics",emoji:"🎧"},
{name:"Beauty Makeup Kit",price:35,category:"Beauty",emoji:"💄"},
{name:"Skincare Set",price:45,category:"Beauty",emoji:"🧴"},
{name:"Fashion Handbag",price:75,category:"Accessories",emoji:"👜"},
{name:"Stylish Sunglasses",price:20,category:"Accessories",emoji:"🕶️"}
];

let cart=[];
let selectedCategory="All";

function displayProducts(list=products){
const grid=document.getElementById("product-grid");
grid.innerHTML="";
if(!list.length){
grid.innerHTML="<p>No products found.</p>";
return;
}
list.forEach(product=>{
let index=products.indexOf(product);
grid.innerHTML+=`
<div class="product">
<div class="product-image">${product.emoji}</div>
<h3>${product.name}</h3>
<p>${product.category}</p>
<div class="price">$${product.price.toFixed(2)}</div>
<button class="add-btn" onclick="addToCart(${index})">Add to Cart +</button>
</div>`;
});
}

function addToCart(index){
let product=products[index];
let existing=cart.find(item=>item.name===product.name);
if(existing){existing.quantity++;}
else{cart.push({...product,quantity:1});}
updateCart();
}

function updateCart(){
let container=document.getElementById("cart-items");
container.innerHTML="";
let total=0,count=0;
if(cart.length===0){
container.innerHTML="<p>Your cart is empty.</p>";
}
cart.forEach((item,index)=>{
total+=item.price*item.quantity;
count+=item.quantity;
container.innerHTML+=`
<div class="cart-item">
<div>
<strong>${item.emoji} ${item.name}</strong>
<p>$${item.price.toFixed(2)} × ${item.quantity}</p>
</div>
<button class="remove-btn" onclick="removeItem(${index})">Remove</button>
</div>`;
});
document.getElementById("total").textContent=total.toFixed(2);
document.getElementById("cart-count").textContent=count;
}

function removeItem(index){
cart.splice(index,1);
updateCart();
}

function searchProducts(){
let query=document.getElementById("search").value.toLowerCase();
let filtered=products.filter(product=>
product.name.toLowerCase().includes(query)&&
(selectedCategory==="All"||product.category===selectedCategory)
);
displayProducts(filtered);
}

function filterCategory(category){
selectedCategory=category;
searchProducts();
document.getElementById("products").scrollIntoView({behavior:"smooth"});
}

function goToCart(){
document.getElementById("cart").scrollIntoView({behavior:"smooth"});
}

function checkout(){
if(cart.length===0){
alert("Your shopping cart is empty!");
return;
}
let total=cart.reduce((sum,item)=>sum+item.price*item.quantity,0);
if(confirm("Your total is $"+total.toFixed(2)+". Place demo order?")){
alert("Thank you for shopping at MADU STORE! 🎉");
cart=[];
updateCart();
}
}

displayProducts();
updateCart();
</script>
</body>
</html>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>MADU STORE - Online Shopping</title>

<style>
*{box-sizing:border-box;margin:0;padding:0;font-family:Arial,sans-serif}
body{background:#fff8fc;color:#29213b}
header{background:linear-gradient(120deg,#721de0,#f02d91);color:white;padding:20px 6%;display:flex;justify-content:space-between;align-items:center;flex-wrap:wrap;gap:15px}
.logo{font-size:27px;font-weight:bold}
nav a{color:white;text-decoration:none;margin:0 10px;font-weight:bold}
button{cursor:pointer;border:none}
.cart-btn{background:#ffcf32;color:#34204e;padding:12px 18px;border-radius:25px;font-weight:bold}
.hero{padding:75px 8%;background:linear-gradient(120deg,#f8d7ff,#ffe4cb,#fff2a8);display:flex;justify-content:space-between;align-items:center;flex-wrap:wrap;gap:25px}
.hero h1{font-size:45px;color:#7019c8;margin-bottom:15px}
.hero p{font-size:18px;margin-bottom:15px}
.hero img{width:280px;max-width:100%;border-radius:25px;object-fit:cover}
.shop-btn{display:inline-block;background:#ed348e;color:white;padding:14px 25px;border-radius:30px;text-decoration:none;font-weight:bold;margin-top:15px}
section{padding:40px 6%;text-align:center}
h2{font-size:29px;color:#711bd2;margin-bottom:25px}
.category-list{display:flex;justify-content:center;flex-wrap:wrap;gap:15px}
.category{background:white;padding:18px 25px;border-radius:15px;box-shadow:0 3px 12px #ddd;font-weight:bold}
.category:hover{background:#f5e8ff;color:#ed348e}
.search{width:100%;max-width:450px;padding:14px;border:2px solid #dfc9f9;border-radius:25px;margin-bottom:30px;outline:none}
.product-grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(210px,1fr));gap:25px}
.product{background:white;border-radius:18px;padding:15px;box-shadow:0 4px 15px #e7d8ef;transition:.3s;text-align:left}
.product:hover{transform:translateY(-6px)}
.product-image{height:220px;width:100%;border-radius:14px;object-fit:cover;background:#f4e5ff}
.product h3{margin:13px 0 7px;font-size:17px}
.product small{color:#888}
.price{color:#ed348e;font-size:21px;font-weight:bold;margin:12px 0}
.add-btn{background:#751fda;color:white;padding:12px;width:100%;border-radius:25px;font-weight:bold}
.add-btn:hover{background:#ed348e}
.badge{display:inline-block;background:#ffe3ef;color:#e52a82;padding:5px 10px;border-radius:15px;font-size:11px;font-weight:bold;margin-top:8px}
#cart{background:#f1e7ff;text-align:left}
#cart h2{text-align:center}
.cart-item{background:white;padding:15px;border-radius:12px;margin-bottom:10px;display:flex;justify-content:space-between;align-items:center;gap:10px}
.remove-btn{background:#ff4e72;color:white;padding:9px 13px;border-radius:10px}
.total{font-size:24px;color:#711bd2;font-weight:bold;margin-top:20px}
.checkout{background:#ed348e;color:white;padding:14px 25px;border-radius:30px;font-weight:bold;margin-top:20px}
#checkout-form{display:none;background:white;padding:20px;border-radius:15px;margin-top:20px;max-width:450px}
#checkout-form input{width:100%;padding:12px;margin:8px 0;border:1px solid #ddd;border-radius:8px}
footer{background:#27133e;color:white;padding:35px;text-align:center}
footer p{margin:10px;color:#d9c9ed}
@media(max-width:600px){
header{justify-content:center;text-align:center}
nav{width:100%}
.hero h1{font-size:34px}
.hero img{width:100%}
}
</style>
</head>

<body>

<header>
<div class="logo">🛍️ MADU STORE</div>
<nav>
<a href="#home">Home</a>
<a href="#products">Products</a>
<a href="#categories">Categories</a>
<a href="#cart">Cart</a>
</nav>
<button class="cart-btn" onclick="goToCart()">
🛒 Cart (<span id="cart-count">0</span>)
</button>
</header>

<div class="hero" id="home">
<div>
<h1>Welcome to MADU STORE!</h1>
<p>Discover beautiful products at amazing prices.</p>
<p>✨ Quality Products. Great Style. Happy Shopping! ✨</p>
<a href="#products" class="shop-btn">Shop Now →</a>
</div>
<img src="https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=700" alt="Fashion retail store">
</div>

<section id="categories">
<h2>Shop By Category</h2>
<div class="category-list">
<button class="category" onclick="filterCategory('Fashion')">👕 Fashion</button>
<button class="category" onclick="filterCategory('Shoes')">👟 Shoes</button>
<button class="category" onclick="filterCategory('Electronics')">📱 Electronics</button>
<button class="category" onclick="filterCategory('Beauty')">💄 Beauty</button>
<button class="category" onclick="filterCategory('Accessories')">👜 Accessories</button>
<button class="category" onclick="filterCategory('All')">🛍️ All Products</button>
</div>
</section>

<section id="products">
<h2>✨ Our Merchandise Collection</h2>
<p style="margin-bottom:20px;color:#888">
Discover your favorite products at MADU STORE.
</p>
<input class="search" id="search" placeholder="🔍 Search merchandise..." oninput="searchProducts()">
<div class="product-grid" id="product-grid"></div>
</section>

<section id="cart">
<h2>🛒 Your Shopping Cart</h2>
<div id="cart-items"><p>Your cart is empty.</p></div>
<div class="total">Total: $<span id="total">0.00</span></div>
<button class="checkout" onclick="showCheckout()">Proceed to Checkout →</button>

<div id="checkout-form">
<h3>Customer Information</h3>
<form onsubmit="placeOrder(event)">
<input id="customer-name" placeholder="Full Name" required>
<input id="customer-email" type="email" placeholder="Email Address" required>
<input id="customer-address" placeholder="Delivery Address" required>
<button class="checkout" type="submit">Place Demo Order</button>
</form>
</div>
</section>

<footer>
<h2 style="color:white">🛍️ MADU STORE</h2>
<p>Your happiness, our priority!</p>
<p>📧 hello@madustore.com</p>
<p>© 2026 MADU STORE. All Rights Reserved.</p>
</footer>

<script>

const products=[
{name:"Classic White T-Shirt",price:25,category:"Fashion",image:"https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=500",badge:"BEST SELLER"},
{name:"Fashion Sneakers",price:65,category:"Shoes",image:"https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500",badge:"POPULAR"},
{name:"Stylish Handbag",price:75,category:"Accessories",image:"https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=500",badge:"NEW"},
{name:"Wireless Headphones",price:55,category:"Electronics",image:"https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=500",badge:"HOT DEAL"},
{name:"Luxury Wrist Watch",price:90,category:"Accessories",image:"https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=500",badge:"POPULAR"},
{name:"Beauty Skincare",price:45,category:"Beauty",image:"https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?w=500",badge:"NEW"},
{name:"Fashion Sunglasses",price:30,category:"Accessories",image:"https://images.unsplash.com/photo-1511499767150-a48a237f0083?w=500",badge:"TRENDING"},
{name:"Modern Smartphone",price:250,category:"Electronics",image:"https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=500",badge:"POPULAR"},
{name:"Running Shoes",price:80,category:"Shoes",image:"https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500",badge:"BEST SELLER"},
{name:"Women's Fashion",price:60,category:"Fashion",image:"https://images.unsplash.com/photo-1483985988355-763728e1935b?w=500",badge:"NEW"},
{name:"Makeup Collection",price:40,category:"Beauty",image:"https://images.unsplash.com/photo-1596462502278-27bfdc403348?w=500",badge:"POPULAR"},
{name:"Travel Backpack",price:50,category:"Accessories",image:"https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500",badge:"HOT DEAL"}
];

let cart=[];
let selectedCategory="All";

function displayProducts(list=products){
const grid=document.getElementById("product-grid");
grid.innerHTML="";

if(list.length===0){
grid.innerHTML="<p>No products found.</p>";
return;
}

list.forEach(product=>{
let index=products.indexOf(product);
grid.innerHTML+=`
<div class="product">
<img class="product-image" src="${product.image}" alt="${product.name}" loading="lazy" onerror="this.style.display='none'">
<span class="badge">${product.badge}</span>
<h3>${product.name}</h3>
<small>${product.category}</small>
<div class="price">$${product.price.toFixed(2)}</div>
<button class="add-btn" onclick="addToCart(${index})">🛒 Add to Cart</button>
</div>`;
});
}

function addToCart(index){
const product=products[index];
let existing=cart.find(item=>item.name===product.name);
if(existing){existing.quantity++;}
else{cart.push({...product,quantity:1});}
updateCart();
alert(product.name+" added to your cart!");
}

function updateCart(){
const container=document.getElementById("cart-items");
container.innerHTML="";
let total=0,count=0;

if(cart.length===0){
container.innerHTML="<p>Your cart is empty.</p>";
}

cart.forEach((item,index)=>{
total+=item.price*item.quantity;
count+=item.quantity;
container.innerHTML+=`
<div class="cart-item">
<div>
<strong>${item.name}</strong>
<p>$${item.price.toFixed(2)} × ${item.quantity}</p>
</div>
<button class="remove-btn" onclick="removeItem(${index})">Remove</button>
</div>`;
});

document.getElementById("total").textContent=total.toFixed(2);
document.getElementById("cart-count").textContent=count;
}

function removeItem(index){
cart.splice(index,1);
updateCart();
}

function searchProducts(){
let query=document.getElementById("search").value.toLowerCase();
let filtered=products.filter(product=>
product.name.toLowerCase().includes(query)&&
(selectedCategory==="All"||product.category===selectedCategory)
);
displayProducts(filtered);
}

function filterCategory(category){
selectedCategory=category;
searchProducts();
document.getElementById("products").scrollIntoView({behavior:"smooth"});
}

function goToCart(){
document.getElementById("cart").scrollIntoView({behavior:"smooth"});
}

function showCheckout(){
if(cart.length===0){
alert("Your shopping cart is empty!");
return;
}
document.getElementById("checkout-form").style.display="block";
}

function placeOrder(event){
event.preventDefault();
let name=document.getElementById("customer-name").value;
let total=cart.reduce((sum,item)=>sum+item.price*item.quantity,0);

alert("Thank you "+name+"!\nYour MADU STORE demo order has been placed.\nTotal: $"+total.toFixed(2));

cart=[];
updateCart();
document.getElementById("checkout-form").style.display="none";
event.target.reset();
}

displayProducts();
updateCart();

</script>
</body>
</html>
