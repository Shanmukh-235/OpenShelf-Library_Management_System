package com.lms.controller;

import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.lms.model.Book;
import com.lms.model.BookRequest;
import com.lms.model.Loan;
import com.lms.model.Member;
import com.lms.service.BookRequestService;
import com.lms.service.BookService;
import com.lms.service.LoanService;
import com.lms.service.MemberService;

import jakarta.annotation.PostConstruct;
import jakarta.servlet.http.HttpSession;

@Controller
public class LmsController {
    private final MemberService memberService;
    private final BookService bookService;
    private final LoanService loanService;
    private final BookRequestService bookRequestService;

    public LmsController(MemberService memberService, BookService bookService,
            LoanService loanService, BookRequestService bookRequestService) {
        this.memberService = memberService;
        this.bookService = bookService;
        this.loanService = loanService;
        this.bookRequestService = bookRequestService;
    }

    // ========== DATABASE INITIALIZATION ==========

    @PostConstruct
    public void initializeDatabase() {
        initializeAdminUser();
        initializeSampleBooks();
    }

    private void initializeAdminUser() {
        Optional<Member> existingAdmin = memberService.getMemberByEmail("admin@library.com");
        if (existingAdmin.isEmpty()) {
            Member admin = new Member();
            admin.setFirstName("Admin");
            admin.setLastName("User");
            admin.setEmail("admin@library.com");
            admin.setPassword("admin123");
            admin.setRole("ADMIN");
            admin.setActive(true);
            memberService.saveMember(admin);
            System.out.println("Admin user created: admin@library.com / admin123");
        }
    }

    private void initializeSampleBooks() {
        List<Book> existingBooks = bookService.getAllBooks();
        if (existingBooks.isEmpty()) {
            Book book1 = new Book();
            book1.setTitle("The Great Gatsby");
            book1.setAuthor("F. Scott Fitzgerald");
            book1.setIsbn("978-0-7432-7356-5");
            book1.setGenre("Fiction");
            book1.setTotalCopies(5);
            book1.setAvailableCopies(5);
            bookService.saveBook(book1);

            Book book2 = new Book();
            book2.setTitle("To Kill a Mockingbird");
            book2.setAuthor("Harper Lee");
            book2.setIsbn("978-0-06-112008-4");
            book2.setGenre("Fiction");
            book2.setTotalCopies(3);
            book2.setAvailableCopies(3);
            bookService.saveBook(book2);

            Book book3 = new Book();
            book3.setTitle("1984");
            book3.setAuthor("George Orwell");
            book3.setIsbn("978-0-452-28423-4");
            book3.setGenre("Science Fiction");
            book3.setTotalCopies(4);
            book3.setAvailableCopies(4);
            bookService.saveBook(book3);

            Book book4 = new Book();
            book4.setTitle("Pride and Prejudice");
            book4.setAuthor("Jane Austen");
            book4.setIsbn("978-0-14-143951-8");
            book4.setGenre("Romance");
            book4.setTotalCopies(6);
            book4.setAvailableCopies(6);
            bookService.saveBook(book4);

            System.out.println("Sample books initialized successfully!");
        }
    }

    // ========== PUBLIC ROUTES ==========

    @RequestMapping("/")
    public ModelAndView home() {
        ModelAndView mv = new ModelAndView("index");
        List<Book> featuredBooks = bookService.getAllBooks().stream()
                .limit(6)
                .toList();
        mv.addObject("featuredBooks", featuredBooks);
        return mv;
    }

    @RequestMapping("/aboutus")
    public ModelAndView aboutUs() {
        return new ModelAndView("aboutus");
    }

    @RequestMapping("/contactus")
    public ModelAndView contactUs() {
        return new ModelAndView("contactus");
    }

    @RequestMapping("/login")
    public ModelAndView login() {
        return new ModelAndView("login");
    }

