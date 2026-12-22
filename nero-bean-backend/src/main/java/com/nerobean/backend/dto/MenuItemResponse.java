package com.nerobean.backend.dto;

import lombok.AllArgsConstructor;
import lombok.Getter;

import java.math.BigDecimal;
import java.util.List;

@Getter
@AllArgsConstructor
public class MenuItemResponse {

    private Long id;
    private String name;
    private String category;
    private String ingredients;
    private String imageUrl;
    private Boolean isAvailable;
    private Integer sortOrder;
    private List<SizeResponse> sizes;

    @Getter
    @AllArgsConstructor
    public static class SizeResponse {

        private Long id;
        private String label;
        private BigDecimal price;
    }
}
