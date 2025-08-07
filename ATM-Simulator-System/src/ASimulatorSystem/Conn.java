package ASimulatorSystem;

import java.sql.*;  
import javax.swing.JOptionPane;

public class Conn{
    Connection c;
    Statement s;
    public Conn(){  
        try{  
            Class.forName("com.mysql.cj.jdbc.Driver");  
            c =DriverManager.getConnection("jdbc:mysql://localhost:3306/bankmanagementsystem?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC","root","root");    
            s =c.createStatement(); 
            System.out.println("Database connected successfully!");
            
        }catch(Exception e){ 
            System.out.println("Database connection failed: " + e);
            JOptionPane.showMessageDialog(null, "Database connection failed. Please set up MySQL first.\nError: " + e.getMessage(), "Database Error", JOptionPane.ERROR_MESSAGE);
        }  
    }  
}  
