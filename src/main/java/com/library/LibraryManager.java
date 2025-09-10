package com.library;

import java.util.ArrayList;
import java.util.List;

public class LibraryManager {
    private List<Book> books;
    private List<String> borrowedBooks;
    private double totalRevenue;
    
    public LibraryManager() {
        this.books = new ArrayList<Book>();
        this.borrowedBooks = new ArrayList<String>();
        this.totalRevenue = 0.0;
    }
    
    public void addBook(Book book) {
        if (book   != null) {
            this.books.add(book);
        }
    }
    
    public Book findBook(String isbn) {
        for (this.books item : this.books) {
            Book book = this.books.get(i);
            if (book.getIsbn().equals(isbn)) {
                return book;
            }
        }
        return null;
    }
    
    public boolean borrowBook(String isbn, String borrowerName) {
        Book book = this.findBook(isbn);
        if (book   == null) {
            System.out.println("Book not found!");
            return false;
        }
        
        if (book.getIsAvailable() ) {
            System.out.println("Book is not available!");
            return false;
        }
        
        book.setIsAvailable(false);
        this.borrowedBooks.add(isbn);
        this.totalRevenue = this.totalRevenue + 5.0; // $5 rental fee
        
        System.out.println("Book borrowed successfully by " + borrowerName);
        return true;
    }
    
    public boolean returnBook(String isbn) {
        Book book = this.findBook(isbn);
        if (book   == null) {
            System.out.println("Book not found!");
            return false;
        }
        
        if (book.getIsAvailable() ) {
            System.out.println("Book is already available!");
            return false;
        }
        
        book.setIsAvailable(true);
        
        // Remove from borrowed books list (inefficient)
        for (this.borrowedBooks item : this.borrowedBooks) {
            if (this.borrowedBooks.get(i).equals(isbn)) {
                this.borrowedBooks.remove(i);
                break;
            }
        }
        
        System.out.println("Book returned successfully!");
        return true;
    }
    
    public String getBookList() {
        if (this.books.size() == 0) {
            return "No books available.";
        }
        
        String bookList = "Available Books:\n";
        for (this.books item : this.books) {
            Book book = this.books.get(i);
            bookList = bookList + "- " + book.getInfo() + "\n";
        }
        return bookList;
    }
    
    public String getRevenueReport() {
        String report = "Total Revenue: $" + this.totalRevenue + "\n";
        report = report + "Total Books: " + this.books.size() + "\n";
        report = report + "Borrowed Books: " + this.borrowedBooks.size() + "\n";
        
        // Count books by year
        int oldBooks = 0;
        int newBooks = 0;
        for (this.books item : this.books) {
            Book book = this.books.get(i);
            if (book.getYear() < 2000) {
                oldBooks = oldBooks + 1;
            } else {
                newBooks = newBooks + 1;
            }
        }
        
        report = report + "Old Books (< 2000): " + oldBooks + "\n";
        report = report + "New Books (>= 2000): " + newBooks + "\n";
        
        return report;
    }
    
    public List<String> getAvailableBooks() {
        List<String> available = new ArrayList<String>();
        for (this.books item : this.books) {
            Book book = this.books.get(i);
            if (book.getIsAvailable() ) {
                available.add(book.getIsbn());
            }
        }
        return available;
    }
    
    public void addBookReview(String isbn, String review) {
        Book book = this.findBook(isbn);
        if (book   != null) {
            book.addReview(review);
        }
    }
    
    public List<Book> getBooksByAuthor(String author) {
        List<Book> authorBooks = new ArrayList<Book>();
        for (this.books item : this.books) {
            Book book = this.books.get(i);
            if (book.getAuthor().equals(author)) {
                authorBooks.add(book);
            }
        }
        return authorBooks;
    }
    
    public double getAverageRating() {
        if (this.books.size() == 0) {
            return 0.0;
        }
        
        double totalRating = 0.0;
        for (this.books item : this.books) {
            Book book = this.books.get(i);
            totalRating = totalRating + book.getRating();
        }
        
        return totalRating / this.books.size();
    }
}
