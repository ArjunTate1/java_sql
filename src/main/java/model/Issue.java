package model;

import java.sql.Date;

public class Issue {
    private int    issueId;
    private int    userId;
    private int    bookId;
    private String userName;   // joined from users table
    private String bookTitle;  // joined from books table
    private Date   issueDate;
    private Date   returnDate;
    private Date   actualReturn;
    private double fine;
    private String status;

    public int    getIssueId()                 { return issueId; }
    public void   setIssueId(int issueId)      { this.issueId = issueId; }
    public int    getUserId()                  { return userId; }
    public void   setUserId(int userId)        { this.userId = userId; }
    public int    getBookId()                  { return bookId; }
    public void   setBookId(int bookId)        { this.bookId = bookId; }
    public String getUserName()                { return userName; }
    public void   setUserName(String n)        { this.userName = n; }
    public String getBookTitle()               { return bookTitle; }
    public void   setBookTitle(String t)       { this.bookTitle = t; }
    public Date   getIssueDate()               { return issueDate; }
    public void   setIssueDate(Date d)         { this.issueDate = d; }
    public Date   getReturnDate()              { return returnDate; }
    public void   setReturnDate(Date d)        { this.returnDate = d; }
    public Date   getActualReturn()            { return actualReturn; }
    public void   setActualReturn(Date d)      { this.actualReturn = d; }
    public double getFine()                    { return fine; }
    public void   setFine(double fine)         { this.fine = fine; }
    public String getStatus()                  { return status; }
    public void   setStatus(String status)     { this.status = status; }
}