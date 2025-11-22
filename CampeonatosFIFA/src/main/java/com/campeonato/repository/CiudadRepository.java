package com.campeonato.repository;

import com.campeonato.model.Ciudad;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface CiudadRepository extends JpaRepository<Ciudad, Integer> {
    
    @Query("SELECT c FROM Ciudad c WHERE c.pais.id = ?1 ORDER BY c.nombre ASC")
    List<Ciudad> listarPorPais(int idPais);
}
