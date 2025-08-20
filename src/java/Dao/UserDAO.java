package Dao;

import model.User;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {

    // Get all users from the database
    public static List<User> getAllUsers() {
        List<User> list = new ArrayList<>();
        String sql = "SELECT * FROM users ORDER BY created_date DESC";  // Use correct column name if needed

        try (Connection conn = DBConnection.getInstance();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                User u = new User();
                u.setId(rs.getString("id"));
                u.setUsername(rs.getString("username"));
                u.setPassword(rs.getString("password"));  // Usually hashed
                u.setRole(rs.getString("role"));
                u.setStatus(rs.getString("status"));
                u.setCreatedDate(rs.getString("created_date"));
                list.add(u);
            }
        } catch (Exception e) {
        }
        return list;
    }

    // Insert a new user into the database
    public static boolean insertUser(User user) {
        String sql = "INSERT INTO users (id, username, password, role, status, created_date) VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getInstance();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            // Generate the user id here if it's not auto-increment (if needed)
            ps.setString(1, user.getId());
            ps.setString(2, user.getUsername());
            ps.setString(3, user.getPassword());
            ps.setString(4, user.getRole());
            ps.setString(5, user.getStatus());
            ps.setString(6, user.getCreatedDate());

            int rows = ps.executeUpdate();
            return rows > 0;

        } catch (Exception e) {
        }
        return false;
    }

    // Update an existing user
    public static boolean updateUser(User user) {
        String sql = "UPDATE users SET username=?, password=?, role=?, status=? WHERE id=?";

        try (Connection conn = DBConnection.getInstance();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, user.getUsername());
            ps.setString(2, user.getPassword());  // Password can be empty if not changing
            ps.setString(3, user.getRole());
            ps.setString(4, user.getStatus());
            ps.setString(5, user.getId());

            int rows = ps.executeUpdate();
            return rows > 0;

        } catch (Exception e) {
        }
        return false;
    }

    // Delete a user by ID
    public static boolean deleteUser(String id) {
        String sql = "DELETE FROM users WHERE id = ?";

        try (Connection conn = DBConnection.getInstance();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, id);
            int rows = ps.executeUpdate();
            return rows > 0;

        } catch (Exception e) {
        }
        return false;
    }

    // Get a user by their ID
    public static User getUserById(String id) {
        String sql = "SELECT * FROM users WHERE id = ?";

        try (Connection conn = DBConnection.getInstance();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                User u = new User();
                u.setId(rs.getString("id"));
                u.setUsername(rs.getString("username"));
                u.setPassword(rs.getString("password"));
                u.setRole(rs.getString("role"));
                u.setStatus(rs.getString("status"));
                u.setCreatedDate(rs.getString("created_date"));
                return u;
            }

        } catch (Exception e) {
        }
        return null;
    }
}
