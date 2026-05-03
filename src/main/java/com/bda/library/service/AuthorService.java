package com.bda.library.service;

import com.bda.library.entity.Author;
import com.bda.library.repository.AuthorRepository;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

/**
 * Service class for Author business logic.
 */
@Service
public class AuthorService {

    private final AuthorRepository authorRepository;

    public AuthorService(AuthorRepository authorRepository) {
        this.authorRepository = authorRepository;
    }

    /**
     * Returns all authors.
     */
    public List<Author> findAll() {
        return authorRepository.findAll();
    }

    /**
     * Finds an author by ID.
     */
    public Optional<Author> findById(Long id) {
        return authorRepository.findById(id);
    }

    /**
     * Saves a new or existing author.
     *
     * @throws DataIntegrityViolationException if a constraint is violated
     */
    public Author save(Author author) {
        return authorRepository.save(author);
    }

    /**
     * Deletes an author by ID.
     */
    public void deleteById(Long id) {
        authorRepository.deleteById(id);
    }
}
