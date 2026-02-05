import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.util.Scanner;

public class Insert {
    public static void main(String[] args) {
        String url = "jdbc:mysql://localhost:3306/aia";
        String user = "root";        //MySQL username
        String password = "admin";   //MySQL passward
        String query = "INSERT INTO students (name, mobile, address) VALUES (?, ?, ?)";
        Scanner sc = new Scanner(System.in);
        System.out.println("Enter Name:");
        String name = sc.next();
        System.out.println("Enter Mobile Number");
        String mob= sc.next();
        System.out.println("Enter Address");
        String addr = sc.next();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection conn = DriverManager.getConnection(url, user, password);
            System.out.println("Connected to database successfully!");
            //3
            PreparedStatement pstmt = conn.prepareStatement(query);
            pstmt.setString(1, name);
            pstmt.setString(2, mob);
            pstmt.setString(3, addr);
            int row=pstmt.executeUpdate();
            if(row>0)
                System.out.println("Record Inserted");
            else
                System.out.println("Record Not Inserted");
        }catch (Exception e)
        {
            System.out.println(e.getMessage());
        }
    }
}