    @RequestMapping("/register")
    public ModelAndView register() {
        return new ModelAndView("register");
    }

    @RequestMapping("/search")
    public ModelAndView publicSearch(@RequestParam(required = false) String query) {
        ModelAndView mv = new ModelAndView("search");
        List<Book> books;

        if (query != null && !query.trim().isEmpty()) {
            books = bookService.searchBooks(query);
            mv.addObject("query", query);
        } else {
            books = bookService.getAllBooks();
        }

        mv.addObject("books", books);
        return mv;
    }

    // ========== AUTHENTICATION ==========

    @RequestMapping("/checklogin")
    public ModelAndView checkLogin(@RequestParam String email, @RequestParam String password,
            HttpSession session) {
        System.out.println("=== LOGIN ATTEMPT ===");
        System.out.println("Email: " + email);
        System.out.println("Password: " + password);

        ModelAndView mv;

        // Check for admin login
        if (email.equals("admin@library.com") && password.equals("admin123")) {
            System.out.println("Admin login successful");
            session.setAttribute("userRole", "ADMIN");
            session.setAttribute("userName", "Administrator");
            session.setAttribute("userEmail", email);
            mv = new ModelAndView("admin");
            mv.addObject("success", "Welcome Admin!");

            // Add admin dashboard statistics
            long totalBooks = bookService.getAllBooks().size();
            long totalMembers = memberService.getAllMembers().size();
            long activeLoans = loanService.getActiveLoans().size();
            long pendingRequests = bookRequestService.getPendingRequests().size();

            mv.addObject("totalBooks", totalBooks);
            mv.addObject("totalMembers", totalMembers);
            mv.addObject("activeLoans", activeLoans);
            mv.addObject("pendingRequests", pendingRequests);
        }
        // Check for member login
        else {
            System.out.println("Checking member login...");
            Member member = memberService.checkMember(email, password);
            System.out.println("Member found: " + (member.getId() != null));

            if (member.getId() == null) {
                System.out.println("Invalid credentials");
                mv = new ModelAndView("login");
                mv.addObject("error", "Invalid Email or Password");
            } else {
                System.out.println("Member login successful: " + member.getFullName());
                session.setAttribute("userRole", "MEMBER");
                session.setAttribute("userName", member.getFullName());
                session.setAttribute("userEmail", email);
                session.setAttribute("memberId", member.getId());
                mv = new ModelAndView("member");

                // Add member dashboard data
                List<Loan> activeLoans = loanService.getLoansByMember(member).stream()
                        .filter(loan -> "ACTIVE".equals(loan.getStatus()))
                        .toList();

                mv.addObject("member", member);
                mv.addObject("activeLoansCount", activeLoans.size());
                mv.addObject("success", "Welcome back, " + member.getFirstName() + "!");
            }
        }
        return mv;
    }

    @RequestMapping("/checkadminlogin")
    public ModelAndView checkAdminLogin(@RequestParam String email, @RequestParam String password,
            HttpSession session) {
        System.out.println("=== ADMIN LOGIN ATTEMPT ===");
        System.out.println("Email: " + email);
        System.out.println("Password: " + password);

        ModelAndView mv;

        // Check for admin login
        if (email.equals("admin@library.com") && password.equals("admin123")) {
            System.out.println("Admin login successful");
            session.setAttribute("userRole", "ADMIN");
            session.setAttribute("userName", "Administrator");
            session.setAttribute("userEmail", email);
            mv = new ModelAndView("admin");
            mv.addObject("success", "Welcome Admin!");

            // Add admin dashboard statistics
            long totalBooks = bookService.getAllBooks().size();
            long totalMembers = memberService.getAllMembers().size();
            long activeLoans = loanService.getActiveLoans().size();
            long pendingRequests = bookRequestService.getPendingRequests().size();

            mv.addObject("totalBooks", totalBooks);
            mv.addObject("totalMembers", totalMembers);
            mv.addObject("activeLoans", activeLoans);
            mv.addObject("pendingRequests", pendingRequests);
        } else {
            System.out.println("Admin login failed");
            mv = new ModelAndView("adminlogin");
            mv.addObject("error", "Invalid Admin Credentials!");
        }
        return mv;
    }

