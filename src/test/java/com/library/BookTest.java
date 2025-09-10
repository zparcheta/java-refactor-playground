package com.library;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.BeforeEach;
import static org.junit.jupiter.api.Assertions.*;

import java.util.List;

public class BookTest {
    private Book book;
    
    @BeforeEach
    public void setUp() {
        book = new Book("Test Book", "Test Author", "123-456-789", 2020);
    }
    
    @Test
    public void testBookCreation() {
        assertEquals("Test Book", book.getTitle());
        assertEquals("Test Author", book.getAuthor());
        assertEquals("123-456-789", book.getIsbn());
        assertEquals(2020, book.getYear());
        assertTrue(book.getIsAvailable());
        assertEquals(0.0, book.getRating(), 0.01);
        assertEquals(0, book.getReviews().size());
    }
    
    @Test
    public void testAddReview() {
        book.addReview("Great book!");
        assertEquals(1, book.getReviews().size());
        assertTrue(book.getReviews().contains("Great book!"));
    }
    
    @Test
    public void testAddMultipleReviews() {
        book.addReview("Excellent book!");
        book.addReview("Amazing story");
        book.addReview("Good read");
        
        assertEquals(3, book.getReviews().size());
        assertTrue(book.getRating() > 0);
    }
    
    @Test
    public void testIsExpensive() {
        Book oldBook = new Book("Old Book", "Old Author", "111-222-333", 1990);
        Book newBook = new Book("New Book", "New Author", "444-555-666", 2020);
        
        assertTrue(oldBook.isExpensive());
        assertFalse(newBook.isExpensive());
    }
    
    @Test
    public void testEquals() {
        Book book1 = new Book("Title", "Author", "123-456-789", 2020);
        Book book2 = new Book("Different Title", "Different Author", "123-456-789", 1990);
        Book book3 = new Book("Title", "Author", "987-654-321", 2020);
        
        assertEquals(book1, book2); // Same ISBN
        assertNotEquals(book1, book3); // Different ISBN
        assertNotEquals(book1, null);
        assertNotEquals(book1, "Not a book");
    }
    
    @Test
    public void testHashCode() {
        Book book1 = new Book("Title", "Author", "123-456-789", 2020);
        Book book2 = new Book("Different Title", "Different Author", "123-456-789", 1990);
        
        assertEquals(book1.hashCode(), book2.hashCode());
    }
    
    @Test
    public void testGetInfo() {
        String info = book.getInfo();
        assertTrue(info.contains("Test Book"));
        assertTrue(info.contains("Test Author"));
        assertTrue(info.contains("123-456-789"));
        assertTrue(info.contains("2020"));
        assertTrue(info.contains("Yes"));
    }
    
    @Test
    public void testSetters() {
        book.setTitle("New Title");
        book.setAuthor("New Author");
        book.setYear(2021);
        book.setIsAvailable(false);
        
        assertEquals("New Title", book.getTitle());
        assertEquals("New Author", book.getAuthor());
        assertEquals(2021, book.getYear());
        assertFalse(book.getIsAvailable());
    }
}
