package com.lms.repository;

import com.lms.model.Loan;
import com.lms.model.Member;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import java.time.LocalDate;
import java.util.List;

public interface LoanRepository extends JpaRepository<Loan, Long> {
    List<Loan> findByMember(Member member);
    List<Loan> findByStatus(String status);
    List<Loan> findByDueDateBeforeAndStatus(LocalDate dueDate, String status);
    
    @Query("SELECT l FROM Loan l WHERE l.member = :member AND l.status = 'ACTIVE'")
    List<Loan> findActiveLoansByMember(Member member);
    
    List<Loan> findByMemberAndStatus(Member member, String status);
}