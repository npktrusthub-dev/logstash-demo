package com.narola.productservice.model;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "attribute")
@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
public class Attribute extends BaseModel{

    @Id
    @Column(name = "attribute_id")
    @GeneratedValue(strategy = GenerationType.UUID)
    private String attributeId;

    @Column(name = "attribute_name", nullable = false, length = 40)
    private String attributeName;

    @Column(name = "is_multi_value_supported", nullable = false)
    private boolean isMultiValueSupported;

    @Column(name = "property_value_type", length = 15)
    private String propertyValueType;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "attribute_type_id", referencedColumnName = "type_id")
    private AttributeType attributeTypeId;

    @Column(name = "variant_enabled")
    private boolean variantEnabled;

}
