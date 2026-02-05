import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.util.Scanner;

public class Delete {
    public static void main(String[] args) {
        String url = "jdbc:mysql://localhost:3306/aia"; // Database name
        String user = "root";                           // MySQL username
        String password = "admin";                      // MySQL password
        String query = "Delete from student where mobile=?";
        Scanner sc=new Scanner(System.in);
        System.out.println("Enter mobile Number ot Delete");
        String mob=sc.next();
        try
        {
            // 1️⃣ Load the driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            // 2️⃣ Establish connection
            Connection conn = DriverManager.getConnection(url, user, password);
            System.out.println("Connected to database successfully!");
            // 3️⃣ Prepare statement for insertion
            PreparedStatement pstmt = conn.prepareStatement(query);
            pstmt.setString(1,mob);
            int rows=pstmt.executeUpdate();
            if(rows>0)
                System.out.println("Record Deleted ");
            else
                System.out.println("Error in Deletion");


        }
        catch (Exception e)
        {
            System.out.println(e.getMessage());
        }
    }
}