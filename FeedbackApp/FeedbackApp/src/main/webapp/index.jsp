<!-- <%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %> -->
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>BrewHeaven Café – Home</title>

  <!-- Bootstrap CSS -->
  <link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet"
  />
  <!-- Font Awesome -->
  <link
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"
    rel="stylesheet"
  />

  <style>
    :root {
      --brown-dark: #4e342e;
      --brown-med: #6f4e37;
      --beige: #faeedb;
      --beige-light: #fff8ef;
      --text: #3a2b23;
    }

    body {
      font-family: 'Poppins', sans-serif;
      margin: 0;
      background: url("https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?auto=format&fit=crop&w=1740&q=80")
        center/cover no-repeat fixed;
      color: var(--text);
    }

    /* Overlay for background tint */
    .overlay {
      background: rgba(78, 52, 46, 0.78);
      min-height: 100vh;
      display: flex;
      flex-direction: column;
      justify-content: center;
      align-items: center;
      text-align: center;
      padding: 60px 15px;
    }

    /* Heading styles */
    h1 {
      font-family: 'Montserrat', sans-serif;
      font-weight: 650;
      font-size: 3rem;
      color: var(--beige-light);
      margin-bottom: 10px;
    }

    p.lead {
      color: #f9e5c8;
      font-size: 1.05rem;
      max-width: 680px;
      margin: auto;
      line-height: 1.5em;
    }

    /* Cards wrapper */
    .option-wrapper {
      display: flex;
      flex-wrap: wrap;
      justify-content: center;
      gap: 40px;
      margin-top: 50px;
    }

    /* Card styling */
    .option-card {
      background: var(--beige);
      border-radius: 16px;
      width: 320px;
      height: 280px;
      padding: 30px 25px 25px;
      box-shadow: 0 6px 20px rgba(0, 0, 0, 0.25);
      display: flex;
      flex-direction: column;
      justify-content: space-between;
      transition: box-shadow 0.3s ease;
    }

    .option-card:hover {
      box-shadow: 0 10px 28px rgba(0, 0, 0, 0.35);
        color: white;
    }

    .option-card i {
      font-size: 1.8rem;
      color: var(--brown-med);
      margin-bottom: 8px;
    }

    .option-card h4 {
      font-weight: 600;
      color: var(--brown-dark);
      margin-bottom: 4px;
    }

    .option-text {
      font-size: 0.95rem;
      color: #5a463c;
      margin-bottom: 15px;
      line-height: 1.35em;
      overflow: hidden;
      text-overflow: ellipsis;
    }

    /* Button styling */
    .btn-brown {
      background-color: var(--brown-med);
      color: #fff;
      font-weight: 500;
      border: none;
      border-radius: 8px;
      padding: 10px 0;
      width: 100%;
      font-size: 0.95rem;
      transition: background 0.2s;
    }

    .btn-brown:hover {
      background-color: #3e2723;
    }

    /* Footer styling */
    footer {
      background: var(--brown-dark);
      color: #eee;
      text-align: center;
      padding: 12px 0;
      font-size: 0.9rem;
    }

    footer a {
      color: #fff;
      text-decoration: none;
    }

    footer a:hover {
      text-decoration: underline;
    }
  </style>
</head>

<body>
  <section class="overlay">
    <i class="fa-solid fa-mug-saucer fa-3x mb-3" style="color: var(--beige-light)"></i>

    <h1>Welcome to BrewHeaven Café</h1>
    <p class="lead">
      Your daily escape for freshly brewed coffee and warm community vibes.<br />
      Choose where you’d like to go today 👇
    </p>

    <div class="option-wrapper">
      <!-- Customer Zone -->
      <div class="option-card">
        <div>
          <i class="fa-solid fa-user"></i>
          <h4>Customer Zone</h4>
          <p class="option-text">
            Login to explore our menu, see prices and order your favourite brew online.
          </p>
        </div>
        <a href="login.jsp" class="btn btn-brown">Customer Login / Register</a>
      </div>

      <!-- Feedback Zone -->
      <div class="option-card">
        <div>
          <i class="fa-solid fa-comments"></i>
          <h4>Feedback Zone</h4>
          <p class="option-text">
            Have a minute? Tell us about your experience and help us serve you better.
          </p>
        </div>
        <a href="feedbackForm.jsp" class="btn btn-brown">Share Feedback</a>
      </div>
    </div>
  </section>

  <footer>
    Staff only? <a href="adminLogin.jsp">Admin Login</a> | © 2025 BrewHeaven Café
  </footer>

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
