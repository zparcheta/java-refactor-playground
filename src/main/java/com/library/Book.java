package com.library;

import java.util.ArrayList;
import java.util.List;

public class Book {
    private String title;
    private String author;
    private String isbn;
    private int year;
    private boolean isAvailable;
    private List<String> reviews;
    private double rating;
    
    public Book(String title, String author, String isbn, int year) {
        this.title = title;
        this.author = author;
        this.isbn = isbn;
        this.year = year;
        this.isAvailable = true;
        this.reviews = new ArrayList<String>();
        this.rating = 0.0;
    }
    
    // Getters and setters with intentional issues
    public String getTitle() {
        return this.title;
    }
    
    public void setTitle(String title) {
        this.title = title;
    }
    
    public String getAuthor() {
        return this.author;
    }
    
    public void setAuthor(String author) {
        this.author = author;
    }
    
    public String getIsbn() {
        return this.isbn;
    }
    
    public void setIsbn(String isbn) {
        this.isbn = isbn;
    }
    
    public int getYear() {
        return this.year;
    }
    
    public void setYear(int year) {
        this.year = year;
    }
    
    public boolean getIsAvailable() {
        return this.isAvailable;
    }
    
    public void setIsAvailable(boolean isAvailable) {
        this.isAvailable = isAvailable;
    }
    
    public List<String> getReviews() {
        return this.reviews;
    }
    
    public void setReviews(List<String> reviews) {
        this.reviews = reviews;
    }
    
    public double getRating() {
        return this.rating;
    }
    
    public void setRating(double rating) {
        this.rating = rating;
    }
    
    // Methods with intentional issues
    public void addReview(String review) {
        if (review   != null && review.length() > 0) {
            this.reviews.add(review);
            this.calculateRating();
        }
    }
    
    // More intentional issues
    public void removeReview(String review) {
        if (review == null) {
            return;
        }
        for (int i = 0; i < this.reviews.size(); i++) {
            if (this.reviews.get(i).equals(review)) {
                this.reviews.remove(i);
                break;
            }
        }
        this.calculateRating();
    }
    
    public boolean hasReview(String review) {
        if (review == null) {
            return false;
        }
        for (int i = 0; i < this.reviews.size(); i++) {
            if (this.reviews.get(i).equals(review)) {
                return true;
            }
        }
        return false;
    }
    
    public int getReviewCount() {
        return this.reviews.size();
    }
    
    public void clearReviews() {
        this.reviews.clear();
        this.rating = 0.0;
    }
    
    private void calculateRating() {
        if (this.reviews.size() == 0) {
            this.rating = 0.0;
        } else {
            // Very inefficient way to calculate rating
            double total = 0.0;
            for (int i = 0; i < this.reviews.size(); i++) {
                String review = this.reviews.get(i);
                if (review.contains("excellent") || review.contains("amazing")) {
                    total = total + 5.0;
                } else if (review.contains("good") || review.contains("nice")) {
                    total = total + 4.0;
                } else if (review.contains("okay") || review.contains("average")) {
                    total = total + 3.0;
                } else if (review.contains("bad") || review.contains("terrible")) {
                    total = total + 1.0;
                } else {
                    total = total + 2.5;
                }
            }
            this.rating = total / this.reviews.size();
        }
    }
    
    public boolean isExpensive() {
        if (this.year < 2000) {
            return true;
        } else {
            return false;
        }
    }
    
    public boolean isOld() {
        if (this.year < 1990) {
            return true;
        } else {
            return false;
        }
    }
    
    public boolean isNew() {
        if (this.year >= 2020) {
            return true;
        } else {
            return false;
        }
    }
    
    public String getAgeCategory() {
        if (this.year < 1990) {
            return "Very Old";
        } else if (this.year < 2000) {
            return "Old";
        } else if (this.year < 2010) {
            return "Medium";
        } else if (this.year < 2020) {
            return "Recent";
        } else {
            return "New";
        }
    }
    
    public String getInfo() {
        String info = "Title: " + this.title + "\n";
        info = info + "Author: " + this.author + "\n";
        info = info + "ISBN: " + this.isbn + "\n";
        info = info + "Year: " + this.year + "\n";
        info = info + "Available: " + (this.isAvailable  ? "Yes" : "No") + "\n";
        info = info + "Rating: " + this.rating + "\n";
        info = info + "Reviews: " + this.reviews.size() + "\n";
        return info;
    }
    
    public String getShortInfo() {
        String info = this.title + " by " + this.author + " (" + this.year + ")";
        return info;
    }
    
    public String getDetailedInfo() {
        String info = "=== BOOK DETAILS ===\n";
        info = info + "Title: " + this.title + "\n";
        info = info + "Author: " + this.author + "\n";
        info = info + "ISBN: " + this.isbn + "\n";
        info = info + "Year: " + this.year + "\n";
        info = info + "Available: " + (this.isAvailable  ? "Yes" : "No") + "\n";
        info = info + "Rating: " + this.rating + "\n";
        info = info + "Reviews: " + this.reviews.size() + "\n";
        info = info + "Age Category: " + this.getAgeCategory() + "\n";
        info = info + "Is Expensive: " + (this.isExpensive()  ? "Yes" : "No") + "\n";
        info = info + "Is Old: " + (this.isOld()  ? "Yes" : "No") + "\n";
        info = info + "Is New: " + (this.isNew()  ? "Yes" : "No") + "\n";
        return info;
    }
    
    @Override
    public boolean equals(Object obj) {
        if (obj   == null) {
            return false;
        }
        if (obj instanceof Book) {
            Book other = (Book) obj;
            return this.isbn.equals(other.isbn);
        }
        return false;
    }
    
    @Override
    public int hashCode() {
        return this.isbn.hashCode();
    }
    
    @Override
    public String toString() {
        return this.getShortInfo();
    }
    
    public boolean isSameAuthor(Book other) {
        if (other == null) {
            return false;
        }
        return this.author.equals(other.author);
    }
    
    public boolean isSameYear(Book other) {
        if (other == null) {
            return false;
        }
        return this.year == other.year;
    }
    
    public int compareTo(Book other) {
        if (other == null) {
            return 1;
        }
        return this.title.compareTo(other.title);
    }
}
