package com.tka.dsa.controller;

import java.util.List;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import com.tka.dsa.model.LoanLead;
import com.tka.dsa.service.LoanLeadService;
import jakarta.validation.Valid;

@Controller
public class LoanLeadController {
	private final LoanLeadService service;

	public LoanLeadController(LoanLeadService service) {
		this.service = service;
	}

	@GetMapping("/")
	public String dashboard(Model model) {
		model.addAttribute("total", service.count());
		model.addAttribute("newCount", service.countByStatus("NEW"));
		model.addAttribute("inProgress", service.countByStatus("IN_PROGRESS"));
		model.addAttribute("approved", service.countByStatus("APPROVED"));
		model.addAttribute("recentLeads", service.getAll().stream().limit(5).toList());
		return "dashboard";
	}

	@GetMapping("/leads")
	public String list(@RequestParam(required = false) String q, Model model) {
		String searchText = q == null ? "" : q.trim();
		boolean searchPerformed = !searchText.isEmpty();
		List<LoanLead> leads = searchPerformed
				? service.searchByCustomerName(searchText)
				: service.getAll();

		model.addAttribute("leads", leads);
		model.addAttribute("q", searchText);
		model.addAttribute("searchPerformed", searchPerformed);
		return "leads";
	}

	@GetMapping("/leads/new")
	public String createForm(Model model) {
		LoanLead lead = new LoanLead();
		lead.setDsaName("Pradip");
		model.addAttribute("lead", lead);
		return "lead-form";
	}

	@PostMapping("/leads/save")
	public String save(@Valid @ModelAttribute("lead") LoanLead lead, BindingResult result, Model model) {
		if (result.hasErrors())
			return "lead-form";
		service.save(lead);
		return "redirect:/leads";
	}

	@GetMapping("/leads/edit/{id}")
	public String edit(@PathVariable Long id, Model model) {
		model.addAttribute("lead", service.getById(id));
		return "lead-form";
	}

	@GetMapping("/leads/view/{id}")
	public String view(@PathVariable Long id, Model model) {
		model.addAttribute("lead", service.getById(id));
		return "lead-view";
	}

	@PostMapping("/leads/status/{id}")
	public String updateStatus(@PathVariable Long id, @RequestParam String status,
			@RequestParam(required = false) String remarks) {
		LoanLead lead = service.getById(id);
		lead.setStatus(status);
		lead.setRemarks(remarks);
		service.save(lead);
		return "redirect:/leads/view/" + id;
	}

	@PostMapping("/leads/delete/{id}")
	public String delete(@PathVariable Long id) {
		service.delete(id);
		return "redirect:/leads";
	}
}