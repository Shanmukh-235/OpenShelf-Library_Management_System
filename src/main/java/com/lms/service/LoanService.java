package com.lms.service;

import com.lms.model.Book;
import com.lms.model.Loan;
import com.lms.model.Member;
import com.lms.repository.BookRepository;
import com.lms.repository.LoanRepository;
import org.springframework.stereotype.Service;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

@Service
public class LoanService {
    private final LoanRepository loanRepository;
    private final BookRepository bookRepository;
    
    public LoanService(LoanRepository loanRepository, BookRepository bookRepository) {
        this.loanRepository = loanRepository;
        this.bookRepository = bookRepository;
    }
    
    public Loan issueBook(Book book, Member member) {
        if (book.getAvailableCopies() > 0) {
            // Create loan
            Loan loan = new Loan(book, member);
            Loan savedLoan = loanRepository.save(loan);
            
            // Update book availability
            book.setAvailableCopies(book.getAvailableCopies() - 1);
            bookRepository.save(book);
            
            return savedLoan;
        }
        return null; // No copies available
    }
    
    public Loan returnBook(Long loanId) {
        Optional<Loan> optionalLoan = loanRepository.findById(loanId);
        if (optionalLoan.isPresent()) {
            Loan loan = optionalLoan.get();
            
            // Update loan status
            loan.setReturnDate(LocalDate.now());
            loan.setStatus("RETURNED");
            
            // Calculate fine if overdue
            if (loan.getDueDate().isBefore(LocalDate.now())) {
                long daysOverdue = java.time.temporal.ChronoUnit.DAYS.between(
                    loan.getDueDate(), LocalDate.now());
                double fine = daysOverdue * 2.0; // $2 per day
                loan.setFineAmount(fine);
            }
            
            // Update book availability
            Book book = loan.getBook();
            book.setAvailableCopies(book.getAvailableCopies() + 1);
            bookRepository.save(book);
            
            return loanRepository.save(loan);
        }
        return null;
    }
    
    public List<Loan> getLoansByMember(Member member) {
        return loanRepository.findByMember(member);
    }
    
    public List<Loan> getActiveLoans() {
        return loanRepository.findByStatus("ACTIVE");
    }
    
    public List<Loan> getOverdueLoans() {
        return loanRepository.findByDueDateBeforeAndStatus(LocalDate.now(), "ACTIVE");
    }
    
    public List<Loan> getAllLoans() {
        return loanRepository.findAll();
    }
    
    public Optional<Loan> getLoanById(Long id) {
        return loanRepository.findById(id);
    }
}