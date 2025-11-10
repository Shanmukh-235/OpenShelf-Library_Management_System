package com.lms.model;

import jakarta.persistence.*;
import java.time.LocalDate;

@Entity
@Table(name = "books")
public class Book {
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Long id;

	@Column(nullable = false)
	private String title;

	@Column(nullable = false)
	private String author;

	@Column(unique = true, nullable = false)
	private String isbn;

	private String genre;
	private Integer publicationYear;
	private String description;

	@Column(nullable = false)
	private Integer totalCopies;

	@Column(nullable = false)
	private Integer availableCopies;

	private LocalDate createdAt;

	@PrePersist
	protected void onCreate() {
		createdAt = LocalDate.now();
	}

	// Constructors
	public Book() {
	}

	public Book(String title, String author, String isbn, String genre, Integer totalCopies) {
		this.title = title;
		this.author = author;
		this.isbn = isbn;
		this.genre = genre;
		this.totalCopies = totalCopies;
		this.availableCopies = totalCopies;
	}

	// Getters and Setters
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

	public String getAuthor() {
		return author;
	}

	public void setAuthor(String author) {
		this.author = author;
	}

	public String getIsbn() {
		return isbn;
	}

	public void setIsbn(String isbn) {
		this.isbn = isbn;
	}

	public String getGenre() {
		return genre;
	}

	public void setGenre(String genre) {
		this.genre = genre;
	}

	public Integer getPublicationYear() {
		return publicationYear;
	}

	public void setPublicationYear(Integer publicationYear) {
		this.publicationYear = publicationYear;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public Integer getTotalCopies() {
		return totalCopies;
	}

	public void setTotalCopies(Integer totalCopies) {
		this.totalCopies = totalCopies;
		if (this.availableCopies == null || this.availableCopies > totalCopies) {
			this.availableCopies = totalCopies;
		}
	}

	public Integer getAvailableCopies() {
		return availableCopies;
	}

	public void setAvailableCopies(Integer availableCopies) {
		this.availableCopies = availableCopies;
	}

	public LocalDate getCreatedAt() {
		return createdAt;
	}

	public void setCreatedAt(LocalDate createdAt) {
		this.createdAt = createdAt;
	}
}