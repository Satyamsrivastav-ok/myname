<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%
if(session.getAttribute("username") == null){
    response.sendRedirect("login.jsp");
}
%>
<html>
<head>
    <title>Register Student</title>
    <style>
        body { font-family: Arial; text-align:center; background:#f0f2f5; padding-top:30px; }
        form { display:inline-block; padding:20px; background:white; border-radius:10px; box-shadow:0 0 10px #aaa; }
        input { margin:5px; padding:8px; width:200px; }
        input[type=submit] { width:120px; background:#007BFF; color:white; border:none; cursor:pointer; }
        input[type=submit]:hover { background:#0056b3; }
        p { color:green; }
    </style>
</head>
<body>
<h2>Register Student</h2>
<form method="post">
    <input type="text" name="name" placeholder="Name" required><br>
    <input type="text" name="roll_no" placeholder="Roll No" required><br>
    <input type="text" name="contact" placeholder="Contact" required><br>
    <input type="email" name="email" placeholder="Email" required><br>
    <input type="submit" value="Register">
</form>

<%
String name = request.getParameter("name");
String roll = request.getParameter("roll_no");
String contact = request.getParameter("contact");
String email = request.getParameter("email");

if(name != null) {
    Connection con = null;
    PreparedStatement ps = null;
    try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/hostel_fee_management", "root", "admin");
        ps = con.prepareStatement("INSERT INTO students(name, roll_no, contact, email) VALUES(?,?,?,?)");
        ps.setString(1,name);
        ps.setString(2,roll);
        ps.setString(3,contact);
        ps.setString(4,email);
        int i = ps.executeUpdate();
        if(i>0) out.println("<p>Student Registered Successfully!</p>");
    } catch(Exception e){ out.println(e); }
    finally { if(ps != null) ps.close(); if(con != null) con.close(); }
}
%>
<br><a href="index.jsp">Back to Home</a>
</body>
</html>
