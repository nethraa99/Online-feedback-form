<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>Admin Login – BrewHeaven Café</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

<style>
:root{
  --brown-dark:#4e342e;
  --brown-med:#6f4e37;
  --beige:#faeedb;
  --beige-light:#fff8ef;
}
body{
  font-family:'Poppins',sans-serif;
  background:url("https://images.unsplash.com/photo-1509042239860-f550ce710b93?auto=format&fit=crop&w=1740&q=80")
            center/cover no-repeat fixed;
  color:var(--brown-dark);
  margin:0;
}
.overlay{
  background:rgba(78,52,46,0.78);
  min-height:100vh;
  display:flex;
  align-items:center;
  justify-content:center;
  padding:20px;
}
.login-card{
  background:var(--beige);
  border-radius:18px;
  width:360px;
  padding:45px 35px;
  box-shadow:0 8px 25px rgba(0,0,0,.25);
  text-align:center;
}
.login-card i{
  font-size:2rem;
  color:var(--brown-med);
  margin-bottom:10px;
}
.login-card h3{
  font-family:'Montserrat',sans-serif;
  color:var(--brown-dark);
  font-weight:600;
  margin-bottom:20px;
}
.form-control{
  border-radius:8px;
  border:1px solid #d2b48c;
  margin-bottom:15px;
}
.btn-brown{
  background-color:var(--brown-med);
  color:#fff;
  font-weight:500;
  border:none;
  border-radius:8px;
  width:100%;
  padding:10px 0;
  transition:background .2s;
}
.btn-brown:hover{background-color:#3e2723;}
a.back{
  color:var(--brown-dark);
  text-decoration:none;
  font-size:.9rem;
}
a.back:hover{text-decoration:underline;}
</style>
</head>

<body>
<div class="overlay">
  <div class="login-card">
    <i class="fa-solid fa-user-gear"></i>
    <h3>Admin Login</h3>

    <form action="AdminLoginServlet" method="post">
      <input type="text" class="form-control" name="username" placeholder="Username" required>
      <input type="password" class="form-control" name="password" placeholder="Password" required>
      <button type="submit" class="btn btn-brown">Login</button>
    </form>

    <div class="mt-3">
      <a href="index.jsp" class="back"><i class="fa-solid fa-arrow-left"></i>&nbsp;Back to Home</a>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>