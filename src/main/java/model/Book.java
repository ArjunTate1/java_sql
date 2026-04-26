package model;

import java.sql.Date;

public class Book {
    private int    bookId;
    private String title;
    private String author;
    private String category;
    private String isbn;
    private int    quantity;
    private int    available;
    private Date   addedDate;

    public int    getBookId()               { return bookId; }
    public void   setBookId(int bookId)     { this.bookId = bookId; }
    public String getTitle()                { return title; }
    public void   setTitle(String title)    { this.title = title; }
    public String getAuthor()               { return author; }
    public void   setAuthor(String author)  { this.author = author; }
    public String getCategory()             { return category; }
    public void   setCategory(String c)     { this.category = c; }
    public String getIsbn()                 { return isbn; }
    public void   setIsbn(String isbn)      { this.isbn = isbn; }
    public int    getQuantity()             { return quantity; }
    public void   setQuantity(int q)        { this.quantity = q; }
    public int    getAvailable()            { return available; }
    public void   setAvailable(int a)       { this.available = a; }
    public Date   getAddedDate()            { return addedDate; }
    public void   setAddedDate(Date d)      { this.addedDate = d; }
}
