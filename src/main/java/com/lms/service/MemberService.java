package com.lms.service;

import com.lms.model.Member;
import com.lms.repository.MemberRepository;

import jakarta.annotation.PostConstruct;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional; // ADD THIS IMPORT
import java.util.List;
import java.util.Optional;

@Service
public class MemberService {
	private final MemberRepository memberRepository;

	public MemberService(MemberRepository memberRepository) {
		this.memberRepository = memberRepository;
	}

	@Transactional  // ADD THIS
	public Member saveMember(Member member) {
		try {
			return memberRepository.save(member);
		} catch (Exception e) {
			System.out.println("Error saving member: " + e.getMessage());
			e.printStackTrace();
			return null;
		}
	}

	// READ operations don't need @Transactional
	public Optional<Member> getMemberById(Long id) {
		return memberRepository.findById(id);
	}

	public Optional<Member> getMemberByEmail(String email) {
		return memberRepository.findByEmail(email);
	}

	public Member checkMember(String email, String password) {
		System.out.println("Checking member: " + email);
		Optional<Member> memberOpt = memberRepository.findByEmailAndPassword(email, password);

		if (memberOpt.isPresent()) {
			System.out.println("Member found: " + memberOpt.get().getFullName());
			return memberOpt.get();
		} else {
			System.out.println("No member found with these credentials");
			return new Member(); // Return empty member
		}
	}

	public List<Member> getAllMembers() {
		return memberRepository.findByActiveTrue();
	}

	public boolean isEmailExists(String email) {
		return memberRepository.existsByEmail(email);
	}

	@Transactional  // ADD THIS
	public void deactivateMember(Long id) {
		memberRepository.findById(id).ifPresent(member -> {
			member.setActive(false);
			memberRepository.save(member);
		});
	}

	// ========== NEW METHODS REQUIRED BY CONTROLLER ==========

	@Transactional  // ADD THIS
	public Member updateMember(Member member) {
		try {
			if (member.getId() != null && memberRepository.existsById(member.getId())) {
				System.out.println("Updating member with ID: " + member.getId());
				return memberRepository.save(member);
			} else {
				System.out.println("Member not found or ID is null");
				return new Member(); // Return empty member
			}
		} catch (Exception e) {
			System.out.println("Error updating member: " + e.getMessage());
			e.printStackTrace();
			return new Member(); // Return empty member on error
		}
	}

	@Transactional  // ADD THIS - MOST IMPORTANT FOR DELETE!
	public void deleteMember(Long id) {
		try {
			if (memberRepository.existsById(id)) {
				System.out.println("Deleting member with ID: " + id);
				memberRepository.deleteById(id);
				System.out.println("Member deleted successfully");
			} else {
				System.out.println("Member not found with ID: " + id);
				throw new RuntimeException("Member not found with ID: " + id);
			}
		} catch (Exception e) {
			System.out.println("Error deleting member: " + e.getMessage());
			e.printStackTrace();
			throw new RuntimeException("Failed to delete member: " + e.getMessage());
		}
	}

	@Transactional  // ADD THIS
	public void toggleMemberStatus(Long id) {
		try {
			Optional<Member> memberOpt = memberRepository.findById(id);
			if (memberOpt.isPresent()) {
				Member member = memberOpt.get();
				boolean newStatus = !member.isActive();
				member.setActive(newStatus);
				memberRepository.save(member);
				System.out.println("Member " + id + " status changed to: " + (newStatus ? "Active" : "Inactive"));
			} else {
				System.out.println("Member not found with ID: " + id);
				throw new RuntimeException("Member not found with ID: " + id);
			}
		} catch (Exception e) {
			System.out.println("Error toggling member status: " + e.getMessage());
			e.printStackTrace();
			throw new RuntimeException("Failed to toggle member status: " + e.getMessage());
		}
	}

	// READ operations - no @Transactional needed
	public List<Member> getAllMembersIncludingInactive() {
		return memberRepository.findAll();
	}

	public long getActiveMembersCount() {
		return memberRepository.countByActiveTrue();
	}

	public long getInactiveMembersCount() {
		return memberRepository.countByActiveFalse();
	}

	public List<Member> searchMembers(String query) {
		if (query == null || query.trim().isEmpty()) {
			return getAllMembersIncludingInactive();
		}
		return memberRepository
				.findByFirstNameContainingIgnoreCaseOrLastNameContainingIgnoreCaseOrEmailContainingIgnoreCase(query,
						query, query);
	}
	
}