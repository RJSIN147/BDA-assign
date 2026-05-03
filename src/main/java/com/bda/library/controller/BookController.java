package com.bda.library.controller;

import com.bda.library.entity.Book;
import com.bda.library.service.AuthorService;
import com.bda.library.service.BookService;
import jakarta.validation.Valid;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

/**
 * MVC Controller for Book operations.
 */
@Controller
@RequestMapping("/books")
public class BookController {

    private final BookService bookService;
    private final AuthorService authorService;

    public BookController(BookService bookService, AuthorService authorService) {
        this.bookService = bookService;
        this.authorService = authorService;
    }

    /* ───────────── READ: List all books ───────────── */

    @GetMapping
    public String listBooks(Model model) {
        model.addAttribute("books", bookService.findAll());
        return "book/list";
    }

    /* ───────────── READ: Inner join — Books with Authors ───────────── */

    @GetMapping("/with-authors")
    public String listBooksWithAuthors(Model model) {
        model.addAttribute("bookAuthors", bookService.findAllBooksWithAuthors());
        return "book/book-author-list";
    }

    /* ───────────── CREATE: Show form ───────────── */

    @GetMapping("/new")
    public String showCreateForm(Model model) {
        model.addAttribute("book", new Book());
        model.addAttribute("authors", authorService.findAll());
        return "book/form";
    }

    /* ───────────── CREATE: Handle form submission ───────────── */

    @PostMapping("/save")
    public String saveBook(@Valid @ModelAttribute("book") Book book,
                           BindingResult result,
                           RedirectAttributes redirectAttributes,
                           Model model) {
        if (result.hasErrors()) {
            model.addAttribute("authors", authorService.findAll());
            return "book/form";
        }
        try {
            bookService.save(book);
            redirectAttributes.addFlashAttribute("successMessage", "Book saved successfully!");
            return "redirect:/books";
        } catch (DataIntegrityViolationException ex) {
            model.addAttribute("authors", authorService.findAll());
            model.addAttribute("errorMessage",
                    "Data integrity violation: " + ex.getMostSpecificCause().getMessage());
            return "book/form";
        }
    }

    /* ───────────── UPDATE: Show edit form ───────────── */

    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable Long id, Model model,
                               RedirectAttributes redirectAttributes) {
        return bookService.findById(id)
                .map(book -> {
                    model.addAttribute("book", book);
                    model.addAttribute("authors", authorService.findAll());
                    return "book/form";
                })
                .orElseGet(() -> {
                    redirectAttributes.addFlashAttribute("errorMessage", "Book not found.");
                    return "redirect:/books";
                });
    }

    /* ───────────── UPDATE: Handle update submission ───────────── */

    @PostMapping("/update/{id}")
    public String updateBook(@PathVariable Long id,
                             @Valid @ModelAttribute("book") Book book,
                             BindingResult result,
                             RedirectAttributes redirectAttributes,
                             Model model) {
        if (result.hasErrors()) {
            model.addAttribute("authors", authorService.findAll());
            return "book/form";
        }
        try {
            book.setId(id);
            bookService.save(book);
            redirectAttributes.addFlashAttribute("successMessage", "Book updated successfully!");
            return "redirect:/books";
        } catch (DataIntegrityViolationException ex) {
            model.addAttribute("authors", authorService.findAll());
            model.addAttribute("errorMessage",
                    "Data integrity violation: " + ex.getMostSpecificCause().getMessage());
            return "book/form";
        }
    }
}
