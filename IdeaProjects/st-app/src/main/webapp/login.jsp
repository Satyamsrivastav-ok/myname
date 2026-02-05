<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<html>
<head>
    <title>Admin Login - Hostel & Fee Management</title>
    <style>
        body { font-family: Arial; text-align:center; background:#f0f2f5; padding-top:50px; }
        form { display:inline-block; padding:20px; background:white; border-radius:10px; box-shadow:0 0 10px #aaa; }
        input { margin:5px; padding:8px; width:200px; }
        input[type=submit] { width:100px; background:#007BFF; color:white; border:none; cursor:pointer; }
        input[type=submit]:hover { background:#0056b3; }
        p { color:red; }
    </style>
</head>
<body>
<h2>Admin Login</h2>
<form method="post">
    <input type="text" name="username" placeholder="Username" required><br>
    <input type="password" name="password" placeholder="Password" required><br>
    <input type="submit" value="Login">
</form>

<%
String username = request.getParameter("username");
String password = request.getParameter("password");

if(username != null && password != null) {
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/hostel_fee_management", "root", "admin");
        ps = con.prepareStatement("SELECT * FROM admin WHERE username=? AND password=?");
        ps.setString(1, username);
        ps.setString(2, password);
        rs = ps.executeQuery();
        if(rs.next()) {
            session.setAttribute("username", username);
            response.sendRedirect("index.jsp");
        } else {
%>
            <p>Invalid username or password!</p>
<%
        }
    } catch(Exception e) { out.println("<p>"+e+"</p>"); }
    finally {
        if(rs != null) rs.close();
        if(ps != null) ps.close();
        if(con != null) con.close();
    }
}
%>
</body>
</html>
