package com.nerobean.backend.service;

import com.nerobean.backend.dto.OrderRequest;
import com.nerobean.backend.entity.Customer;
import com.nerobean.backend.entity.MenuItem;
import com.nerobean.backend.entity.MenuItemSize;
import com.nerobean.backend.entity.Order;
import com.nerobean.backend.entity.OrderItem;
import com.nerobean.backend.repository.CustomerRepository;
import com.nerobean.backend.repository.MenuItemRepository;
import com.nerobean.backend.repository.OrderItemRepository;
import com.nerobean.backend.repository.OrderRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Service
public class OrderService {

    private final CustomerRepository customerRepository;
    private final OrderRepository orderRepository;
    private final OrderItemRepository orderItemRepository;
    private final MenuItemRepository menuItemRepository;

    public OrderService(
            CustomerRepository customerRepository,
            OrderRepository orderRepository,
            OrderItemRepository orderItemRepository,
            MenuItemRepository menuItemRepository) {
        this.customerRepository = customerRepository;
        this.orderRepository = orderRepository;
        this.orderItemRepository = orderItemRepository;
        this.menuItemRepository = menuItemRepository;
    }

    @Transactional
    public Long placeOrder(OrderRequest request) {

        Customer customer = customerRepository
                .findByMobile(request.getMobile())
                .orElseGet(() -> {
                    Customer newCustomer = new Customer();
                    newCustomer.setName(request.getCustomerName());
                    newCustomer.setMobile(request.getMobile());
                    newCustomer.setCreatedAt(LocalDateTime.now());

                    return customerRepository.save(newCustomer);
                });

        customer.setName(request.getCustomerName());
        customer = customerRepository.save(customer);

        Order order = new Order();

        order.setCustomer(customer);
        order.setOrderType(request.getOrderType());
        order.setStatus("PLACED");
        order.setCreatedAt(LocalDateTime.now());
        order.setTotalAmount(BigDecimal.ZERO);

        order = orderRepository.save(order);

        BigDecimal totalAmount = BigDecimal.ZERO;

        for (OrderRequest.OrderItemRequest requestItem : request.getItems()) {

            MenuItem menuItem = menuItemRepository
                    .findById(requestItem.getMenuItemId())
                    .orElseThrow(() -> new RuntimeException(
                            "Menu item not found: "
                                    + requestItem.getMenuItemId()));

            MenuItemSize selectedSize = menuItem
                    .getSizes()
                    .stream()
                    .filter(size -> size.getId()
                            .equals(requestItem.getSizeId()))
                    .findFirst()
                    .orElseThrow(() -> new RuntimeException(
                            "Menu item size not found: "
                                    + requestItem.getSizeId()));

            BigDecimal unitPrice = selectedSize.getPrice();

            BigDecimal itemTotal = unitPrice.multiply(
                    BigDecimal.valueOf(requestItem.getQuantity()));

            OrderItem orderItem = new OrderItem();

            orderItem.setOrder(order);
            orderItem.setMenuItem(menuItem);
            orderItem.setMenuItemSize(selectedSize);
            orderItem.setQuantity(requestItem.getQuantity());
            orderItem.setUnitPrice(unitPrice);
            orderItem.setTotalPrice(itemTotal);

            orderItemRepository.save(orderItem);

            totalAmount = totalAmount.add(itemTotal);
        }

        order.setTotalAmount(totalAmount);
        orderRepository.save(order);

        return order.getId();
    }
}
