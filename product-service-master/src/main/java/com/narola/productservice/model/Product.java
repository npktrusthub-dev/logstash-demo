package com.narola.productservice.model;

import com.narola.productservice.common.enums.ProductStatus;
import com.narola.productservice.common.enums.converter.ProductStatusConverter;
import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "product")
@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
public class Product extends BaseModel {

    @Id
    @Column(name = "product_id")
    @GeneratedValue(strategy = GenerationType.UUID)
    private String productId;

    @Column(name = "store_id", nullable = false)
    private String storeId;

    @Column(name = "thumbnail")
    private String thumbnail;

    @Column(name = "video")
    private String video;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "category", referencedColumnName = "category_id", nullable = false)
    private Category category;

    @Column(name = "maker", length = 100)
    private String maker;

    @Column(name = "production_year", nullable = false, length = 12)
    private String productionYear;

    @Column(name = "type",length = 15)
    private String type;

    @Column(name = "customizable", nullable = false)
    private boolean customizable;

    @Column(name = "customizable_comment")
    private String customizableComment;

    @Column(name = "auto_renewal")
    private boolean autoRenewal;

    @Column(name = "shipment_time", length = 10)
    private String shipmentTime;

    @Column(name = "processing_time", length = 10)
    private String processingTime;

    @Column(name = "return_exchange_policy", length = 36)
    private String returnExchangePolicy;

    @Column(name = "shipping_price")
    private double shippingPrice;

    @Column(name = "status", nullable = false)
    @Convert(converter = ProductStatusConverter.class)
    private ProductStatus status;

}
