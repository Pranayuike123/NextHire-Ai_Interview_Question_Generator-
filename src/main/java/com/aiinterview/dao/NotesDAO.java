package com.aiinterview.dao;

import com.aiinterview.util.DBConnection;
import java.sql.*;
import java.util.*;

public class NotesDAO {
    
    // Get user notes
    public List<Map<String, Object>> getUserNotes(int userId) {
        List<Map<String, Object>> notes = new ArrayList<>();
        String sql = "SELECT * FROM notes WHERE user_id = ? ORDER BY created_at DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Map<String, Object> note = new HashMap<>();
                note.put("id", rs.getInt("id"));
                note.put("title", rs.getString("title"));
                note.put("content", rs.getString("content"));
                note.put("created_at", rs.getTimestamp("created_at"));
                notes.add(note);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return notes;
    }
    
    // Add new note
    public boolean addNote(int userId, String title, String content) {
        String sql = "INSERT INTO notes (user_id, title, content) VALUES (?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            pstmt.setString(2, title);
            pstmt.setString(3, content);
            
            return pstmt.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Delete note
    public boolean deleteNote(int noteId, int userId) {
        String sql = "DELETE FROM notes WHERE id = ? AND user_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, noteId);
            pstmt.setInt(2, userId);
            
            return pstmt.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Update note
    public boolean updateNote(int noteId, int userId, String title, String content) {
        String sql = "UPDATE notes SET title = ?, content = ?, updated_at = NOW() WHERE id = ? AND user_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, title);
            pstmt.setString(2, content);
            pstmt.setInt(3, noteId);
            pstmt.setInt(4, userId);
            
            return pstmt.executeUpdate() > 0;
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Get note by ID
    public Map<String, Object> getNoteById(int noteId, int userId) {
        String sql = "SELECT * FROM notes WHERE id = ? AND user_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, noteId);
            pstmt.setInt(2, userId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                Map<String, Object> note = new HashMap<>();
                note.put("id", rs.getInt("id"));
                note.put("title", rs.getString("title"));
                note.put("content", rs.getString("content"));
                note.put("created_at", rs.getTimestamp("created_at"));
                return note;
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
    
    // Search notes
    public List<Map<String, Object>> searchNotes(int userId, String keyword) {
        List<Map<String, Object>> notes = new ArrayList<>();
        String sql = "SELECT * FROM notes WHERE user_id = ? AND (title LIKE ? OR content LIKE ?) ORDER BY created_at DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            pstmt.setString(2, "%" + keyword + "%");
            pstmt.setString(3, "%" + keyword + "%");
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Map<String, Object> note = new HashMap<>();
                note.put("id", rs.getInt("id"));
                note.put("title", rs.getString("title"));
                note.put("content", rs.getString("content"));
                note.put("created_at", rs.getTimestamp("created_at"));
                notes.add(note);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return notes;
    }
}