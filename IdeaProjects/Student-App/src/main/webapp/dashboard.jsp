<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Students Profile Dashboard</title>
  <link rel="stylesheet" href="style1.css">
</head>
<body>
  <div class="dashboard">
    <!-- Sidebar -->
    <div class="sidebar">
      <h2>Dashboard</h2>
      <ul>
        <li><a href="#">Profile</a></li>
        <li><a href="#">Attendance</a></li>
        <li><a href="#">Grades</a></li>
        <li><a href="#">Courses</a></li>
        <li><a href="#">Settings</a></li>
        <li><a href="logout.jsp">Logout</a></li>
      </ul>
    </div>

    <!-- Main Content -->
    <div class="main-content">
      <header>
        <h1>Students Profile</h1>
      </header>

      <section class="profile-card">
        <img src="students.png" alt="Students Photo" class="profile-pic">
        <div class="info">
          <h2>Ankit Kumar Gautam</h2>
          <p><strong>Roll No:</strong> 21CSE045</p>
          <p><strong>Branch:</strong> Computer Science & Engineering </p>
          <p><strong>Email:</strong> abhishek@example.com</p>
          <p><strong>Mobile:</strong>
                       <%
                       String mob=(String) session.getAttribute("smob");
                       out.print(mob);

                       if (session.getAttribute("smob") == null) {
                           response.sendRedirect("login.jsp");
                       }


                       %>
                     </p>
        </div>
      </section>

      <section class="academic-info">
        <h2>Academic Details</h2>
        <table>
          <tr>
            <th>Semester</th>
            <th>CGPA</th>
            <th>Status</th>
          </tr>
          <tr>
            <td>Sem 1</td>
            <td>8.7</td>
            <td>Pass</td>
          </tr>
          <tr>
            <td>Sem 2</td>
            <td>8.9</td>
            <td>Pass</td>
          </tr>
          <tr>
            <td>Sem 3</td>
            <td>9.1</td>
            <td>Pass</td>
          </tr>
        </table>
      </section>

      <section class="progress">
        <h2>Progress Overview</h2>
        <div class="progress-bar">
          <div class="progress-fill" style="width: 82%;">82%</div>
        </div>
      </section>
    </div>
  </div>
</body>
</html>