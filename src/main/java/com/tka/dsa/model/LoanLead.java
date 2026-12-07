package com.tka.dsa.model;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;

@Entity
@Table(name="loan_leads")
public class LoanLead {
 @Id @GeneratedValue(strategy=GenerationType.IDENTITY) private Long id;
 @NotBlank @Size(max=100) private String applicantName;
 @NotBlank @Email @Column(unique=true) private String email;
 @NotBlank @Pattern(regexp="[6-9][0-9]{9}", message="Enter a valid 10-digit Indian mobile number") private String mobile;
 @NotBlank private String loanType;
 @NotNull @DecimalMin("10000.00") private BigDecimal requestedAmount;
 @NotBlank private String city;
 @NotBlank private String employmentType;
 @NotBlank private String dsaName;
 @NotBlank private String status = "NEW";
 @Column(length=1000) private String remarks;
 private LocalDateTime createdAt = LocalDateTime.now();

 public Long getId(){return id;} public void setId(Long id){this.id=id;}
 public String getApplicantName(){return applicantName;} public void setApplicantName(String v){applicantName=v;}
 public String getEmail(){return email;} public void setEmail(String v){email=v;}
 public String getMobile(){return mobile;} public void setMobile(String v){mobile=v;}
 public String getLoanType(){return loanType;} public void setLoanType(String v){loanType=v;}
 public BigDecimal getRequestedAmount(){return requestedAmount;} public void setRequestedAmount(BigDecimal v){requestedAmount=v;}
 public String getCity(){return city;} public void setCity(String v){city=v;}
 public String getEmploymentType(){return employmentType;} public void setEmploymentType(String v){employmentType=v;}
 public String getDsaName(){return dsaName;} public void setDsaName(String v){dsaName=v;}
 public String getStatus(){return status;} public void setStatus(String v){status=v;}
 public String getRemarks(){return remarks;} public void setRemarks(String v){remarks=v;}
 public LocalDateTime getCreatedAt(){return createdAt;} public void setCreatedAt(LocalDateTime v){createdAt=v;}
}
