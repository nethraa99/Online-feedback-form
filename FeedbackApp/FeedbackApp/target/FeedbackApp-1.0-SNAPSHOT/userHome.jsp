<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.*,jakarta.servlet.*" %>
<%
String role = (String)session.getAttribute("role");
if (role == null || !"USER".equals(role)) {
    response.sendRedirect("login.jsp");
    return;
}
String username = (String)session.getAttribute("username");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>BrewHeaven Café – Customer Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

<style>
:root{
  --brown-dark:#3e2723;
  --brown:#6f4e37;
  --beige:#f9efe2;
  --light:#fff8ef;
}
body{
  font-family:'Poppins',sans-serif;
  margin:0;
  background:url("https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?auto=format&fit=crop&w=1740&q=80")
             center/cover fixed no-repeat;
  color:var(--brown-dark);
}

/*** NAVBAR ***/
.navbar{
  background:rgba(111,78,55,0.93);
  backdrop-filter:blur(5px);
}
.navbar-brand,.nav-link{
  color:#fff!important;font-weight:500;
}
.navbar-brand:hover,.nav-link:hover{color:var(--beige)!important;}

/*** HERO SECTION ***/
.hero{
  text-align:center;
  color:#fff;
  padding:130px 25px 90px;
  position:relative;
}
.hero::before{
  content:'';
  position:absolute;
  top:0;left:0;right:0;bottom:0;
  background:rgba(62,39,35,0.65);
}
.hero-content{
  position:relative;
  z-index:2;
}
.hero h1{
  font-family:'Montserrat',sans-serif;
  font-weight:600;
  font-size:2.8rem;
  margin-bottom:10px;
}
.hero p{opacity:0.95;max-width:720px;margin:auto;}
.btn-brown{
  background-color:var(--brown);
  color:#fff;
  font-weight:500;
  border:none;
  border-radius:8px;
  padding:10px 18px;
}
.btn-brown:hover{background-color:var(--brown-dark);}

