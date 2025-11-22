package com.campeonato.repository;

import com.campeonato.model.Encuentro;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface EncuentroRepository extends JpaRepository<Encuentro, Integer> {
    
    @Query("SELECT e FROM Encuentro e WHERE e.campeonato.id = ?1 ORDER BY e.fechaHora ASC")
    List<Encuentro> listarPorCampeonato(int idCampeonato);
    
    @Query("SELECT e FROM Encuentro e WHERE e.grupo.id = ?1 ORDER BY e.fechaHora ASC")
    List<Encuentro> listarPorGrupo(int idGrupo);
    
    @Query("SELECT e FROM Encuentro e WHERE e.fase.id = ?1 ORDER BY e.fechaHora ASC")
    List<Encuentro> listarPorFase(int idFase);
    
    @Query("SELECT e FROM Encuentro e WHERE e.paisLocal.id = ?1 OR e.paisVisitante.id = ?1 ORDER BY e.fechaHora ASC")
    List<Encuentro> listarPorPais(int idPais);
}
