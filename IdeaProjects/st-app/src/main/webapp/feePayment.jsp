<%@ page import="java.sql.*" %>
<%@ page session="true" %>
<%
if(session.getAttribute("username") == null){
    response.sendRedirect("login.jsp");
}
%>
<html>
<head>
    <title>Fee Payment</title>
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
<h2>Fee Payment</h2>
<form method="post">
    Student ID: <input type="number" name="student_id" required><br>
    Amount: <input type="number" name="amount" step="0.01" required><br>
    Due Date: <input type="date" name="due_date" required><br>
    Status:
    <select name="status" required>
        <option value="Paid">Paid</option>
        <option value="Pending">Pending</option>
    </select><br><br>
    <input type="submit" value="Add Payment">
</form>

<%
String student_id = request.getParameter("student_id");
String amount = request.getParameter("amount");
String due_date = request.getParameter("due_date");
String status = request.getParameter("status");

if(student_id != null) {
    Connection con = null;
    PreparedStatement ps = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/hostel_fee_management", "root", "admin");
        ps = con.prepareStatement("INSERT INTO fees(student_id, amount, due_date, status) VALUES(?,?,?,?)");
        ps.setInt(1, Integer.parseInt(student_id));
        ps.setDouble(2, Double.parseDouble(amount));
        ps.setDate(3, java.sql.Date.valueOf(due_date));
        ps.setString(4, status);
        int i = ps.executeUpdate();
        if(i>0) out.println("<p>Fee Payment Added Successfully!</p>");
    } catch(Exception e){ out.println(e); }
    finally { if(ps != null) ps.close(); if(con != null) con.close(); }
}
%>
<br><a href="index.jsp">Back to Home</a>
</body>
</html>
