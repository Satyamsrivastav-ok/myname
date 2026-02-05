import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.Scanner;

public class Update {
    public static void main(String[] args) {
        String url = "jdbc:mysql://localhost:3306/aia";
        String user = "root";        //MySQL username
        String password = "admin";   //MySQL passward
        String query = "Updata students set name=?,address=?,where mobile=?";
        Scanner sc = new Scanner(System.in);
        System.out.println("Enter Name to update:");
        String name = sc.next();
        System.out.println("Enter Mobile Number");
        String mob= sc.next();
        System.out.println("Enter Address to update:");
        String addr = sc.next();
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection conn = DriverManager.getConnection(url, user, password);
            System.out.println("Connected to database successfully!");
            //3
            PreparedStatement pstmt = conn.prepareStatement(query);
            pstmt.setString(1, name);
            pstmt.setString(2, addr);
            pstmt.setString(3, mob);
            int row=pstmt.executeUpdate();
            if(row>0)
                System.out.println("Record Updated");
            else
                System.out.println("Error in updating ");
        }catch (Exception e)
        {
            System.out.println(e.getMessage());
        }
    }
}

