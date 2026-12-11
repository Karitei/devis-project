package com.kartei.devis_api.Entity;

import com.kartei.devis_api.common.BaseEntity;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import jakarta.validation.constraints.Email;

@Entity
@Table(name = "client")
public class Client extends BaseEntity {

    @Column(nullable = false)
    private String name;

    @Email
    @Column(nullable = false)
    private String email;

    @Column(nullable = true)
    private String company;

    @Column(nullable = true)
    private String address;


}
