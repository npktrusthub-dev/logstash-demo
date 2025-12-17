package com.narola.productservice.model;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "attribute_unit")
@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
public class AttributeUnit extends BaseModel{
    @Id
    @Column(name = "attribute_unit_id")
    @GeneratedValue(strategy = GenerationType.UUID)
    private String attributeUnitId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "attribute_id", referencedColumnName = "attribute_id", nullable = false)
    private Attribute attributeId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "unit_id", referencedColumnName = "unit_id", nullable = false)
    private Units unitId;
}
