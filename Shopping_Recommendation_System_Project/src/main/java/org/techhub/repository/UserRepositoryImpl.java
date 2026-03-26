package org.techhub.repository;

import java.sql.*;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;
import org.techhub.model.User;

@Repository
public class UserRepositoryImpl implements UserRepository {

    @Override
    public User findByEmail(String email) {

        User user = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/shopping_recommentation_System",
                    "root",
                    "root");

            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM users WHERE email=?");

            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                user = new User();
                user.setUid(rs.getInt("uid"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setPassword(rs.getString("password"));
                user.setRole(rs.getString("role"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return user;
    }

	@Override
	public void save(User user) {
	        try {
	            Connection con = DriverManager.getConnection(
	                "jdbc:mysql://localhost:3306/shopping_recommentation_System",
	                "root", "root");

	            PreparedStatement ps = con.prepareStatement(
	                "insert into users(name,email,password,role) VALUES(?,?,?,?)");

	            ps.setString(1, user.getName());
	            ps.setString(2, user.getEmail());
	            ps.setString(3, user.getPassword());
	            ps.setString(4, user.getRole());

	            ps.executeUpdate();

	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	    }
	
	@Autowired
    private JdbcTemplate jdbcTemplate;


	@Override
    public User login(String email, String password) {
        String sql = "SELECT * FROM users WHERE email=? AND password=?";
        try {
            return jdbcTemplate.queryForObject(sql, new Object[]{email, password}, (rs, rowNum) -> {
                User user = new User();
                user.setUid(rs.getInt("uid"));      // ✅ make sure uid is fetched
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setRole(rs.getString("role"));
                user.setPassword(rs.getString("password")); // optional if not needed
                return user;
            });
        } catch (Exception e) {
            return null; // login failed
        }
    }
}