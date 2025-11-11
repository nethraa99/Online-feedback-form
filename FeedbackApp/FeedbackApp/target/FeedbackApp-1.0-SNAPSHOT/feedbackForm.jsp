<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="description" content="BrewHeaven Café – Premium coffee, community, and comfort.">
<title>BrewHeaven Café – Taste the Art of Coffee</title>

<!-- Fonts, Bootstrap & Icons -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500&family=Montserrat:wght@600&display=swap" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

<style>
:root {
  --coffee:#6f4e37;
  --latte:#ede0d4;
  --foam:#fdf6f0;
  --text:#2e2e2e;
}
/* Base and background */
body {
  font-family:'Poppins',sans-serif;
  color:var(--text);
  background:linear-gradient(270deg,#6f4e37,#8c7051,#6f4e37);
  background-size:600% 600%;
  animation:coffeeFlow 15s ease infinite;
  scroll-behavior:smooth;
}
@keyframes coffeeFlow {
  0%{background-position:0% 50%;}
  50%{background-position:100% 50%;}
  100%{background-position:0% 50%;}
}

/* Navigation */
.navbar {background:var(--coffee);}
.navbar-brand,.nav-link {color:#fff!important;font-weight:500;}
.navbar-brand:hover,.nav-link:hover {color:var(--latte)!important;}

/* Hero */
.hero {
  background:url("https://images.unsplash.com/photo-1509042239860-f550ce710b93?auto=format&fit=crop&w=1760&q=80") center/cover no-repeat;
  color:#fff;
  text-align:center;
  padding:150px 20px 130px;
  backdrop-filter:brightness(.8);
}
.hero h1 {font-family:'Montserrat',sans-serif;font-size:3.4rem;font-weight:600;}
.hero p {font-size:1.2rem;margin-top:12px;}

/* Sections */
.section        {background:#fff;}
.section-alt    {background:var(--foam);}
.section-title  {text-align:center;margin-bottom:40px;}
.section-title h2 {font-family:'Montserrat',sans-serif;color:var(--coffee);font-weight:600;}
.section-title p  {color:#7b7b7b;}
.section-separator::after {
  content:'';display:block;width:60px;height:3px;margin:.5rem auto;background:var(--coffee);
}

/* About */
.about-icon i {color:var(--coffee);font-size:2.3rem;margin-bottom:10px;transition:.3s;}
.about-icon:hover i {transform:scale(1.2);}

/* Menu */
.menu-grid {
  display:grid;
  grid-template-columns:repeat(auto-fit,minmax(220px,1fr));
  gap:25px;
}
.menu-item {
  background:var(--foam);
  padding:30px 20px;
  border-radius:12px;
  text-align:center;
  box-shadow:0 4px 15px rgba(0,0,0,.08);
  transition:all .3s ease;
}
.menu-item:hover {
  transform:translateY(-6px);
  box-shadow:0 10px 25px rgba(0,0,0,.15);
}
.menu-item i {font-size:2rem;color:var(--coffee);margin-bottom:10px;}

/* Testimonials */
.testimonial blockquote {font-style:italic;color:#555;}

/* Feedback form */
.feedback-card {
  max-width:750px;
  margin:auto;
  background:#fff;
  padding:45px;
  border-radius:15px;
  box-shadow:0 10px 30px rgba(0,0,0,.1);
}
.btn-coffee {
  background:var(--coffee);
  color:#fff;
  font-weight:500;
  border:none;
}
.btn-coffee:hover {background:#543828;color:#fff;}

/* Footer */
footer {
  background:var(--coffee);
  color:#eee;
  text-align:center;
  padding:25px 0 15px;
  margin-top:0;
}
footer a {color:#fff;text-decoration:none;}
footer a:hover {text-decoration:underline;}

/* Back‑to‑top */
#topBtn {display:none;}
</style>
</head>
<body>

<!-- ▣ Navbar -->
<nav class="navbar navbar-expand-lg fixed-top">
  <div class="container">
    <a class="navbar-brand" href="#"><i class="fa-solid fa-mug-saucer"></i> BrewHeaven Cafe</a>
    <button class="navbar-toggler bg-light" data-bs-toggle="collapse" data-bs-target="#nav">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div id="nav" class="collapse navbar-collapse">
      <ul class="navbar-nav ms-auto">
        <li class="nav-item"><a class="nav-link" href="#about">About</a></li>
        <li class="nav-item"><a class="nav-link" href="#menu">Menu</a></li>
        <li class="nav-item"><a class="nav-link" href="#testimonials">Reviews</a></li>
        <li class="nav-item"><a class="nav-link" href="#contact">Find Us</a></li>
        <li class="nav-item"><a class="nav-link" href="#feedback">Feedback</a></li>
      </ul>
    </div>
  </div>
</nav>

<!-- ▣ Hero -->
<section class="hero">
  <div class="container">
    <h1>Where Coffee Meets Kindness</h1>
    <p>Brewing happiness one cup at a time since 2010 ☕</p>
  </div>
</section>

<!-- ▣ About -->
<section id="about" class="section py-5">
  <div class="container">
    <div class="section-title section-separator">
      <h2>About Us</h2>
      <p>Great beans, gentle hands and warm hearts create BrewHeaven.</p>
    </div>
    <div class="row text-center g-4">
      <div class="col-md-4 about-icon">
        <i class="fa-solid fa-seedling"></i>
        <h5>Organic Beans</h5>
        <p class="text-muted">Fair‑trade origin, roasted locally for true flavour.</p>
      </div>
      <div class="col-md-4 about-icon">
        <i class="fa-solid fa-hand-holding-heart"></i>
        <h5>Made with  Care</h5>
        <p class="text-muted">Our baristas pour love into every cup.</p>
      </div>
      <div class="col-md-4 about-icon">
        <i class="fa-solid fa-recycle"></i>
        <h5>Sustainability</h5>
        <p class="text-muted">Eco‑friendly operations and zero‑waste policy.</p>
      </div>
    </div>
  </div>
</section>

<!-- ▣ Menu -->
<section id="menu" class="section-alt py-5">
  <div class="container">
    <div class="section-title section-separator">
      <h2>Our Menu</h2>
      <p>A little something for every mood  – from crisp cold brews to creamy lattes.</p>
    </div>
    <div class="menu-grid">
      <div class="menu-item"><i class="fa-solid fa-mug-hot"></i><h6>Espresso Shot</h6><p class="text-muted small">Bold and pure energy boost.</p></div>
      <div class="menu-item"><i class="fa-solid fa-mug-saucer"></i><h6>Latte Love</h6><p class="text-muted small">Silky espresso with steamed milk.</p></div>
      <div class="menu-item"><i class="fa-solid fa-ice-cream"></i><h6>Iced Mocha</h6><p class="text-muted small">Chilled cocoa‑kissed delight.</p></div>
      <div class="menu-item"><i class="fa-solid fa-cookie-bite"></i><h6>Brownie Buddies</h6><p class="text-muted small">Soft and gooey goodness.</p></div>
      <div class="menu-item"><i class="fa-solid fa-bread-slice"></i><h6>Cheese Croissant</h6><p class="text-muted small">Flaky buttery perfection.</p></div>
      <div class="menu-item"><i class="fa-solid fa-leaf"></i><h6>Matcha Muse</h6><p class="text-muted small">Gentle green tea latte wellness.</p></div>
    </div>
  </div>
</section>

<!-- ▣ Testimonials -->
<section id="testimonials" class="section py-5 text-center">
  <div class="container">
    <div class="section-title section-separator">
      <h2>What Our Customers Say</h2>
      <p>Because coffee tastes better with kind words.</p>
    </div>
    <div id="reviewCarousel" class="carousel slide" data-bs-ride="carousel">
      <div class="carousel-inner">
        <div class="carousel-item active testimonial">
          <blockquote class="blockquote"><p>“The latte art and the smile behind it always brighten my morning!”</p></blockquote>
          <footer class="blockquote-footer">Sara D.</footer>
        </div>
        <div class="carousel-item testimonial">
          <blockquote class="blockquote"><p>“Best cold brew in town – smooth and strong just the way I love it.”</p></blockquote>
          <footer class="blockquote-footer">MarkR.</footer>
        </div>
        <div class="carousel-item testimonial">
          <blockquote class="blockquote"><p>“A perfect spot for reading or recharging my soul after work.”</p></blockquote>
          <footer class="blockquote-footer">Lina M.</footer>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- ▣ Contact / Map -->
<section id="contact" class="section-alt py-5 text-center">
  <div class="container">
    <div class="section-title section-separator">
      <h2>Find Us</h2>
      <p>Drop by for your dose of daily zen and caffeine.</p>
    </div>
    <iframe width="100%" height="330" style="border:0;border-radius:10px;"
      loading="lazy"
      src="https://maps.google.com/maps?q=coffee%20shop&t=&z=13&ie=UTF8&iwloc=&output=embed">
    </iframe>
  </div>
</section>

<!-- ▣ Feedback -->
<section id="feedback" class="section py-5">
  <div class="container">
    <div class="section-title section-separator">
      <h2><i class="fa-solid fa-comments"></i> Share Your Thoughts</h2>
      <p>Your insight helps us brew an even better experience.</p>
    </div>
    <div class="feedback-card">
      <form action="submitFeedback" method="post">
        <div class="mb-3">
          <label class="form-label" for="name"><i class="fa-solid fa-user"></i> Your Name</label>
          <input id="name" name="name" type="text" class="form-control" placeholder="Full Name" required>
        </div>
        <div class="mb-3">
          <label class="form-label" for="email"><i class="fa-solid fa-envelope"></i> Email Address</label>
          <input id="email" name="email" type="email" class="form-control" placeholder="you@example.com" required>
        </div>
        <div class="mb-3">
          <label class="form-label" for="message"><i class="fa-solid fa-message"></i> Your Feedback</label>
          <textarea id="message" name="message" rows="4" class="form-control" placeholder="Tell us about your experience..." required></textarea>
        </div>
        <button type="submit" class="btn btn-coffee w-100 mt-3">
          <i class="fa-solid fa-paper-plane"></i> Send Feedback
        </button>
      </form>
    </div>
  </div>
</section>

<!-- ▣ Footer -->
<footer>
  <div class="container">
    <p><i class="fa-solid fa-map-marker-alt"></i> 123 Bean Street, Brewtown ·
       <i class="fa-solid fa-phone"></i> (555) 987‑6543 ·
       <i class="fa-solid fa-envelope"></i> hello@brewheaven.com</p>
    <p>© 2025 BrewHeaven Café – Crafted with ☕ and heart.</p>
  </div>
</footer>

<!-- ▣ Back‑to‑Top -->
<button id="topBtn" class="btn btn-coffee rounded-circle position-fixed bottom-0 end-0 m-4 shadow"
        style="width:55px;height:55px;z-index:1000;">
  <i class="fa-solid fa-angle-up"></i>
</button>

<!-- Scripts -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
const topBtn=document.getElementById('topBtn');
window.onscroll=function(){
  topBtn.style.display=(document.body.scrollTop>300||document.documentElement.scrollTop>300)?'block':'none';
};
topBtn.onclick=function(){window.scrollTo({top:0,behavior:'smooth'});}
document.querySelectorAll('a[href^="#"]').forEach(a=>{
  a.addEventListener('click',e=>{
    e.preventDefault();
    document.querySelector(a.getAttribute('href')).scrollIntoView({behavior:'smooth'});
  });
});
</script>
</body>
</html>