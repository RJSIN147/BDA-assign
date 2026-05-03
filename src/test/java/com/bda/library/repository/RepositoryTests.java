package com.bda.library.repository;

import com.bda.library.dto.BookAuthorDTO;
import com.bda.library.entity.Author;
import com.bda.library.entity.Book;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;

import java.util.List;
import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;

/**
 * Unit tests for AuthorRepository and BookRepository.
 */
@DataJpaTest
class RepositoryTests {

    @Autowired
    private AuthorRepository authorRepository;

    @Autowired
    private BookRepository bookRepository;

    private Author savedAuthor;

    @BeforeEach
    void setUp() {
        bookRepository.deleteAll();
        authorRepository.deleteAll();
        savedAuthor = authorRepository.save(new Author("Test Author", "test@mail.com", "Indian"));
    }

    // ── Author Repository Tests ─────────────────────────────────

    @Test
    @DisplayName("Save and retrieve an author")
    void testSaveAndFindAuthor() {
        Optional<Author> found = authorRepository.findById(savedAuthor.getId());
        assertThat(found).isPresent();
        assertThat(found.get().getName()).isEqualTo("Test Author");
        assertThat(found.get().getEmail()).isEqualTo("test@mail.com");
    }

    @Test
    @DisplayName("Find all authors")
    void testFindAllAuthors() {
        authorRepository.save(new Author("Second Author", "second@mail.com", "American"));
        List<Author> authors = authorRepository.findAll();
        assertThat(authors).hasSize(2);
    }

    @Test
    @DisplayName("Update an author")
    void testUpdateAuthor() {
        savedAuthor.setName("Updated Name");
        authorRepository.save(savedAuthor);
        Optional<Author> updated = authorRepository.findById(savedAuthor.getId());
        assertThat(updated).isPresent();
        assertThat(updated.get().getName()).isEqualTo("Updated Name");
    }

    // ── Book Repository Tests ───────────────────────────────────

    @Test
    @DisplayName("Save and retrieve a book")
    void testSaveAndFindBook() {
        Book book = bookRepository.save(new Book("Test Book", "978-1111111111", 19.99, "Fiction", savedAuthor));
        Optional<Book> found = bookRepository.findById(book.getId());
        assertThat(found).isPresent();
        assertThat(found.get().getTitle()).isEqualTo("Test Book");
        assertThat(found.get().getIsbn()).isEqualTo("978-1111111111");
    }

    @Test
    @DisplayName("Find all books")
    void testFindAllBooks() {
        bookRepository.save(new Book("Book A", "978-AAAAAAAAAA", 10.0, "Sci-Fi", savedAuthor));
        bookRepository.save(new Book("Book B", "978-BBBBBBBBBB", 12.0, "Drama", savedAuthor));
        List<Book> books = bookRepository.findAll();
        assertThat(books).hasSize(2);
    }

    @Test
    @DisplayName("Update a book")
    void testUpdateBook() {
        Book book = bookRepository.save(new Book("Old Title", "978-UUUUUUUUUU", 5.0, "Genre", savedAuthor));
        book.setTitle("New Title");
        book.setPrice(25.0);
        bookRepository.save(book);
        Optional<Book> updated = bookRepository.findById(book.getId());
        assertThat(updated).isPresent();
        assertThat(updated.get().getTitle()).isEqualTo("New Title");
        assertThat(updated.get().getPrice()).isEqualTo(25.0);
    }

    // ── Custom Inner Join Query Test ────────────────────────────

    @Test
    @DisplayName("Custom JPQL inner join returns BookAuthorDTO")
    void testFindAllBooksWithAuthors() {
        bookRepository.save(new Book("Join Book", "978-JJJJJJJJJJ", 15.0, "Test", savedAuthor));
        List<BookAuthorDTO> result = bookRepository.findAllBooksWithAuthors();
        assertThat(result).hasSize(1);
        BookAuthorDTO dto = result.get(0);
        assertThat(dto.getBookTitle()).isEqualTo("Join Book");
        assertThat(dto.getAuthorName()).isEqualTo("Test Author");
        assertThat(dto.getAuthorNationality()).isEqualTo("Indian");
    }
}
