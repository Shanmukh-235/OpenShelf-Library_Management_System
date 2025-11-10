package com.lms.repository;

import com.lms.model.Member;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;
import java.util.List;
import java.util.Optional;

@Repository
public interface MemberRepository extends JpaRepository<Member, Long> {
    
    // Existing methods
    Optional<Member> findByEmail(String email);
    Optional<Member> findByEmailAndPassword(String email, String password);
    boolean existsByEmail(String email);
    List<Member> findByActiveTrue();
    
    // NEW METHODS REQUIRED
    List<Member> findAll(); // Get all members including inactive
    
    long countByActiveTrue(); // Count active members
    long countByActiveFalse(); // Count inactive members
    
    // Search members by name or email
    @Query("SELECT m FROM Member m WHERE " +
           "LOWER(m.firstName) LIKE LOWER(CONCAT('%', :query, '%')) OR " +
           "LOWER(m.lastName) LIKE LOWER(CONCAT('%', :query, '%')) OR " +
           "LOWER(m.email) LIKE LOWER(CONCAT('%', :query, '%'))")
    List<Member> findByFirstNameContainingIgnoreCaseOrLastNameContainingIgnoreCaseOrEmailContainingIgnoreCase(String query, String query2, String query3);
    
    // Alternative simpler search method (if you prefer)
    List<Member> findByFirstNameContainingIgnoreCase(String firstName);
    List<Member> findByLastNameContainingIgnoreCase(String lastName);
    List<Member> findByEmailContainingIgnoreCase(String email);
}