package com.kartei.devis_api.repository;

import com.kartei.devis_api.Entity.Quotation;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.UUID;

public interface QuotationRepository extends JpaRepository<Quotation, UUID> {
}
