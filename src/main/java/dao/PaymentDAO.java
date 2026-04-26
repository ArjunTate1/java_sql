package dao;

import model.Payment;
import java.sql.*;
import java.util.*;

public class PaymentDAO {

    // Mark a fine as paid
    public boolean markPaid(int issueId) {
        String sql = "UPDATE payments SET status = 'paid' "
                   + "WHERE issue_id = ? AND status = 'pending'";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, issueId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    // Get all payments with user and book info
    public List<Payment> getAllPayments() {
        List<Payment> list = new ArrayList<>();
        String sql = "SELECT p.*, u.name AS uname, b.title AS btitle "
                   + "FROM payments p "
                   + "JOIN issue_books ib ON p.issue_id = ib.issue_id "
                   + "JOIN users u ON ib.user_id = u.user_id "
                   + "JOIN books b ON ib.book_id = b.book_id "
                   + "ORDER BY p.payment_id DESC";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                Payment p = new Payment();
                p.setPaymentId(rs.getInt("payment_id"));
                p.setIssueId(rs.getInt("issue_id"));
                p.setAmount(rs.getDouble("amount"));
                p.setPaymentDate(rs.getTimestamp("payment_date"));
                p.setStatus(rs.getString("status"));
                p.setUserName(rs.getString("uname"));
                p.setBookTitle(rs.getString("btitle"));
                list.add(p);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    // Total pending fines amount
    public double totalPendingFine() {
        String sql = "SELECT COALESCE(SUM(amount),0) FROM payments WHERE status='pending'";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getDouble(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }
}
