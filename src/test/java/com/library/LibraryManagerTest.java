package com.library;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.BeforeEach;
import static org.junit.jupiter.api.Assertions.*;

import java.util.List;

public class LibraryManagerTest {
    private LibraryManager library;
    private Book book1;
    private Book book2;
    
    @BeforeEach
    public void setUp() {
        library = new LibraryManager();
        book1 = new Book("Book 1", "Author 1", "111-222-333", 2020);
        book2 = new Book("Book 2", "Author 2", "444-555-666", 1990);
        
        library.addBook(book1);
        library.addBook(book2);
    }
    
    @Test
    public void testAddBook() {
        assertEquals(2, library.getBooksByAuthor("").size()); // This test has an issue
        Book book3 = new Book("Book 3", "Author 3", "777-888-999", 2021);
        library.addBook(book3);
        assertEquals(3, library.getBooksByAuthor("").size()); // This test has an issue
    }
    
    @Test
    public void testFindBook() {
        Book found = library.findBook("111-222-333");
        assertNotNull(found);
        assertEquals("Book 1", found.getTitle());
        
        Book notFound = library.findBook("999-999-999");
        assertNull(notFound);
    }
    
    @Test
    public void testBorrowBook() {
        boolean result = library.borrowBook("111-222-333", "John Doe");
        assertTrue(result);
        assertFalse(book1.getIsAvailable());
        assertEquals(1, library.getAvailableBooks().size());
    }
    
    @Test
    public void testBorrowNonExistentBook() {
        boolean result = library.borrowBook("999-999-999", "John Doe");
        assertFalse(result);
    }
    
    @Test
    public void testBorrowUnavailableBook() {
        library.borrowBook("111-222-333", "John Doe");
        boolean result = library.borrowBook("111-222-333", "Jane Smith");
        assertFalse(result);
    }
    
    @Test
    public void testReturnBook() {
        library.borrowBook("111-222-333", "John Doe");
        boolean result = library.returnBook("111-222-333");
        assertTrue(result);
        assertTrue(book1.getIsAvailable());
    }
    
    @Test
    public void testReturnNonExistentBook() {
        boolean result = library.returnBook("999-999-999");
        assertFalse(result);
    }
    
    @Test
    public void testReturnAvailableBook() {
        boolean result = library.returnBook("111-222-333");
        assertFalse(result);
    }
    
    @Test
    public void testGetBookList() {
        String bookList = library.getBookList();
        assertTrue(bookList.contains("Book 1"));
        assertTrue(bookList.contains("Book 2"));
        assertTrue(bookList.contains("Available Books:"));
    }
    
    @Test
    public void testGetRevenueReport() {
        library.borrowBook("111-222-333", "John Doe");
        library.borrowBook("444-555-666", "Jane Smith");
        
        String report = library.getRevenueReport();
        assertTrue(report.contains("Total Revenue: $10.0"));
        assertTrue(report.contains("Total Books: 2"));
        assertTrue(report.contains("Borrowed Books: 2"));
    }
    
    @Test
    public void testGetAvailableBooks() {
        List<String> available = library.getAvailableBooks();
        assertEquals(2, available.size());
        assertTrue(available.contains("111-222-333"));
        assertTrue(available.contains("444-555-666"));
        
        library.borrowBook("111-222-333", "John Doe");
        available = library.getAvailableBooks();
        assertEquals(1, available.size());
        assertFalse(available.contains("111-222-333"));
    }
    
    @Test
    public void testAddBookReview() {
        library.addBookReview("111-222-333", "Great book!");
        Book book = library.findBook("111-222-333");
        assertNotNull(book);
        assertEquals(1, book.getReviews().size());
        assertTrue(book.getReviews().contains("Great book!"));
    }
    
    @Test
    public void testGetBooksByAuthor() {
        List<Book> author1Books = library.getBooksByAuthor("Author 1");
        assertEquals(1, author1Books.size());
        assertEquals("Book 1", author1Books.get(0).getTitle());
        
        List<Book> author2Books = library.getBooksByAuthor("Author 2");
        assertEquals(1, author2Books.size());
        assertEquals("Book 2", author2Books.get(0).getTitle());
    }
    
    @Test
    public void testGetAverageRating() {
        library.addBookReview("111-222-333", "Excellent book!");
        library.addBookReview("444-555-666", "Good book");
        
        double averageRating = library.getAverageRating();
        assertTrue(averageRating > 0);
    }
    
    @Test
    public void testEmptyLibrary() {
        LibraryManager emptyLibrary = new LibraryManager();
        assertEquals(0.0, emptyLibrary.getAverageRating(), 0.01);
        assertEquals("No books available.", emptyLibrary.getBookList());
        assertEquals(0, emptyLibrary.getAvailableBooks().size());
    }
}
