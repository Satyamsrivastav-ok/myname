import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;

//TIP To <b>Run</b> code, press <shortcut actionId="Run"/> or
// click the <icon src="AllIcons.Actions.Execute"/> icon in the gutter.
public class Main {
    public static void main(String[] args) {
        String url = "jdbc:mysql://localhost:3306/aia";
        String user = "root";
        String password = "admin";

        try
        {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection conn = DriverManager.getConnection(url,user,password);
            System.out.println("Connected to database successfully");
            //3
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("select * FROM students");
            //4
            while(rs.next())
            {
                System.out.println(rs.getString("name")+" "+rs.getString("address")+" "+rs.getString("mobile"));
            }


        }catch (Exception e)
        {
            System.out.println(e.getMessage());
        }
    }
}