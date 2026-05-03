package com.bda.library.service;

import com.bda.library.dto.BookAuthorDTO;
import com.bda.library.entity.Book;
import com.bda.library.repository.BookRepository;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

/**
 * Service class for Book business logic.
 */
@Service
public class BookService {

    private final BookRepository bookRepository;

    public BookService(BookRepository bookRepository) {
        this.bookRepository = bookRepository;
    }

    /**
     * Returns all books.
     */
    public List<Book> findAll() {
        return bookRepository.findAll();
    }

    /**
     * Finds a book by ID.
     */
    public Optional<Book> findById(Long id) {
        return bookRepository.findById(id);
    }

    /**
     * Saves a new or existing book.
     *
     * @throws DataIntegrityViolationException if a constraint is violated (e.g., duplicate ISBN)
     */
    public Book save(Book book) {
        return bookRepository.save(book);
    }

    /**
     * Deletes a book by ID.
     */
    public void deleteById(Long id) {
        bookRepository.deleteById(id);
    }

    /**
     * Custom query: performs INNER JOIN between Book and Author.
     */
    public List<BookAuthorDTO> findAllBooksWithAuthors() {
        return bookRepository.findAllBooksWithAuthors();
    }
}
