package com.bda.library.entity;

import jakarta.persistence.*;
import jakarta.validation.constraints.*;

/**
 * Book entity — represents a book in the library.
 * Has a many-to-one relationship with Author.
 */
@Entity
@Table(name = "books")
public class Book {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @NotBlank(message = "Title is required")
    @Size(max = 200, message = "Title must be under 200 characters")
    @Column(nullable = false, length = 200)
    private String title;

    @NotBlank(message = "ISBN is required")
    @Size(max = 20, message = "ISBN must be under 20 characters")
    @Column(nullable = false, unique = true, length = 20)
    private String isbn;

    @Min(value = 0, message = "Price must be non-negative")
    @Column(nullable = false)
    private double price;

    @Size(max = 100, message = "Genre must be under 100 characters")
    @Column(length = 100)
    private String genre;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "author_id", nullable = false)
    private Author author;

    // ── Constructors ──────────────────────────────────────────────
    public Book() {
    }

    public Book(String title, String isbn, double price, String genre, Author author) {
        this.title = title;
        this.isbn = isbn;
        this.price = price;
        this.genre = genre;
        this.author = author;
    }

    // ── Getters & Setters ─────────────────────────────────────────
    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getIsbn() {
        return isbn;
    }

    public void setIsbn(String isbn) {
        this.isbn = isbn;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getGenre() {
        return genre;
    }

    public void setGenre(String genre) {
        this.genre = genre;
    }

    public Author getAuthor() {
        return author;
    }

    public void setAuthor(Author author) {
        this.author = author;
    }

    @Override
    public String toString() {
        return "Book{id=" + id + ", title='" + title + "', isbn='" + isbn + "'}";
    }
}
