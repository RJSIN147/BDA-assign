package com.bda.library.service;

import com.bda.library.dto.BookAuthorDTO;
import com.bda.library.entity.Author;
import com.bda.library.entity.Book;
import com.bda.library.repository.AuthorRepository;
import com.bda.library.repository.BookRepository;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Nested;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.Arrays;
import java.util.List;
import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

/**
 * Unit tests for AuthorService and BookService using Mockito.
 */
@ExtendWith(MockitoExtension.class)
class ServiceTests {

    // ── Author Service Tests ────────────────────────────────────

    @Nested
    @DisplayName("AuthorService")
    class AuthorServiceTests {

        @Mock
        private AuthorRepository authorRepository;

        @InjectMocks
        private AuthorService authorService;

        @Test
        @DisplayName("findAll returns all authors")
        void testFindAll() {
            Author a1 = new Author("Author 1", "a1@mail.com", "British");
            Author a2 = new Author("Author 2", "a2@mail.com", "American");
            when(authorRepository.findAll()).thenReturn(Arrays.asList(a1, a2));

            List<Author> result = authorService.findAll();

            assertThat(result).hasSize(2);
            verify(authorRepository, times(1)).findAll();
        }

        @Test
        @DisplayName("findById returns author when present")
        void testFindById() {
            Author author = new Author("Found Author", "found@mail.com", "Indian");
            author.setId(1L);
            when(authorRepository.findById(1L)).thenReturn(Optional.of(author));

            Optional<Author> result = authorService.findById(1L);

            assertThat(result).isPresent();
            assertThat(result.get().getName()).isEqualTo("Found Author");
        }

        @Test
        @DisplayName("findById returns empty when not present")
        void testFindByIdNotFound() {
            when(authorRepository.findById(99L)).thenReturn(Optional.empty());

            Optional<Author> result = authorService.findById(99L);

            assertThat(result).isEmpty();
        }

        @Test
        @DisplayName("save delegates to repository")
        void testSave() {
            Author author = new Author("New Author", "new@mail.com", "French");
            when(authorRepository.save(any(Author.class))).thenReturn(author);

            Author saved = authorService.save(author);

            assertThat(saved.getName()).isEqualTo("New Author");
            verify(authorRepository, times(1)).save(author);
        }
    }

    // ── Book Service Tests ──────────────────────────────────────

    @Nested
    @DisplayName("BookService")
    class BookServiceTests {

        @Mock
        private BookRepository bookRepository;

        @InjectMocks
        private BookService bookService;

        @Test
        @DisplayName("findAll returns all books")
        void testFindAll() {
            Author author = new Author("A", "a@m.com", "X");
            Book b1 = new Book("Book 1", "111", 10.0, "G1", author);
            Book b2 = new Book("Book 2", "222", 20.0, "G2", author);
            when(bookRepository.findAll()).thenReturn(Arrays.asList(b1, b2));

            List<Book> result = bookService.findAll();

            assertThat(result).hasSize(2);
            verify(bookRepository, times(1)).findAll();
        }

        @Test
        @DisplayName("findById returns book when present")
        void testFindById() {
            Author author = new Author("A", "a@m.com", "X");
            Book book = new Book("Found Book", "333", 15.0, "G", author);
            book.setId(1L);
            when(bookRepository.findById(1L)).thenReturn(Optional.of(book));

            Optional<Book> result = bookService.findById(1L);

            assertThat(result).isPresent();
            assertThat(result.get().getTitle()).isEqualTo("Found Book");
        }

        @Test
        @DisplayName("save delegates to repository")
        void testSave() {
            Author author = new Author("A", "a@m.com", "X");
            Book book = new Book("Saved Book", "444", 25.0, "G", author);
            when(bookRepository.save(any(Book.class))).thenReturn(book);

            Book saved = bookService.save(book);

            assertThat(saved.getTitle()).isEqualTo("Saved Book");
            verify(bookRepository, times(1)).save(book);
        }

        @Test
        @DisplayName("findAllBooksWithAuthors returns DTOs from inner join")
        void testFindAllBooksWithAuthors() {
            BookAuthorDTO dto = new BookAuthorDTO(1L, "Title", "ISBN", 10.0, "G", 1L, "Author", "e@m.com", "US");
            when(bookRepository.findAllBooksWithAuthors()).thenReturn(List.of(dto));

            List<BookAuthorDTO> result = bookService.findAllBooksWithAuthors();

            assertThat(result).hasSize(1);
            assertThat(result.get(0).getBookTitle()).isEqualTo("Title");
            assertThat(result.get(0).getAuthorName()).isEqualTo("Author");
            verify(bookRepository, times(1)).findAllBooksWithAuthors();
        }
    }
}
