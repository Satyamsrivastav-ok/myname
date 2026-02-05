<%@ page import="java.sql.*" %>
<%
         String n,m,a,p;
        n=request.getParameter("t1");
        a=request.getParameter("t2");
        m=request.getParameter("t3");
        p=request.getParameter("t4");
        String url = "jdbc:mysql://localhost:3306/aia"; // Database name
        String user = "root";                           // MySQL username
        String password = "admin";                      // MySQL password
        String query = "INSERT INTO students (name, mobile, address,password) VALUES (?, ?, ?, ?)";

        try
        {
            // 1️⃣ Load the driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            // 2️⃣ Establish connection
            Connection conn = DriverManager.getConnection(url, user, password);
            out.println("Connected to database successfully!");
            // 3️⃣ Prepare statement for insertion
            PreparedStatement pstmt = conn.prepareStatement(query);
            pstmt.setString(1,n);
            pstmt.setString(2,m);
            pstmt.setString(3,a);
            pstmt.setString(4,p);
            int rows=pstmt.executeUpdate();
            if(rows>0)
                response.sendRedirect("login.jsp");
            else
               out.println("Error in Registration");


        }
        catch (Exception e)
        {
           // out.println(e.getMessage());
        }
%>