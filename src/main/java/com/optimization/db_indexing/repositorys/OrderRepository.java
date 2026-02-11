package com.optimization.db_indexing.repositorys;

import com.optimization.db_indexing.entities.Order;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;

@Repository
public interface OrderRepository extends JpaRepository<Order, Long> {
    List<Order> findByCustomerIdAndStatusAndCreatedAtBetween(
            Long customerId,
            String status,
            LocalDateTime start,
            LocalDateTime end
    );
}
