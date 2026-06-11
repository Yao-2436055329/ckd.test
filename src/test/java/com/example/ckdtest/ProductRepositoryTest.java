package com.example.ckdtest;

import com.example.ckdtest.entity.Product;
import com.example.ckdtest.repository.ProductRepository;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;
import org.springframework.boot.test.autoconfigure.orm.jpa.TestEntityManager;

import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;

@DataJpaTest
public class ProductRepositoryTest {

    @Autowired
    private TestEntityManager entityManager;

    @Autowired
    private ProductRepository productRepository;

    @Test
    public void testFindByNameContaining() {
        // Given
        Product product = new Product("iPhone 15", 999.99, "Apple smartphone");
        entityManager.persist(product);
        entityManager.flush();

        // When
        List<Product> found = productRepository.findByNameContaining("iPhone");

        // Then
        assertThat(found).isNotEmpty();
        assertThat(found.get(0).getName()).contains("iPhone");
    }

    @Test
    public void testFindByPriceLessThan() {
        // Given
        Product cheapProduct = new Product("Budget Phone", 199.99, "Cheap phone");
        Product expensiveProduct = new Product("Premium Phone", 1299.99, "Expensive phone");
        entityManager.persist(cheapProduct);
        entityManager.persist(expensiveProduct);
        entityManager.flush();

        // When
        List<Product> found = productRepository.findByPriceLessThan(500.0);

        // Then
        assertThat(found).hasSize(1);
        assertThat(found.get(0).getPrice()).isLessThan(500.0);
    }
}
