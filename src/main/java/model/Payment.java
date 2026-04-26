package model;

import java.sql.Timestamp;

public class Payment {
    private int       paymentId;
    private int       issueId;
    private double    amount;
    private Timestamp paymentDate;
    private String    status;
    private String    userName;   // joined
    private String    bookTitle;  // joined

    public int       getPaymentId()              { return paymentId; }
    public void      setPaymentId(int id)        { this.paymentId = id; }
    public int       getIssueId()                { return issueId; }
    public void      setIssueId(int id)          { this.issueId = id; }
    public double    getAmount()                 { return amount; }
    public void      setAmount(double a)         { this.amount = a; }
    public Timestamp getPaymentDate()            { return paymentDate; }
    public void      setPaymentDate(Timestamp t) { this.paymentDate = t; }
    public String    getStatus()                 { return status; }
    public void      setStatus(String s)         { this.status = s; }
    public String    getUserName()               { return userName; }
    public void      setUserName(String n)       { this.userName = n; }
    public String    getBookTitle()              { return bookTitle; }
    public void      setBookTitle(String t)      { this.bookTitle = t; }
}