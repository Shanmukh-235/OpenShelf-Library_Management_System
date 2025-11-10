package com.lms.service;

import com.lms.model.BookRequest;
import com.lms.repository.BookRequestRepository;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
public class BookRequestService {
    private final BookRequestRepository bookRequestRepository;
    
    public BookRequestService(BookRequestRepository bookRequestRepository) {
        this.bookRequestRepository = bookRequestRepository;
    }
    
    public BookRequest saveRequest(BookRequest bookRequest) {
        return bookRequestRepository.save(bookRequest);
    }
    
    public List<BookRequest> getAllRequests() {
        return bookRequestRepository.findAll();
    }
    
    public List<BookRequest> getPendingRequests() {
        return bookRequestRepository.findByStatus("PENDING");
    }
    
    public List<BookRequest> getRequestsByMember(com.lms.model.Member member) {
        return bookRequestRepository.findByMember(member);
    }
    
    public Optional<BookRequest> getRequestById(Long id) {
        return bookRequestRepository.findById(id);
    }
    
    public BookRequest approveRequest(Long requestId, String comments) {
        Optional<BookRequest> optionalRequest = bookRequestRepository.findById(requestId);
        if (optionalRequest.isPresent()) {
            BookRequest request = optionalRequest.get();
            request.setStatus("APPROVED");
            request.setAdminComments(comments);
            return bookRequestRepository.save(request);
        }
        return null;
    }
    
    public BookRequest rejectRequest(Long requestId, String comments) {
        Optional<BookRequest> optionalRequest = bookRequestRepository.findById(requestId);
        if (optionalRequest.isPresent()) {
            BookRequest request = optionalRequest.get();
            request.setStatus("REJECTED");
            request.setAdminComments(comments);
            return bookRequestRepository.save(request);
        }
        return null;
    }
}