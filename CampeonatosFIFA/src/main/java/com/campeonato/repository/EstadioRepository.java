package com.campeonato.repository;

import com.campeonato.model.Estadio;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface EstadioRepository extends JpaRepository<Estadio, Integer> {
    
    @Query("SELECT e FROM Estadio e WHERE e.ciudad.id = ?1 ORDER BY e.nombre ASC")
    List<Estadio> listarPorCiudad(int idCiudad);
}
