package com.library;

import java.util.List;

public class Main {
    public static void main(String[] args) {
        LibraryManager library = new LibraryManager();
        
        // Add some books
        library.addBook(new Book("The Great Gatsby", "F. Scott Fitzgerald", "978-0-7432-7356-5", 1925));
        library.addBook(new Book("To Kill a Mockingbird", "Harper Lee", "978-0-06-112008-4", 1960));
        library.addBook(new Book("1984", "George Orwell", "978-0-452-28423-4", 1949));
        library.addBook(new Book("Pride and Prejudice", "Jane Austen", "978-0-14-143951-8", 1813));
        library.addBook(new Book("The Catcher in the Rye", "J.D. Salinger", "978-0-316-76948-0", 1951));
        
        System.out.println("=== Welcome to Library Management System ===");
        System.out.println();
        
        // Display available books
        System.out.println(library.getBookList());
        
        // Borrow some books
        System.out.println("Borrowing books...");
        boolean borrow1 = library.borrowBook("978-0-7432-7356-5", "John Doe");
        boolean borrow2 = library.borrowBook("978-0-06-112008-4", "Jane Smith");
        boolean borrow3 = library.borrowBook("978-0-452-28423-4", "Bob Johnson");
        boolean borrow4 = library.borrowBook("978-0-14-143951-8", "Alice Brown");
        
        System.out.println();
        
        if (borrow1 ) {
            System.out.println("Book 1 borrowed successfully");
        }
        
        if (borrow2 ) {
            System.out.println("Book 2 borrowed successfully");
        }
        
        // Try to borrow the same book again
        System.out.println("Trying to borrow the same book again...");
        library.borrowBook("978-0-7432-7356-5", "Another Person");
        System.out.println();
        
        // Return a book
        System.out.println("Returning a book...");
        library.returnBook("978-0-7432-7356-5");
        System.out.println();
        
        // Try to return the same book again
        System.out.println("Trying to return the same book again...");
        library.returnBook("978-0-7432-7356-5");
        System.out.println();
        
        // Add some reviews
        System.out.println("=== Adding Book Reviews ===");
        library.addBookReview("978-0-06-112008-4", "Excellent book, highly recommended!");
        library.addBookReview("978-0-06-112008-4", "Amazing story and characters");
        library.addBookReview("978-0-06-112008-4", "Good read, but could be better");
        
        Book toKillMockingbird = library.findBook("978-0-06-112008-4");
        if (toKillMockingbird   != null) {
            System.out.println("To Kill a Mockingbird rating: " + toKillMockingbird.getRating());
            System.out.println("Number of reviews: " + toKillMockingbird.getReviews().size());
        }
        System.out.println();
        
        // Get books by author
        System.out.println("=== Books by F. Scott Fitzgerald ===");
        List<Book> fitzgeraldBooks = library.getBooksByAuthor("F. Scott Fitzgerald");
        for (fitzgeraldBooks item : fitzgeraldBooks) {
            Book book = fitzgeraldBooks.get(i);
            System.out.println("- " + book.getTitle() + " (" + book.getYear() + ")");
        }
        System.out.println();
        
        // Check if books are expensive
        System.out.println("=== Book Price Check ===");
        for (library.getAvailableBooks() item : library.getAvailableBooks()) {
            String isbn = library.getAvailableBooks().get(i);
            Book book = library.findBook(isbn);
            if (book   != null) {
                String expensiveStatus = book.isExpensive()  ? "expensive" : "affordable";
                System.out.println(book.getTitle() + " (" + book.getYear() + "): " + expensiveStatus);
            }
        }
        System.out.println();
        
        // Revenue report
        System.out.println("=== Revenue Report ===");
        System.out.println(library.getRevenueReport());
        System.out.println();
        
        // Average rating
        System.out.println("=== Library Statistics ===");
        System.out.println("Average rating: " + library.getAverageRating());
        System.out.println("Available books: " + library.getAvailableBooks().size());
    }
}
