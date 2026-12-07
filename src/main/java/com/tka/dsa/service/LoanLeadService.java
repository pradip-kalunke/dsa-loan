package com.tka.dsa.service;

import java.util.List;

import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.tka.dsa.model.LoanLead;
import com.tka.dsa.repository.LoanLeadRepository;

@Service
@Transactional
public class LoanLeadService {
	private final LoanLeadRepository repo;

	public LoanLeadService(LoanLeadRepository repo) {
		this.repo = repo;
	}

	public List<LoanLead> getAll() {
		return repo.findAll(Sort.by(Sort.Direction.DESC, "createdAt"));
	}

	public LoanLead save(LoanLead lead) {
		return repo.save(lead);
	}

	public LoanLead getById(Long id) {
		return repo.findById(id)
				.orElseThrow(() -> new IllegalArgumentException("Loan lead not found: " + id));
	}

	public void delete(Long id) {
		repo.delete(getById(id));
	}

	public long count() {
		return repo.count();
	}

	public long countByStatus(String status) {
		return repo.findByStatusOrderByCreatedAtDesc(status).size();
	}

	public List<LoanLead> searchByCustomerName(String customerName) {
		String searchText = customerName == null ? "" : customerName.trim();
		return repo.findByApplicantNameContainingIgnoreCaseOrderByCreatedAtDesc(searchText);
	}
}