
package com.nerobean.backend.dto;

import lombok.Getter;
import lombok.Setter;

import java.util.List;

@Getter
@Setter
public class OrderRequest {

    private String customerName;

    private String mobile;

    private String orderType;

    private List<OrderItemRequest> items;

    @Getter
    @Setter
    public static class OrderItemRequest {

        private Long menuItemId;

        private Long sizeId;

        private Integer quantity;
    }
}