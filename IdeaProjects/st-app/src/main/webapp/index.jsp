<%@ page session="true" %>
<%
if(session.getAttribute("username") == null){
    response.sendRedirect("login.jsp");
}
%>
<html>
<head>
    <title>Hostel & Fee Management Dashboard</title>
    <style>
        body { font-family: Arial; background:#f0f2f5; text-align:center; }
        nav a { margin:10px; text-decoration:none; color:#007BFF; font-weight:bold; }
        nav a:hover { text-decoration:underline; }
    </style>
</head>
<body>
<h1>Welcome, <%= session.getAttribute("username") %>!</h1>
<nav>
    <a href="registerStudent.jsp">Register Student</a> |
    <a href="hostelDetails.jsp">Hostel Details</a> |
    <a href="allocateRoom.jsp">Allocate Room</a> |
    <a href="feePayment.jsp">Fee Payment</a> |
    <a href="feeStatus.jsp">Fee Status</a> |
    <a href="report.jsp">Reports</a> |
    <a href="logout.jsp">Logout</a>
</nav>
<hr>
<p>Use the links above to manage students, hostels, rooms, and fees.</p>
</body>
</html>
