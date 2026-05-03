package com.bda.library.config;

import com.bda.library.entity.Author;
import com.bda.library.entity.Book;
import com.bda.library.repository.AuthorRepository;
import com.bda.library.repository.BookRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

/**
 * Populates the database with 10 Authors and 10 Books on application startup.
 */
@Component
public class DataInitializer implements CommandLineRunner {

    private final AuthorRepository authorRepository;
    private final BookRepository bookRepository;

    public DataInitializer(AuthorRepository authorRepository, BookRepository bookRepository) {
        this.authorRepository = authorRepository;
        this.bookRepository = bookRepository;
    }

    @Override
    public void run(String... args) {
        // ── 10 Authors ──────────────────────────────────────────────
        Author a1  = authorRepository.save(new Author("George Orwell",        "orwell@mail.com",      "British"));
        Author a2  = authorRepository.save(new Author("Jane Austen",          "austen@mail.com",      "British"));
        Author a3  = authorRepository.save(new Author("Mark Twain",           "twain@mail.com",       "American"));
        Author a4  = authorRepository.save(new Author("Leo Tolstoy",          "tolstoy@mail.com",     "Russian"));
        Author a5  = authorRepository.save(new Author("Gabriel Garcia Marquez","marquez@mail.com",    "Colombian"));
        Author a6  = authorRepository.save(new Author("Haruki Murakami",      "murakami@mail.com",    "Japanese"));
        Author a7  = authorRepository.save(new Author("Chimamanda Adichie",   "adichie@mail.com",     "Nigerian"));
        Author a8  = authorRepository.save(new Author("Paulo Coelho",         "coelho@mail.com",      "Brazilian"));
        Author a9  = authorRepository.save(new Author("Fyodor Dostoevsky",    "dostoevsky@mail.com",  "Russian"));
        Author a10 = authorRepository.save(new Author("Toni Morrison",        "morrison@mail.com",    "American"));

        // ── 10 Books ────────────────────────────────────────────────
        bookRepository.save(new Book("1984",                          "978-0451524935", 12.99, "Dystopian",       a1));
        bookRepository.save(new Book("Pride and Prejudice",           "978-0141439518", 9.99,  "Romance",         a2));
        bookRepository.save(new Book("Adventures of Huckleberry Finn","978-0486280615", 7.50,  "Adventure",       a3));
        bookRepository.save(new Book("War and Peace",                 "978-0199232765", 15.99, "Historical",      a4));
        bookRepository.save(new Book("One Hundred Years of Solitude", "978-0060883287", 14.50, "Magic Realism",   a5));
        bookRepository.save(new Book("Norwegian Wood",                "978-0375704024", 11.99, "Literary Fiction",a6));
        bookRepository.save(new Book("Half of a Yellow Sun",          "978-1400095209", 13.25, "Historical",      a7));
        bookRepository.save(new Book("The Alchemist",                 "978-0062315007", 10.99, "Philosophical",   a8));
        bookRepository.save(new Book("Crime and Punishment",          "978-0486415871", 8.99,  "Psychological",   a9));
        bookRepository.save(new Book("Beloved",                       "978-1400033416", 12.50, "Literary Fiction",a10));
    }
}