    @RequestMapping("/registermember")
    public ModelAndView registerMember(@ModelAttribute Member member) {
        System.out.println("=== REGISTER MEMBER CALLED ===");
        System.out.println("First Name: " + member.getFirstName());
        System.out.println("Last Name: " + member.getLastName());
        System.out.println("Email: " + member.getEmail());
        System.out.println("Password: " + member.getPassword());

        ModelAndView mv = new ModelAndView("register");

        // Check if email already exists
        if (memberService.isEmailExists(member.getEmail())) {
            System.out.println("Email already exists: " + member.getEmail());
            mv.addObject("error", "Email already registered!");
            return mv;
        }

        // Set default role and active status
        member.setRole("MEMBER");
        member.setActive(true);

        Member savedMember = memberService.saveMember(member);
        if (savedMember.getId() != null) {
            System.out.println("Member saved successfully with ID: " + savedMember.getId());
            mv.addObject("success", "Registration Successful! Please login.");
        } else {
            System.out.println("Failed to save member");
            mv.addObject("error", "Registration Failed!");
        }
        return mv;
    }

    @RequestMapping("/logout")
    public ModelAndView logout(HttpSession session) {
        session.invalidate();
        return new ModelAndView("index");
    }

    // ========== MEMBER PORTAL ROUTES ==========

    @RequestMapping("/member")
    public ModelAndView memberDashboard(HttpSession session) {
        if (!isMemberLoggedIn(session)) {
            return new ModelAndView("login");
        }

        ModelAndView mv = new ModelAndView("member");
        String email = (String) session.getAttribute("userEmail");
        Member member = memberService.getMemberByEmail(email).orElse(new Member());

        List<Loan> activeLoans = loanService.getLoansByMember(member).stream()
                .filter(loan -> "ACTIVE".equals(loan.getStatus()))
                .toList();

        List<Book> recentBooks = bookService.getAllBooks().stream()
                .limit(3)
                .toList();

        mv.addObject("member", member);
        mv.addObject("activeLoansCount", activeLoans.size());
        mv.addObject("recentBooks", recentBooks);
        return mv;
    }

    @RequestMapping("/member-search")
    public ModelAndView memberSearch(@RequestParam(required = false) String query, HttpSession session) {
        if (!isMemberLoggedIn(session)) {
            return new ModelAndView("login");
        }

        ModelAndView mv = new ModelAndView("member-search");
        List<Book> books;

        if (query != null && !query.trim().isEmpty()) {
            books = bookService.searchBooks(query);
            mv.addObject("query", query);
        } else {
            books = bookService.getAvailableBooks();
        }

        mv.addObject("books", books);
        return mv;
    }

    @RequestMapping("/myloans")
    public ModelAndView myLoans(HttpSession session) {
        if (!isMemberLoggedIn(session)) {
            return new ModelAndView("login");
        }

        ModelAndView mv = new ModelAndView("myloans");
        String email = (String) session.getAttribute("userEmail");
        Member member = memberService.getMemberByEmail(email).orElse(new Member());
        List<Loan> loans = loanService.getLoansByMember(member);

        mv.addObject("loans", loans);
        mv.addObject("member", member);
        return mv;
    }

    // ========== PROFILE ROUTE (BOTH MEMBER AND ADMIN) ==========

