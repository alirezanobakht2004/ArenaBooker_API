package com.example.arenabooker_api.infrastructure.persistence.facility;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

import java.util.UUID;

@Entity
@Table(name = "facilities")
class FacilityEntity {
    @Id
    private UUID id;
}