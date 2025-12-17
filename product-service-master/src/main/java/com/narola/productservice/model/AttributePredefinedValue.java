package com.narola.productservice.model;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "attribute_predefined_value")
@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
public class AttributePredefinedValue extends BaseModel{

    @Id
    @Column(name = "value_id")
    @GeneratedValue(strategy = GenerationType.UUID)
    private String valueId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "attribute_id", referencedColumnName = "attribute_id", nullable = false)
    private Attribute attributeId;

    @Column(name = "value", nullable = false)
    private String value;
}
