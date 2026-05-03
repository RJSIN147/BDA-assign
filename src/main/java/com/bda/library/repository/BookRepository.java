package com.bda.library.repository;

import com.bda.library.dto.BookAuthorDTO;
import com.bda.library.entity.Book;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * Repository interface for Book entity.
 * Includes a custom JPQL query performing an INNER JOIN between Book and Author.
 */
@Repository
public interface BookRepository extends JpaRepository<Book, Long> {

    /**
     * Custom query: inner join between books and authors, returning a projected DTO.
     */
    @Query("SELECT new com.bda.library.dto.BookAuthorDTO(" +
            "b.id, b.title, b.isbn, b.price, b.genre, " +
            "a.id, a.name, a.email, a.nationality) " +
            "FROM Book b INNER JOIN b.author a")
    List<BookAuthorDTO> findAllBooksWithAuthors();
}