    @RequestMapping("/profile")
    public ModelAndView profile(HttpSession session) {
        // Check if user is logged in
        if (session.getAttribute("userRole") == null) {
            return new ModelAndView("login");
        }

        ModelAndView mv = new ModelAndView("profile");
        String email = (String) session.getAttribute("userEmail");

        // Get user details (works for both admin and member)
        Optional<Member> userOpt = memberService.getMemberByEmail(email);

        if (userOpt.isPresent()) {
            Member user = userOpt.get();
            mv.addObject("member", user);

            // Add role-specific data
            if ("ADMIN".equals(user.getRole())) {
                mv.addObject("isAdmin", true);
            } else {
                mv.addObject("isAdmin", false);
            }
        } else {
            mv.addObject("error", "User not found!");
        }

        return mv;
    }

    @RequestMapping("/issuebook")
    public ModelAndView issueBook(@RequestParam Long bookId, HttpSession session) {
        if (!isMemberLoggedIn(session)) {
            return new ModelAndView("login");
        }

        ModelAndView mv = new ModelAndView("issuebook");
        String email = (String) session.getAttribute("userEmail");
        Member member = memberService.getMemberByEmail(email).orElse(new Member());
        Optional<Book> bookOpt = bookService.getBookById(bookId);

        if (bookOpt.isPresent()) {
            Book book = bookOpt.get();
            Loan loan = loanService.issueBook(book, member);

            if (loan != null) {
                mv.addObject("success", "Book issued successfully!");
                mv.addObject("loan", loan);
                mv.addObject("book", book);
            } else {
                mv.addObject("error", "Book not available for issuing!");
            }
        } else {
            mv.addObject("error", "Book not found!");
        }

        return mv;
    }

    @RequestMapping("/requestbook")
    public ModelAndView requestBook(@ModelAttribute BookRequest bookRequest, HttpSession session) {
        if (!isMemberLoggedIn(session)) {
            return new ModelAndView("login");
        }

        ModelAndView mv = new ModelAndView("member");
        String email = (String) session.getAttribute("userEmail");
        Member member = memberService.getMemberByEmail(email).orElse(new Member());

        bookRequest.setMember(member);
        BookRequest savedRequest = bookRequestService.saveRequest(bookRequest);

        if (savedRequest.getId() != null) {
            mv.addObject("success", "Book request submitted successfully!");

            List<Loan> activeLoans = loanService.getLoansByMember(member).stream()
                    .filter(loan -> "ACTIVE".equals(loan.getStatus()))
                    .toList();
            mv.addObject("member", member);
            mv.addObject("activeLoansCount", activeLoans.size());
        } else {
            mv.addObject("error", "Failed to submit book request!");
        }

        return mv;
    }

    @RequestMapping("/returnbook")
    public ModelAndView returnBook(@RequestParam Long loanId, HttpSession session) {
        if (!isMemberLoggedIn(session)) {
            return new ModelAndView("login");
        }

        ModelAndView mv = new ModelAndView("myloans");
        Loan returnedLoan = loanService.returnBook(loanId);

        if (returnedLoan != null) {
            mv.addObject("success", "Book returned successfully!");
            if (returnedLoan.getFineAmount() > 0) {
                mv.addObject("info", "Fine applied: $" + returnedLoan.getFineAmount());
            }
        } else {
            mv.addObject("error", "Failed to return book!");
        }

        String email = (String) session.getAttribute("userEmail");
        Member member = memberService.getMemberByEmail(email).orElse(new Member());
        List<Loan> loans = loanService.getLoansByMember(member);
        mv.addObject("loans", loans);
        mv.addObject("member", member);

        return mv;
    }

    // ========== ADMIN PORTAL ROUTES ==========

