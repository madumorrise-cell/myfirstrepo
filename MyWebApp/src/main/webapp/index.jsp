
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Madu Finance | Digital Banking</title>
<style>
*{margin:0;padding:0;box-sizing:border-box}
body{font-family:Inter,'Segoe UI',sans-serif;background:#f4f5fc;color:#20213a}
.app{display:flex;min-height:100vh}
.sidebar{width:245px;background:#191735;color:white;padding:30px 20px;position:fixed;height:100vh}
.logo{font-size:25px;font-weight:800;margin-bottom:48px}
.logo span{color:#ffb34b}
.menu-title{color:#85839f;font-size:11px;margin:25px 12px 12px;letter-spacing:2px}
.nav a{display:block;padding:14px 15px;color:#aaa8c3;text-decoration:none;border-radius:12px;margin:6px 0;transition:.2s}
.nav a:hover,.nav a.active{background:linear-gradient(100deg,#7049ee,#a16af8);color:white}
.main{margin-left:245px;width:calc(100% - 245px);padding:30px 38px}
.top{display:flex;justify-content:space-between;align-items:center;margin-bottom:35px;gap:15px}
.top h1{font-size:27px}
.top p{color:#888;margin-top:7px}
.profile{display:flex;align-items:center;gap:12px}
.avatar{width:43px;height:43px;border-radius:50%;background:#ffb34b;display:grid;place-items:center;font-weight:bold;color:#392451}
.grid{display:grid;grid-template-columns:repeat(3,1fr);gap:20px}
.card{padding:25px;border-radius:20px;background:white;box-shadow:0 5px 25px #2221}
.balance{background:linear-gradient(130deg,#6846e9,#a46cf7);color:white}
.card small{opacity:.8}
.amount{font-size:29px;font-weight:800;margin:15px 0}
.trend{font-size:13px;color:#36b887}
.balance .trend{color:#d9ffd9}
.card-icon{font-size:25px;margin-bottom:15px}
.section{margin-top:30px}
.section-head{display:flex;justify-content:space-between;align-items:center;margin-bottom:18px}
.section-head a{color:#7049ee;text-decoration:none;font-size:13px}
.actions{display:grid;grid-template-columns:repeat(4,1fr);gap:16px}
.action{background:white;padding:22px 10px;text-align:center;border-radius:17px;cursor:pointer;box-shadow:0 4px 18px #2221;border:1px solid #eee;transition:.2s}
.action:hover{transform:translateY(-4px);border-color:#a16af8}
.action div{font-size:25px;margin-bottom:10px}
.action span{font-size:13px;font-weight:600}
.lower{display:grid;grid-template-columns:1.5fr 1fr;gap:20px;margin-top:30px}
.transactions{background:white;padding:23px;border-radius:20px;overflow:hidden}
.transaction{display:flex;align-items:center;justify-content:space-between;padding:17px 0;border-bottom:1px solid #eee;gap:10px}
.tx-icon{width:40px;height:40px;border-radius:12px;background:#eee9ff;display:grid;place-items:center}
.tx-info{flex:1;margin-left:12px}
.tx-info strong{font-size:13px}
.tx-info small{display:block;color:#999;margin-top:5px}
.positive{color:#22a879}
.negative{color:#e85a75}
.side-card{background:linear-gradient(135deg,#ff9c51,#ff6b85);color:white;padding:25px;border-radius:20px;min-height:180px}
.side-card h3{margin:15px 0}
.side-card button{background:white;border:0;padding:11px 18px;border-radius:10px;color:#ed795c;font-weight:bold;cursor:pointer}
.modal{display:none;position:fixed;inset:0;background:#17152c99;z-index:10;place-items:center;padding:20px}
.modal-box{background:white;padding:30px;border-radius:20px;width:100%;max-width:390px}
.modal-box h2{margin-bottom:20px}
.modal-box input{width:100%;padding:13px;margin:9px 0;border:1px solid #ddd;border-radius:10px}
.modal-box button{padding:13px;border:0;border-radius:10px;background:#7049ee;color:white;width:100%;cursor:pointer;margin-top:12px}
.close{float:right;cursor:pointer;font-size:20px}
@media(max-width:850px){
.sidebar{width:75px;padding:25px 9px}
.logo{font-size:15px;writing-mode:vertical-rl;margin-bottom:35px}
.nav a{text-align:center;font-size:0;padding:15px 5px}
.nav a:first-letter{font-size:19px}
.menu-title{font-size:8px;margin:15px 0}
.main{margin-left:75px;width:calc(100% - 75px);padding:22px 15px}
.grid{grid-template-columns:1fr}
.lower{grid-template-columns:1fr}
}
@media(max-width:520px){
.top h1{font-size:20px}
.actions{grid-template-columns:repeat(2,1fr)}
.profile span{display:none}
.amount{font-size:25px}
}
</style>
</head>
<body>
<div class="app">
<aside class="sidebar">
<div class="logo">MADU<span>.</span></div>
<div class="menu-title">MAIN MENU</div>
<nav class="nav">
<a class="active" href="#">◈ Dashboard</a>
<a href="#" onclick="openModal('Transfer')">⇄ Transfers</a>
<a href="#" onclick="openModal('Deposit')">＋ Deposits</a>
<a href="#" onclick="openModal('Withdraw')">↗ Withdraw</a>
<a href="#">▣ My Cards</a>
<a href="#">◷ Transactions</a>
<div class="menu-title">GENERAL</div>
<a href="#">⚙ Settings</a>
<a href="#">? Help Center</a>
<a href="#">↪ Logout</a>
</nav>
</aside>

<main class="main">
<header class="top">
<div>
<h1>Dashboard 👋</h1>
<p>Welcome back! Here's your financial overview.</p>
</div>
<div class="profile">
<div>🔔</div>
<div class="avatar">M</div>
<span><b>Madu User</b><br><small>Premium Account</small></span>
</div>
</header>

<div class="grid">
<div class="card balance">
<small>Total Account Balance</small>
<div class="amount" id="balance">$24,850.00</div>
<div class="trend">↗ Your finances at a glance</div>
</div>
<div class="card">
<div class="card-icon">💰</div>
<small>Total Income</small>
<div class="amount">$8,450.00</div>
<div class="trend">↗ +12.5% this month</div>
</div>
<div class="card">
<div class="card-icon">💸</div>
<small>Total Expenses</small>
<div class="amount">$3,250.00</div>
<div class="trend">↘ Monthly spending</div>
</div>
</div>

<section class="section">
<div class="section-head"><h2>Quick Actions</h2></div>
<div class="actions">
<div class="action" onclick="openModal('Transfer')"><div>⇄</div><span>Transfer</span></div>
<div class="action" onclick="openModal('Deposit')"><div>💵</div><span>Deposit</span></div>
<div class="action" onclick="openModal('Withdraw')"><div>🏧</div><span>Withdraw</span></div>
<div class="action" onclick="alert('Card management demo')"><div>💳</div><span>My Cards</span></div>
</div>
</section>

<div class="lower">
<section class="transactions">
<div class="section-head"><h2>Recent Transactions</h2><a href="#">View all</a></div>
<div id="transactions">
<div class="transaction">
<div class="tx-icon">🛍️</div>
<div class="tx-info"><strong>Shopping</strong><small>Today · 10:30 AM</small></div>
<strong class="negative">-$120.00</strong>
</div>
<div class="transaction">
<div class="tx-icon">💼</div>
<div class="tx-info"><strong>Salary Payment</strong><small>Yesterday · 9:00 AM</small></div>
<strong class="positive">+$3,500.00</strong>
</div>
<div class="transaction">
<div class="tx-icon">🍔</div>
<div class="tx-info"><strong>Restaurant</strong><small>Yesterday · 2:15 PM</small></div>
<strong class="negative">-$45.00</strong>
</div>
<div class="transaction">
<div class="tx-icon">⚡</div>
<div class="tx-info"><strong>Electricity Bill</strong><small>12 Dec · 11:20 AM</small></div>
<strong class="negative">-$85.00</strong>
</div>
</div>
</section>

<section>
<div class="side-card">
<div>🌟 MADU REWARDS</div>
<h3>Make your money work smarter.</h3>
<p>Explore better ways to manage your money.</p><br>
<button onclick="alert('Rewards demo coming soon!')">Explore Rewards →</button>
</div>
<div class="card" style="margin-top:18px">
<small>Account Status</small>
<h3 style="margin:13px 0;color:#20aa79">● Active</h3>
<small>Account type: Premium</small>
</div>
</section>
</div>
</main>
</div>

<div class="modal" id="modal">
<div class="modal-box">
<span class="close" onclick="closeModal()">✕</span>
<h2 id="modalTitle">Transfer Money</h2>
<form onsubmit="processAction(event)">
<input id="recipient" placeholder="Recipient / Account details" required>
<input id="money" type="number" min="0.01" step="0.01" placeholder="Amount ($)" required>
<button type="submit" id="submitBtn">Continue</button>
</form>
<p style="font-size:11px;color:#999;margin-top:15px">Demo only. No real money is moved.</p>
</div>
</div>

<script>
let balance=24850;
let currentAction='Transfer';

function openModal(action){
 currentAction=action;
 document.getElementById('modalTitle').textContent=action+' Money';
 document.getElementById('submitBtn').textContent=action;
 document.getElementById('modal').style.display='grid';
}
function closeModal(){
 document.getElementById('modal').style.display='none';
}
function processAction(e){
 e.preventDefault();
 let amount=Number(document.getElementById('money').value);
 let recipient=document.getElementById('recipient').value;
 if(amount<=0)return;
 if(currentAction!=='Deposit'&&amount>balance){
 alert('Insufficient demo balance!');
 return;
 }
 if(currentAction==='Deposit')balance+=amount;
 else balance-=amount;
 document.getElementById('balance').textContent='$'+balance.toLocaleString('en-US',{minimumFractionDigits:2});
 let sign=currentAction==='Deposit'?'+':'-';
 let color=currentAction==='Deposit'?'positive':'negative';
 let row=document.createElement('div');
 row.className='transaction';
 let name=document.createElement('strong');
 name.textContent=currentAction+' · '+recipient;
 let value=document.createElement('strong');
 value.className=color;
 value.textContent=sign+'$'+amount.toFixed(2);
 let info=document.createElement('div');
 info.className='tx-info';
 let time=document.createElement('small');
 time.textContent='Just now';
 info.append(name,time);
 let icon=document.createElement('div');
 icon.className='tx-icon';
 icon.textContent='💳';
 row.append(icon,info,value);
 document.getElementById('transactions').prepend(row);
 alert(currentAction+' completed in demo mode!');
 closeModal();
 e.target.reset();
}
</script>
</body>
</html>