/*** MENU SECTIONS ***/
.section{
  background:rgba(249,239,226,0.95);
  backdrop-filter:blur(3px);
  padding:60px 20px;
}
.section:nth-child(even){background:rgba(255,255,255,0.96);}
.section-title{text-align:center;margin-bottom:35px;}
.section-title h3{
  color:var(--brown);font-family:'Montserrat',sans-serif;font-weight:600;margin-bottom:10px;
}
.menu-grid{
  display:grid;
  grid-template-columns:repeat(auto-fit,minmax(240px,1fr));
  gap:25px;
}
.menu-card{
  background:#fff;
  border-radius:12px;
  padding:25px 20px;
  box-shadow:0 6px 20px rgba(0,0,0,.12);
  transition:transform .2s ease, box-shadow .2s ease;
}
.menu-card:hover{
  transform:translateY(-6px);
  box-shadow:0 10px 26px rgba(0,0,0,.18);
}
.menu-card h5{font-weight:600;color:var(--brown);}
.menu-card p{font-size:.92rem;color:#5e4635;min-height:40px;margin-bottom:8px;}
.price{font-weight:600;color:var(--brown-dark);}
.add-btn{
  float:right;
  background:var(--brown);
  color:#fff;
  border:none;
  border-radius:6px;
  padding:5px 12px;
  font-size:.85rem;
}
.add-btn:hover{background:var(--brown-dark);}

/*** MODAL ***/
.modal-content{background:var(--beige);}
.modal-header{background:var(--brown);color:#fff;border:0;}
.modal-footer{border:0;}

/*** FOOTER ***/
footer{
  background:rgba(62,39,35,0.95);
  color:#eee;
  text-align:center;
  padding:12px 0;
  font-size:.9rem;
}
footer a{color:#fff;text-decoration:none;}
footer a:hover{text-decoration:underline;}
</style>
</head>

<body>
<!-- NAV -->
<nav class="navbar navbar-expand-lg sticky-top">
 <div class="container">
   <a class="navbar-brand" href="index.jsp"><i class="fa-solid fa-mug-saucer"></i> BrewHeaven</a>
   <button class="navbar-toggler bg-light" data-bs-toggle="collapse" data-bs-target="#nav"><span class="navbar-toggler-icon"></span></button>
   <div id="nav" class="collapse navbar-collapse">
     <ul class="navbar-nav ms-auto">
       <li class="nav-item me-3"><a class="nav-link" href="#coffee">Coffee</a></li>
       <li class="nav-item me-3"><a class="nav-link" href="#pastries">Pastries</a></li>
       <li class="nav-item me-3"><a class="nav-link" href="#specials">Specials</a></li>
       <li class="nav-item me-3"><a class="nav-link" href="feedbackForm.jsp">Feedback</a></li>
       <li class="nav-item"><a class="nav-link" href="logout.jsp">Logout (<%=username%>)</a></li>
     </ul>
   </div>
 </div>
</nav>

<!-- HERO -->
<section class="hero">
 <div class="hero-content">
   <h1>Welcome <%=username%> ☕</h1>
   <p>Relax and enjoy BrewHeaven’s finest menu crafted with love and roasted to perfection.</p>
   <button class="btn btn-brown mt-3" data-bs-toggle="modal" data-bs-target="#bookModal">
     <i class="fa-solid fa-chair"></i>&nbsp;Pre‑Book a Table
   </button>
 </div>
</section>

<!-- COFFEE -->
<section id="coffee" class="section">
 <div class="section-title"><h3>Coffee Selections</h3></div>
 <div class="menu-grid">
   <div class="menu-card">
     <h5>Espresso Shot</h5><p>Awaken your spirit with the purest brew.</p>
     <span class="price">₹120</span><button class="add-btn" onclick="addItem('Espresso Shot')">Add</button>
   </div>
   <div class="menu-card">
     <h5>Latte Love</h5><p>Steamed milk meets espresso in smooth harmony.</p>
     <span class="price">₹160</span><button class="add-btn" onclick="addItem('Latte Love')">Add</button>
   </div>
   <div class="menu-card">
     <h5>Cappuccino</h5><p>Classic frothy blend with lasting comfort.</p>
     <span class="price">₹150</span><button class="add-btn" onclick="addItem('Cappuccino')">Add</button>
   </div>
   <div class="menu-card">
     <h5>Cold Brew</h5><p>Slow‑brewed for the bold and cool.</p>
     <span class="price">₹170</span><button class="add-btn" onclick="addItem('Cold Brew')">Add</button>
   </div>
 </div>
</section>

<!-- PASTRIES -->
<section id="pastries" class="section">
 <div class="section-title"><h3>Pastries & Treats</h3></div>
 <div class="menu-grid">
   <div class="menu-card">
     <h5>Chocolate Croissant</h5><p>Layers of buttery pastry filled with dark melted choco.</p>
     <span class="price">₹130</span><button class="add-btn" onclick="addItem('Chocolate Croissant')">Add</button>
   </div>
   <div class="menu-card">
     <h5>Cheesecake Slice</h5><p>Light, creamy, and made with love.</p>
     <span class="price">₹140</span><button class="add-btn" onclick="addItem('Cheesecake Slice')">Add</button>
   </div>
   <div class="menu-card">
     <h5>Brownie Buddies</h5><p>Soft gooey chocolate melts in every bite.</p>
     <span class="price">₹110</span><button class="add-btn" onclick="addItem('Brownie Buddies')">Add</button>
   </div>
 </div>
</section>

<!-- SPECIALS -->
<section id="specials" class="section">
 <div class="section-title"><h3>Seasonal Specials</h3></div>
 <div class="menu-grid">
   <div class="menu-card">
     <h5>Pumpkin Spice Latte</h5><p>All the autumn vibes in one cup.</p>
     <span class="price">₹180</span><button class="add-btn" onclick="addItem('Pumpkin Spice Latte')">Add</button>
   </div>
   <div class="menu-card">
     <h5>Iced Mocha</h5><p>Cool espresso with chocolate magic.</p>
     <span class="price">₹175</span><button class="add-btn" onclick="addItem('Iced Mocha')">Add</button>
   </div>
 </div>
</section>

<!-- PREBOOK MODAL -->
<div class="modal fade" id="bookModal" tabindex="-1">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title"><i class="fa-solid fa-chair"></i>&nbsp;Pre‑Book a Table</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <form id="tableForm">
          <div class="mb-3">
            <label class="form-label">Name</label>
            <input type="text" class="form-control" required>
          </div>
          <div class="mb-3">
            <label class="form-label">Date & Time</label>
            <input type="datetime-local" class="form-control" required>
          </div>
          <div class="mb-3">
            <label class="form-label">Guests</label>
            <input type="number" class="form-control" min="1" max="10" required>
          </div>
        </form>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-brown" onclick="bookTable()">Confirm Booking</button>
      </div>
    </div>
  </div>
</div>

<footer>
  BrewHeaven Café © 2025 | <a href="logout.jsp">Logout</a>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
let cart=0;
function addItem(item){
  cart++;
  toast(item+" added to your order ("+cart+")");
}
function toast(msg){
  const box=document.createElement('div');
  box.textContent=msg;
  Object.assign(box.style,{
    position:'fixed',bottom:'25px',right:'25px',
    background:'var(--brown)',color:'#fff',
    padding:'8px 16px',borderRadius:'6px',opacity:'0',
    transition:'opacity .3s',zIndex:'9999'
  });
  document.body.appendChild(box);
  setTimeout(()=>box.style.opacity='1',50);
  setTimeout(()=>{box.style.opacity='0';box.remove();},1500);
}
function bookTable(){
  const form=document.getElementById("tableForm");
  if(form.checkValidity()){
    bootstrap.Modal.getInstance(document.getElementById("bookModal")).hide();
    toast("Table booked successfully!");
    form.reset();
  }else{form.reportValidity();}
}
</script>
</body>
</html>