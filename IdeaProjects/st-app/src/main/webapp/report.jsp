<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%
if(session.getAttribute("username") == null){
    response.sendRedirect("login.jsp");
}
%>
<html>
<head>
    <title>Reports</title>
    <style>
        body { font-family: Arial; text-align:center; background:#f0f2f5; padding-top:30px; }
        table { margin:auto; border-collapse:collapse; width:90%; margin-bottom:30px; }
        th, td { border:1px solid #007BFF; padding:8px; text-align:center; }
        th { background:#007BFF; color:white; }
        h3 { color:#007BFF; }
    </style>
</head>
<body>
<h2>Reports</h2>

<h3>Students List</h3>
<table>
<tr><th>ID</th><th>Name</th><th>Roll No</th><th>Contact</th><th>Email</th></tr>
<%
Connection con = null;
Statement st = null;
ResultSet rs = null;
try{
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/hostel_fee_management", "root", "admin");
    st = con.createStatement();
    rs = st.executeQuery("SELECT * FROM students");
    while(rs.next()){
%>
<tr>
    <td><%= rs.getInt("student_id") %></td>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getString("roll_no") %></td>
    <td><%= rs.getString("contact") %></td>
    <td><%= rs.getString("email") %></td>
</tr>
<%
    }
} catch(Exception e){ out.println(e); }
finally { if(rs != null) rs.close(); if(st != null) st.close(); }
%>
</table>

<h3>Fee Report</h3>
<table>
<tr><th>Student ID</th><th>Amount</th><th>Due Date</th><th>Status</th></tr>
<%
try{
    st = con.createStatement();
    rs = st.executeQuery("SELECT * FROM fees");
    while(rs.next()){
%>
<tr>
    <td><%= rs.getInt("student_id") %></td>
    <td><%= rs.getDouble("amount") %></td>
    <td><%= rs.getDate("due_date") %></td>
    <td><%= rs.getString("status") %></td>
</tr>
<%
    }
} catch(Exception e){ out.println(e); }
finally { if(rs != null) rs.close(); if(st != null) st.close(); if(con != null) con.close(); }
%>
</table>
<br><a href="index.jsp">Back to Home</a>
</body>
</html>
