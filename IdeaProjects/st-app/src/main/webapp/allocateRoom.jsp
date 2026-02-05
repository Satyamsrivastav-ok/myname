<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%
if(session.getAttribute("username") == null){
    response.sendRedirect("login.jsp");
}
%>
<html>
<head>
    <title>Allocate Room</title>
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
<h2>Allocate Room</h2>
<form method="post">
    Student ID: <input type="number" name="student_id" required><br>
    Hostel ID: <input type="number" name="hostel_id" required><br>
    Room No: <input type="text" name="room_no" required><br>
    <input type="submit" value="Allocate Room">
</form>

<%
String student_id = request.getParameter("student_id");
String hostel_id = request.getParameter("hostel_id");
String room_no = request.getParameter("room_no");

if(student_id != null) {
    Connection con = null;
    PreparedStatement ps = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/hostel_fee_management", "root", "admin");
        ps = con.prepareStatement("INSERT INTO rooms(student_id, hostel_id, room_no, is_occupied) VALUES(?, ?, ?, true)");
        ps.setInt(1, Integer.parseInt(student_id));
        ps.setInt(2, Integer.parseInt(hostel_id));
        ps.setString(3, room_no);
        int i = ps.executeUpdate();
        if(i>0) out.println("<p>Room Allocated Successfully!</p>");
    } catch(Exception e){ out.println(e); }
    finally { if(ps != null) ps.close(); if(con != null) con.close(); }
}
%>
<br><a href="index.jsp">Back to Home</a>
</body>
</html>
