package com.example.monitoring.controller;

import com.example.monitoring.model.Order;
import com.example.monitoring.repository.OrderRepository;
import io.micrometer.core.instrument.MeterRegistry;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Random;

@RestController
@RequestMapping("/api/orders")
public class OrderController {

    private final OrderRepository orderRepository;
    private final MeterRegistry meterRegistry;
    private final Random random = new Random();

    public OrderController(OrderRepository orderRepository, MeterRegistry meterRegistry) {
        this.orderRepository = orderRepository;
        this.meterRegistry = meterRegistry;
    }

    @PostMapping("/generate")
    public Order generateOrder() {
        Order order = new Order();
        order.setProduct("Product_" + random.nextInt(100));
        order.setQuantity(random.nextInt(10) + 1);
        order.setPrice(random.nextDouble() * 100);
        Order saved = orderRepository.save(order);

        meterRegistry.counter("orders_created_total").increment();
        return saved;
    }

    @GetMapping
    public List<Order> getAll() {
        meterRegistry.counter("orders_fetched_total").increment();
        return orderRepository.findAll();
    }
}
