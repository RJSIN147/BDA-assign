package com.bda.library.repository;

import com.bda.library.entity.Author;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

/**
 * Repository interface for Author entity.
 */
@Repository
public interface AuthorRepository extends JpaRepository<Author, Long> {
}
