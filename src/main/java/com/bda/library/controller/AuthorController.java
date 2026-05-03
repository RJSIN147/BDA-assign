package com.bda.library.controller;

import com.bda.library.entity.Author;
import com.bda.library.service.AuthorService;
import jakarta.validation.Valid;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

/**
 * MVC Controller for Author operations.
 */
@Controller
@RequestMapping("/authors")
public class AuthorController {

    private final AuthorService authorService;

    public AuthorController(AuthorService authorService) {
        this.authorService = authorService;
    }

    /* ───────────── READ: List all authors ───────────── */

    @GetMapping
    public String listAuthors(Model model) {
        model.addAttribute("authors", authorService.findAll());
        return "author/list";
    }

    /* ───────────── CREATE: Show form ───────────── */

    @GetMapping("/new")
    public String showCreateForm(Model model) {
        model.addAttribute("author", new Author());
        return "author/form";
    }

    /* ───────────── CREATE: Handle form submission ───────────── */

    @PostMapping("/save")
    public String saveAuthor(@Valid @ModelAttribute("author") Author author,
                             BindingResult result,
                             RedirectAttributes redirectAttributes,
                             Model model) {
        if (result.hasErrors()) {
            return "author/form";
        }
        try {
            authorService.save(author);
            redirectAttributes.addFlashAttribute("successMessage", "Author saved successfully!");
            return "redirect:/authors";
        } catch (DataIntegrityViolationException ex) {
            model.addAttribute("errorMessage",
                    "Data integrity violation: " + ex.getMostSpecificCause().getMessage());
            return "author/form";
        }
    }

    /* ───────────── UPDATE: Show edit form ───────────── */

    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable Long id, Model model,
                               RedirectAttributes redirectAttributes) {
        return authorService.findById(id)
                .map(author -> {
                    model.addAttribute("author", author);
                    return "author/form";
                })
                .orElseGet(() -> {
                    redirectAttributes.addFlashAttribute("errorMessage", "Author not found.");
                    return "redirect:/authors";
                });
    }

    /* ───────────── UPDATE: Handle update submission ───────────── */

    @PostMapping("/update/{id}")
    public String updateAuthor(@PathVariable Long id,
                               @Valid @ModelAttribute("author") Author author,
                               BindingResult result,
                               RedirectAttributes redirectAttributes,
                               Model model) {
        if (result.hasErrors()) {
            return "author/form";
        }
        try {
            author.setId(id);
            authorService.save(author);
            redirectAttributes.addFlashAttribute("successMessage", "Author updated successfully!");
            return "redirect:/authors";
        } catch (DataIntegrityViolationException ex) {
            model.addAttribute("errorMessage",
                    "Data integrity violation: " + ex.getMostSpecificCause().getMessage());
            return "author/form";
        }
    }
}
