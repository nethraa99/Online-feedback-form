<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>Thank You – BrewHeaven Café</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

<style>
:root{
 --coffee:#6f4e37;
 --foam:#fdf6f0;
}
body{
 font-family:'Poppins',sans-serif;
 background:var(--foam);
 color:#333;
}
.navbar{background:var(--coffee);}
.navbar-brand,.nav-link{color:#fff!important;font-weight:500;}
.thank-section{
 display:flex;
 align-items:center;
 justify-content:center;
 flex-direction:column;
 height:100vh;
 text-align:center;
 background:url("https://images.unsplash.com/photo-1498804103079-a6351b050096?auto=format&fit=crop&w=1600&q=80") center/cover no-repeat;
 backdrop-filter:brightness(.7);
 color:#fff;
}
.thank-card{
 background:rgba(255,255,255,.9);
 color:#333;
 padding:50px 40px;
 border-radius:12px;
 box-shadow:0 8px 25px rgba(0,0,0,0.25);
 max-width:500px;
 text-align:center;
 animation:fadeIn 1s ease;
}
@keyframes fadeIn {from{opacity:0;transform:translateY(20px);}to{opacity:1;transform:none;}}
.btn-coffee{
 background-color:var(--coffee);
 color:#fff;
 font-weight:500;
 border:none;
}
.btn-coffee:hover{background-color:#543828;border:none;}
footer{
 background:var(--coffee);
 color:#eee;
 text-align:center;
 padding:15px;
 font-size:.9rem;
}
</style>
</head>

<body>
<nav class="navbar">
  <div class="container">
    <a class="navbar-brand" href="feedbackForm.jsp"><i class="fa-solid fa-mug-saucer"></i>&nbsp;BrewHeaven Café</a>
  </div>
</nav>

<section class="thank-section">
  <div class="thank-card">
    <i class="fa-solid fa-check-circle fa-3x text-success mb-3"></i>
    <h2 class="fw-semibold text-success">Thank You!</h2>
    <p>Your feedback just made our day.<br>Our team reads every message over a cup of coffee ☕</p>
    <a href="feedbackForm.jsp" class="btn btn-coffee mt-3"><i class="fa-solid fa-arrow-left"></i>&nbsp;Back to Home</a>
  </div>
</section>

<footer>
  <p>© 2025 BrewHeaven Café – Made with ☕ and smiles.</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>