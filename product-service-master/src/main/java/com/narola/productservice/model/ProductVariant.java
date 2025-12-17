package com.narola.productservice.model;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "product_variant")
@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
public class ProductVariant extends BaseModel{

    @Id
    @Column(name = "variant_id")
    @GeneratedValue(strategy = GenerationType.UUID)
    private String variantId;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "product_id", referencedColumnName = "product_id", nullable = false)
    private Product productId;

    @Column(name = "name", nullable = false, length = 50)
    private String name;

    @Column(name = "description")
    private String description;

    @Column(name = "global_price")
    private double globalPrice;

    @Column(name = "domestic_price")
    private double domesticPrice;

    @Column(name = "title", nullable = false, length = 100)
    private String title;

    @Column(name = "quantity", nullable = false)
    private int quantity;

    @Column(name = "sku", length = 100)
    private String sku;

}
