package com.monedas.repositorios;

import com.monedas.dominio.Moneda;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface MonedaRepositorio extends JpaRepository<Moneda, Integer> {
}
