package com.tka.dsa.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.tka.dsa.model.LoanLead;

public interface LoanLeadRepository extends JpaRepository<LoanLead, Long> {
	List<LoanLead> findByStatusOrderByCreatedAtDesc(String status);

	List<LoanLead> findByApplicantNameContainingIgnoreCaseOrderByCreatedAtDesc(String applicantName);
}