package com.example.ckdtest;

import com.example.ckdtest.entity.Product;
import com.example.ckdtest.repository.ProductRepository;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;

@SpringBootTest
public class ProductServiceIntegrationTest {

    @Autowired
    private ProductRepository productRepository;

    @Test
    public void testSaveAndFindProduct() {
        // Given
        Product product = new Product("Samsung Galaxy", 899.99, "Android smartphone");
        
        // When
        Product saved = productRepository.save(product);
        List<Product> found = productRepository.findAll();

        // Then
        assertThat(saved).isNotNull();
        assertThat(saved.getId()).isNotNull();
        assertThat(found).isNotEmpty();
        assertThat(found).anyMatch(p -> p.getName().equals("Samsung Galaxy"));
    }

    @Test
    public void testDeleteProduct() {
        // Given
        Product product = new Product("ToDelete", 100.0, "To be deleted");
        Product saved = productRepository.save(product);

        // When
        productRepository.deleteById(saved.getId());

        // Then
        assertThat(productRepository.findById(saved.getId())).isEmpty();
    }
}