    @RequestMapping("/admin")
    public ModelAndView adminDashboard(HttpSession session) {
        if (!isAdminLoggedIn(session)) {
            return new ModelAndView("adminlogin");
        }

        ModelAndView mv = new ModelAndView("admin");

        long totalBooks = bookService.getAllBooks().size();
        long totalMembers = memberService.getAllMembers().size();
        long activeLoans = loanService.getActiveLoans().size();
        long pendingRequests = bookRequestService.getPendingRequests().size();
        long overdueLoans = loanService.getOverdueLoans().size();

        mv.addObject("totalBooks", totalBooks);
        mv.addObject("totalMembers", totalMembers);
        mv.addObject("activeLoans", activeLoans);
        mv.addObject("pendingRequests", pendingRequests);
        mv.addObject("overdueLoans", overdueLoans);

        List<Loan> recentLoans = loanService.getAllLoans().stream()
                .limit(5)
                .toList();
        mv.addObject("recentLoans", recentLoans);

        return mv;
    }

    @RequestMapping("/admin-login")
    public ModelAndView adminLogin() {
        return new ModelAndView("adminlogin");
    }

    @RequestMapping("/adminlogin")
    public ModelAndView adminLoginPage() {
        return new ModelAndView("adminlogin");
    }

    @RequestMapping("/addbook")
    public ModelAndView addBookPage(HttpSession session) {
        if (!isAdminLoggedIn(session)) {
            return new ModelAndView("adminlogin");
        }
        return new ModelAndView("addbook");
    }

    @RequestMapping("/savebook")
    public ModelAndView saveBook(@ModelAttribute Book book, HttpSession session) {
        if (!isAdminLoggedIn(session)) {
            return new ModelAndView("adminlogin");
        }

        ModelAndView mv = new ModelAndView("addbook");

        if (bookService.isIsbnExists(book.getIsbn())) {
            mv.addObject("error", "ISBN already exists!");
            return mv;
        }

        if (book.getAvailableCopies() == null) {
            book.setAvailableCopies(book.getTotalCopies());
        }

        Book savedBook = bookService.saveBook(book);
        if (savedBook.getId() != null) {
            mv.addObject("success", "Book added successfully!");
            mv.addObject("book", new Book());
        } else {
            mv.addObject("error", "Failed to add book!");
        }

        return mv;
    }

    @RequestMapping("/viewbooks")
    public ModelAndView viewBooks(HttpSession session) {
        if (!isAdminLoggedIn(session)) {
            return new ModelAndView("adminlogin");
        }

        ModelAndView mv = new ModelAndView("viewbooks");
        List<Book> books = bookService.getAllBooks();
        mv.addObject("books", books);
        return mv;
    }

    @RequestMapping("/editbook")
    public ModelAndView editBookPage(@RequestParam Long id, HttpSession session) {
        if (!isAdminLoggedIn(session)) {
            return new ModelAndView("adminlogin");
        }

        ModelAndView mv = new ModelAndView("editbook");
        Optional<Book> bookOpt = bookService.getBookById(id);

        if (bookOpt.isPresent()) {
            mv.addObject("book", bookOpt.get());
        } else {
            mv.addObject("error", "Book not found!");
        }

        return mv;
    }

    @RequestMapping("/updatebook")
    public ModelAndView updateBook(@ModelAttribute Book book, HttpSession session) {
        if (!isAdminLoggedIn(session)) {
            return new ModelAndView("adminlogin");
        }

        Book updatedBook = bookService.updateBook(book);
        ModelAndView mv = new ModelAndView("editbook");

        if (updatedBook.getId() != null) {
            mv.addObject("book", updatedBook);
            mv.addObject("success", "Book updated successfully!");
        } else {
            mv.addObject("error", "Failed to update book!");
        }

        return mv;
    }

    @RequestMapping("/deletebook")
    public ModelAndView deleteBook(@RequestParam Long id, HttpSession session) {
        if (!isAdminLoggedIn(session)) {
            return new ModelAndView("adminlogin");
        }

        bookService.deleteBook(id);

        ModelAndView mv = new ModelAndView("viewbooks");
        List<Book> books = bookService.getAllBooks();
        mv.addObject("books", books);
        mv.addObject("success", "Book deleted successfully!");
        return mv;
    }

