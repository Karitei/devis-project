package com.kartei.devis_api.repository;

import com.kartei.devis_api.Entity.Client;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.UUID;

public interface ClientRepository extends JpaRepository<Client, UUID>{
}
