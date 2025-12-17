package com.narola.productservice.model;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "units")
@NoArgsConstructor
@AllArgsConstructor
@Getter
@Setter
public class Units extends BaseModel{

    @Id
    @Column(name = "unit_id")
    @GeneratedValue(strategy = GenerationType.UUID)
    private String unitId;

    @Column(name = "unit_name", nullable = false, length = 30)
    private String unitName;

    @Column(name = "short_name", length = 10)
    private String shortName;

}
