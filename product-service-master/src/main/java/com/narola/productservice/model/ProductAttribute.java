package com.narola.productservice.model;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "product_attribute")
@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
public class ProductAttribute extends BaseModel{
    @Id
    @Column(name = "product_attribute_id")
    @GeneratedValue(strategy = GenerationType.UUID)
    private String productAttributeId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "variant_id", referencedColumnName = "variant_id", nullable = false)
    private ProductVariant variantId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "attribute_id", referencedColumnName = "attribute_id", nullable = false)
    private Attribute attributeId;

    @Column(name = "attribute_value", length = 100)
    private String attributeValue;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "attribute_value_id", referencedColumnName = "value_id")
    private AttributePredefinedValue attributeValueId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "attribute_unit_id", referencedColumnName = "attribute_unit_id")
    private AttributeUnit attributeUnitId;
}