    @RequestMapping("/viewmembers")
    public ModelAndView viewMembers(HttpSession session) {
        if (!isAdminLoggedIn(session)) {
            return new ModelAndView("adminlogin");
        }

        ModelAndView mv = new ModelAndView("viewmembers");

        // Use getAllMembersIncludingInactive to see all members
        List<Member> members = memberService.getAllMembersIncludingInactive();
        mv.addObject("members", members);

        // Add statistics
        mv.addObject("totalMembers", members.size());
        mv.addObject("activeMembers", memberService.getActiveMembersCount());
        mv.addObject("inactiveMembers", memberService.getInactiveMembersCount());

        return mv;
    }

    @RequestMapping("/viewloans")
    public ModelAndView viewLoans(HttpSession session) {
        if (!isAdminLoggedIn(session)) {
            return new ModelAndView("adminlogin");
        }

        ModelAndView mv = new ModelAndView("viewloans");
        List<Loan> loans = loanService.getAllLoans();
        mv.addObject("loans", loans);
        return mv;
    }

    @RequestMapping("/viewrequests")
    public ModelAndView viewRequests(HttpSession session) {
        if (!isAdminLoggedIn(session)) {
            return new ModelAndView("adminlogin");
        }

        ModelAndView mv = new ModelAndView("viewrequests");
        List<BookRequest> requests = bookRequestService.getAllRequests();
        mv.addObject("requests", requests);
        return mv;
    }

    @RequestMapping("/approverequest")
    public ModelAndView approveRequest(@RequestParam Long requestId, @RequestParam String comments,
            HttpSession session) {
        if (!isAdminLoggedIn(session)) {
            return new ModelAndView("adminlogin");
        }

        BookRequest approvedRequest = bookRequestService.approveRequest(requestId, comments);
        ModelAndView mv = new ModelAndView("viewrequests");

        if (approvedRequest != null) {
            mv.addObject("success", "Request approved successfully!");
        } else {
            mv.addObject("error", "Failed to approve request!");
        }

        List<BookRequest> requests = bookRequestService.getAllRequests();
        mv.addObject("requests", requests);

        return mv;
    }

    @RequestMapping("/rejectrequest")
    public ModelAndView rejectRequest(@RequestParam Long requestId, @RequestParam String comments,
            HttpSession session) {
        if (!isAdminLoggedIn(session)) {
            return new ModelAndView("adminlogin");
        }

        BookRequest rejectedRequest = bookRequestService.rejectRequest(requestId, comments);
        ModelAndView mv = new ModelAndView("viewrequests");

        if (rejectedRequest != null) {
            mv.addObject("success", "Request rejected successfully!");
        } else {
            mv.addObject("error", "Failed to reject request!");
        }

        List<BookRequest> requests = bookRequestService.getAllRequests();
        mv.addObject("requests", requests);

        return mv;
    }

    // ========== HELPER METHODS ==========

    private boolean isMemberLoggedIn(HttpSession session) {
        return "MEMBER".equals(session.getAttribute("userRole"));
    }

    private boolean isAdminLoggedIn(HttpSession session) {
        return "ADMIN".equals(session.getAttribute("userRole"));
    }

    // ========== MEMBER MANAGEMENT ROUTES ==========

    @RequestMapping("/editmember")
    public ModelAndView editMemberPage(@RequestParam Long id, HttpSession session) {
        if (!isAdminLoggedIn(session)) {
            return new ModelAndView("adminlogin");
        }

        ModelAndView mv = new ModelAndView("editmember"); // You'll need to create this page
        Optional<Member> memberOpt = memberService.getMemberById(id);

        if (memberOpt.isPresent()) {
            mv.addObject("member", memberOpt.get());
        } else {
            mv.addObject("error", "Member not found!");
        }

        return mv;
    }

