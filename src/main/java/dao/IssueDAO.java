package dao;

import model.Issue;
import java.sql.*;
import java.util.*;
import java.sql.Date;

public class IssueDAO {

    /**
     * Issue a book to a student.
     * Uses a DB transaction: inserts issue record + decrements available.
     * Returns false if book is not available (available = 0).
     */
    public boolean issueBook(int userId, int bookId, String returnDate) {
        Connection con = null;
        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false);

            // Step 1: Insert issue record
            String ins = "INSERT INTO issue_books "
                       + "(user_id, book_id, issue_date, return_date, status) "
                       + "VALUES (?, ?, CURDATE(), ?, 'issued')";
            PreparedStatement ps1 = con.prepareStatement(ins);
            ps1.setInt(1, userId);
            ps1.setInt(2, bookId);
            ps1.setString(3, returnDate);
            ps1.executeUpdate();

            // Step 2: Decrement available (only if available > 0)
            String upd = "UPDATE books SET available = available - 1 "
                       + "WHERE book_id = ? AND available > 0";
            PreparedStatement ps2 = con.prepareStatement(upd);
            ps2.setInt(1, bookId);
            int rows = ps2.executeUpdate();
            if (rows == 0) {
                con.rollback(); // No copies available
                return false;
            }

            con.commit();
            return true;

        } catch (SQLException e) {
            if (con != null) try { con.rollback(); } catch (SQLException ex) {}
            e.printStackTrace();
            return false;
        } finally {
            if (con != null) try { con.close(); } catch (SQLException e) {}
        }
    }

    /**
     * Return a book.
     * Calculates fine: Rs 5 per day past due date.
     * Creates a payment record if fine > 0.
     */
    public boolean returnBook(int issueId) {
        Connection con = null;
        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false);

            // Step 1: Fetch issue record
            String sel = "SELECT * FROM issue_books WHERE issue_id = ?";
            PreparedStatement ps = con.prepareStatement(sel);
            ps.setInt(1, issueId);
            ResultSet rs = ps.executeQuery();
            if (!rs.next()) { con.rollback(); return false; }

            Date dueDate   = rs.getDate("return_date");
            int  bookId    = rs.getInt("book_id");
            Date today     = new Date(System.currentTimeMillis());

            // Step 2: Calculate fine
            long diffMs   = today.getTime() - dueDate.getTime();
            long overDays = diffMs / (1000L * 60 * 60 * 24);
            double fine   = (overDays > 0) ? overDays * 5.0 : 0.0;

            // Step 3: Update issue record
            String upd = "UPDATE issue_books "
                       + "SET actual_return = CURDATE(), fine = ?, "
                       + "status = 'returned' WHERE issue_id = ?";
            PreparedStatement ps2 = con.prepareStatement(upd);
            ps2.setDouble(1, fine);
            ps2.setInt(2, issueId);
            ps2.executeUpdate();

            // Step 4: Restore book availability
            String upd2 = "UPDATE books SET available = available + 1 "
                        + "WHERE book_id = ?";
            PreparedStatement ps3 = con.prepareStatement(upd2);
            ps3.setInt(1, bookId);
            ps3.executeUpdate();

            // Step 5: Create payment record if fine > 0
            if (fine > 0) {
                String pay = "INSERT INTO payments (issue_id, amount, status) "
                           + "VALUES (?, ?, 'pending')";
                PreparedStatement ps4 = con.prepareStatement(pay);
                ps4.setInt(1, issueId);
                ps4.setDouble(2, fine);
                ps4.executeUpdate();
            }

            con.commit();
            return true;

        } catch (SQLException e) {
            if (con != null) try { con.rollback(); } catch (SQLException ex) {}
            e.printStackTrace();
            return false;
        } finally {
            if (con != null) try { con.close(); } catch (SQLException e) {}
        }
    }

    // Get all issues (with user name and book title via JOIN)
    public List<Issue> getAllIssues() {
        List<Issue> list = new ArrayList<>();
        String sql = "SELECT ib.*, u.name AS uname, b.title AS btitle "
                   + "FROM issue_books ib "
                   + "JOIN users u ON ib.user_id = u.user_id "
                   + "JOIN books b ON ib.book_id = b.book_id "
                   + "ORDER BY ib.issue_id DESC";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                Issue i = mapIssue(rs);
                list.add(i);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    // Get issues for a specific student
    public List<Issue> getIssuesByUser(int userId) {
        List<Issue> list = new ArrayList<>();
        String sql = "SELECT ib.*, u.name AS uname, b.title AS btitle "
                   + "FROM issue_books ib "
                   + "JOIN users u ON ib.user_id = u.user_id "
                   + "JOIN books b ON ib.book_id = b.book_id "
                   + "WHERE ib.user_id = ? ORDER BY ib.issue_id DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapIssue(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    // Count currently issued books
    public int countIssued() {
        String sql = "SELECT COUNT(*) FROM issue_books WHERE status='issued'";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    // Count overdue books
    public int countOverdue() {
        String sql = "SELECT COUNT(*) FROM issue_books "
                   + "WHERE status='issued' AND return_date < CURDATE()";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    // Private helper: map ResultSet row to Issue object
    private Issue mapIssue(ResultSet rs) throws SQLException {
        Issue i = new Issue();
        i.setIssueId(rs.getInt("issue_id"));
        i.setUserId(rs.getInt("user_id"));
        i.setBookId(rs.getInt("book_id"));
        i.setUserName(rs.getString("uname"));
        i.setBookTitle(rs.getString("btitle"));
        i.setIssueDate(rs.getDate("issue_date"));
        i.setReturnDate(rs.getDate("return_date"));
        i.setActualReturn(rs.getDate("actual_return"));
        i.setFine(rs.getDouble("fine"));
        i.setStatus(rs.getString("status"));
        return i;
    }
}
