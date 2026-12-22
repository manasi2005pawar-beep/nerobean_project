package com.nerobean.backend.controller;

import com.nerobean.backend.dto.OrderRequest;
import com.nerobean.backend.service.OrderService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/orders")
@CrossOrigin(origins = "*")
public class OrderController {

    private final OrderService orderService;

    public OrderController(OrderService orderService) {
        this.orderService = orderService;
    }

    @PostMapping
    public ResponseEntity<Map<String, Object>> placeOrder(
            @RequestBody OrderRequest request) {
        Long orderId = orderService.placeOrder(request);

        return ResponseEntity.ok(
                Map.of(
                        "success", true,
                        "orderId", orderId,
                        "message", "Order placed successfully"));
    }
}