    @RequestMapping("/updatemember")
    public ModelAndView updateMember(@ModelAttribute Member member, HttpSession session) {
        if (!isAdminLoggedIn(session)) {
            return new ModelAndView("adminlogin");
        }

        ModelAndView mv = new ModelAndView("editmember");

        try {
            System.out.println("=== UPDATE MEMBER ===");
            System.out.println("Member ID: " + member.getId());
            System.out.println("First Name: " + member.getFirstName());
            System.out.println("Last Name: " + member.getLastName());
            System.out.println("Email: " + member.getEmail());
            System.out.println("Password: " + (member.getPassword() != null ? "***" : "NULL"));

            // Get existing member to preserve password if it's null
            Optional<Member> existingMemberOpt = memberService.getMemberById(member.getId());

            if (existingMemberOpt.isPresent()) {
                Member existingMember = existingMemberOpt.get();

                // Preserve password if it's null in the form submission
                if (member.getPassword() == null || member.getPassword().isEmpty()) {
                    member.setPassword(existingMember.getPassword());
                    System.out.println("Password preserved from existing member");
                }

                // Preserve registration date if needed
                if (member.getRegistrationDate() == null) {
                    member.setRegistrationDate(existingMember.getRegistrationDate());
                }

                Member updatedMember = memberService.updateMember(member);

                if (updatedMember.getId() != null) {
                    mv.addObject("member", updatedMember);
                    mv.addObject("success", "Member updated successfully!");
                    System.out.println("✅ Member updated successfully!");
                } else {
                    mv.addObject("error", "Failed to update member!");
                    System.out.println("❌ Failed to update member!");
                }
            } else {
                mv.addObject("error", "Member not found!");
                System.out.println("❌ Member not found with ID: " + member.getId());
            }

        } catch (Exception e) {
            System.out.println("❌ Error updating member: " + e.getMessage());
            e.printStackTrace();
            mv.addObject("error", "Failed to update member: " + e.getMessage());
        }

        return mv;
    }

    @RequestMapping("/deletemember")
    public ModelAndView deleteMember(@RequestParam Long id, HttpSession session) {
        if (!isAdminLoggedIn(session)) {
            return new ModelAndView("adminlogin");
        }

        ModelAndView mv = new ModelAndView("viewmembers");

        try {
            // Get the member first
            Optional<Member> memberOpt = memberService.getMemberById(id);

            if (memberOpt.isPresent()) {
                Member member = memberOpt.get();

                // Check if member has active loans
                List<Loan> memberLoans = loanService.getLoansByMember(member);
                List<Loan> activeLoans = memberLoans.stream()
                        .filter(loan -> "ACTIVE".equals(loan.getStatus()))
                        .collect(Collectors.toList());

                if (!activeLoans.isEmpty()) {
                    mv.addObject("error", "Cannot delete member with " + activeLoans.size()
                            + " active loan(s). Please return all books first.");
                } else {
                    memberService.deleteMember(id);
                    mv.addObject("success", "Member deleted successfully!");
                }
            } else {
                mv.addObject("error", "Member not found!");
            }

        } catch (Exception e) {
            System.out.println("❌ Error deleting member: " + e.getMessage());
            mv.addObject("error", "Failed to delete member: " + e.getMessage());
        }

        List<Member> members = memberService.getAllMembersIncludingInactive();
        mv.addObject("members", members);
        return mv;
    }

    @RequestMapping("/togglememberstatus")
    public ModelAndView toggleMemberStatus(@RequestParam Long id, HttpSession session) {
        if (!isAdminLoggedIn(session)) {
            return new ModelAndView("adminlogin");
        }

        ModelAndView mv = new ModelAndView("viewmembers");

        try {
            memberService.toggleMemberStatus(id);
            mv.addObject("success", "Member status updated successfully!");
        } catch (Exception e) {
            mv.addObject("error", "Failed to update member status: " + e.getMessage());
        }

        List<Member> members = memberService.getAllMembers();
        mv.addObject("members", members);
        return mv;
    }
}