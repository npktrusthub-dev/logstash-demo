package com.narola.productservice.model;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "attribute_type")
@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
public class AttributeType extends BaseModel{
    @Id
    @Column(name = "type_id")
    @GeneratedValue(strategy = GenerationType.UUID)
    private String typeId;

    @Column(name = "type_name", nullable = false, length = 30)
    private String typeName;
}
