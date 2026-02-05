<%@ page session="true" %>
<%
    // Redirect to login if session does not exist
    if(session.getAttribute("username") == null){
        response.sendRedirect("login.jsp");
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - Hostel & Fee Management</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(to right, #74ebd5, #ACB6E5);
            margin: 0;
            padding: 0;
        }
        header {
            background-color: #007BFF;
            color: white;
            padding: 20px;
            text-align: center;
        }
        nav {
            background-color: #f1f1f1;
            padding: 15px;
            text-align: center;
        }
        nav a {
            margin: 0 15px;
            text-decoration: none;
            color: #007BFF;
            font-weight: bold;
        }
        nav a:hover {
            color: #0056b3;
        }
        main {
            padding: 20px;
            text-align: center;
        }
        h2 {
            color: #333;
        }
    </style>
</head>
<body>
    <header>
        <h1>Hostel & Fee Management System</h1>
    </header>

    <nav>
        <a href="registerStudent.jsp">Register Student</a>
        <a href="hostelDetails.jsp">Hostel Details</a>
        <a href="allocateRoom.jsp">Allocate Room</a>
        <a href="feePayment.jsp">Fee Payment</a>
        <a href="feeStatus.jsp">Fee Status</a>
        <a href="report.jsp">Reports</a>
        <a href="logout.jsp">Logout</a>
    </nav>

    <main>
        <h2>Welcome, <%= session.getAttribute("username") %>!</h2>
        <p>Use the navigation links above to manage students, hostels, rooms, and fees.</p>
    </main>
</body>
</html>
