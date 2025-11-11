<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.*,jakarta.servlet.*" %>
<%@ page import="java.sql.*" %>

<%
String role = (String)session.getAttribute("role");
if (role == null || !"ADMIN".equals(role)) {
    response.sendRedirect("adminLogin.jsp");
    return;
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>Admin Dashboard – BrewHeaven Café</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

<style>
:root{
  --brown-dark:#4e342e;
  --brown-med:#6f4e37;
  --beige:#faeedb;
  --light:#fff8ef;
}
body{
  font-family:'Poppins',sans-serif;
  background:url("https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?auto=format&fit=crop&w=1740&q=80")
             center/cover fixed no-repeat;
  color:var(--brown-dark);
  margin:0;
}
.overlay{
  background:rgba(249,239,226,0.92);
  min-height:100vh;
  padding:40px 20px;
}
h1{
  font-family:'Montserrat',sans-serif;
  font-weight:600;
  color:var(--brown-med);
  text-align:center;
  margin-bottom:30px;
}

/* summary cards */
.summary{
  display:flex;flex-wrap:wrap;justify-content:center;gap:20px;margin-bottom:30px;
}
.summary-card{
  background:var(--beige);
  border-radius:12px;
  box-shadow:0 4px 20px rgba(0,0,0,.15);
  width:240px;
  padding:25px;
  text-align:center;
}
.summary-card h4{font-size:1.1rem;font-weight:600;color:var(--brown-med);}
.summary-card p{font-size:1.5rem;font-weight:700;margin:0;color:var(--brown-dark);}

/* feedback table */
.table-container{
  background:var(--light);
  border-radius:12px;
  padding:25px;
  box-shadow:0 6px 25px rgba(0,0,0,.15);
}
table thead{
  background-color:var(--brown-med);
  color:#fff;
}
table tbody tr:hover{background-color:var(--beige);}
footer{
  background:var(--brown-dark);
  color:#eee;
  text-align:center;
  padding:12px 0;
  font-size:.9rem;
  margin-top:40px;
}
footer a{color:#fff;text-decoration:none;}
footer a:hover{text-decoration:underline;}
</style>
</head>

<body>
<div class="overlay container-fluid">
  <h1><i class="fa-solid fa-chart-bar"></i>&nbsp;Admin Dashboard</h1>

  <!-- SUMMARY  -->
  <div class="summary">
    <div class="summary-card">
      <i class="fa-solid fa-comments fa-2x mb-2"></i>
      <h4>Total Feedback Entries</h4>
      <%
        int total=0;
        try{
          Class.forName("com.mysql.cj.jdbc.Driver");
          Connection c=DriverManager.getConnection("jdbc:mysql://localhost:3306/feedback_db","root","nethraa");
          Statement s=c.createStatement();
          ResultSet r=s.executeQuery("SELECT COUNT(*) FROM feedback");
          if(r.next()) total=r.getInt(1);
          c.close();
        }catch(Exception e){out.println("<p style='color:red'>"+e+"</p>");}
      %>
      <p><%=total%></p>
    </div>

    <div class="summary-card">
      <i class="fa-solid fa-star fa-2x mb-2"></i>
      <h4>Average Message Length</h4>
      <%
        double avgLen=0;
        try{
          Class.forName("com.mysql.cj.jdbc.Driver");
          Connection c=DriverManager.getConnection("jdbc:mysql://localhost:3306/feedback_db","root","nethraa");
          Statement s=c.createStatement();
          ResultSet r=s.executeQuery("SELECT AVG(CHAR_LENGTH(message)) FROM feedback");
          if(r.next()) avgLen=r.getDouble(1);
          c.close();
        }catch(Exception e){out.println("<p style='color:red'>"+e+"</p>");}
      %>
      <p><%=String.format("%.0f chars",avgLen)%></p>
    </div>
  </div>

  <!-- FEEDBACK TABLE -->
  <div class="table-container table-responsive">
    <h4 class="mb-3"><i class="fa-solid fa-list"></i>&nbsp;All Feedbacks</h4>
    <table class="table table-hover align-middle text-center">
      <thead>
        <tr>
          <th>ID</th>
          <th>Name</th>
          <th>Email</th>
          <th>Message</th>
          <th>Date</th>
        </tr>
      </thead>
      <tbody>
        <%
        try{
          Class.forName("com.mysql.cj.jdbc.Driver");
          Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/feedback_db","root","nethraa");
          Statement st=con.createStatement();
          ResultSet rs=st.executeQuery("SELECT id,name,email,message,created_at FROM feedback ORDER BY id DESC");
          while(rs.next()){
        %>
        <tr>
          <td><%=rs.getInt("id")%></td>
          <td><%=rs.getString("name")%></td>
          <td><%=rs.getString("email")%></td>
          <td style="text-align:left;max-width:400px;"><%=rs.getString("message")%></td>
          <td><%=rs.getTimestamp("created_at")%></td>
        </tr>
        <%
          }
          con.close();
        }catch(Exception e){
          out.println("<tr><td colspan='5' style='color:red;'>"+e+"</td></tr>");
        }
        %>
      </tbody>
    </table>
  </div>
</div>

<footer>
  <a href="logout.jsp">Logout</a> | © 2025 BrewHeaven Café
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>