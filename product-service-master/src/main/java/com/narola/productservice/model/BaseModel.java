package com.narola.productservice.model;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.fasterxml.jackson.annotation.JsonInclude;
import jakarta.persistence.Column;
import jakarta.persistence.MappedSuperclass;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@MappedSuperclass
@AllArgsConstructor
@NoArgsConstructor
@Data
@JsonInclude(JsonInclude.Include.NON_NULL)
public class BaseModel {

    @Column(name = "created_on", nullable = false)
    @JsonIgnore
    private LocalDateTime createdDate;

    @Column(name = "created_by", nullable = false)
    @JsonIgnore
    private String createdBy;

    @Column(name = "updated_on")
    @JsonIgnore
    private LocalDateTime updatedDate;

    @Column(name = "updated_by")
    @JsonIgnore
    private String updatedBy;

}
