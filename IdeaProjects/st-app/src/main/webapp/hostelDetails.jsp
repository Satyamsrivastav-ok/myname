<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%
if(session.getAttribute("username") == null){
    response.sendRedirect("login.jsp");
}
%>
<html>
<head>
    <title>Hostel Details</title>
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
<h2>Add Hostel</h2>
<form method="post">
    <input type="text" name="hostel_name" placeholder="Hostel Name" required><br>
    <input type="number" name="total_rooms" placeholder="Total Rooms" required><br>
    <input type="submit" value="Add Hostel">
</form>

<%
String hostel_name = request.getParameter("hostel_name");
String total_rooms = request.getParameter("total_rooms");

if(hostel_name != null) {
    Connection con = null;
    PreparedStatement ps = null;
    try{
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/hostel_fee_management", "root", "admin");
        ps = con.prepareStatement("INSERT INTO hostels(hostel_name, total_rooms) VALUES(?,?)");
        ps.setString(1, hostel_name);
        ps.setInt(2, Integer.parseInt(total_rooms));
        int i = ps.executeUpdate();
        if(i>0) out.println("<p>Hostel Added Successfully!</p>");
    } catch(Exception e){ out.println(e); }
    finally { if(ps != null) ps.close(); if(con != null) con.close(); }
}
%>
<br><a href="index.jsp">Back to Home</a>
</body>
</html>
