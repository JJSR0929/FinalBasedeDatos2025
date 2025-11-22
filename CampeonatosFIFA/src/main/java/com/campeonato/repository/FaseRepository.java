package com.campeonato.repository;

import com.campeonato.model.Fase;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface FaseRepository extends JpaRepository<Fase, Integer> {
    
    @Query("SELECT f FROM Fase f ORDER BY f.orden ASC")
    List<Fase> listarOrdenadas();
}
