package com.lms.repository;

import com.lms.model.BookRequest;
import com.lms.model.Member;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface BookRequestRepository extends JpaRepository<BookRequest, Long> {
    List<BookRequest> findByStatus(String status);
    List<BookRequest> findByMember(Member member);
    List<BookRequest> findByMemberAndStatus(Member member, String status);
}