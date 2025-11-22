package com.monedas.repositorios;

import com.monedas.dominio.CambioMoneda;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Date;
import java.util.List;

@Repository
public interface CambioMonedaRepositorio extends JpaRepository<CambioMoneda, Integer> {
    
    @Query("SELECT c FROM CambioMoneda c WHERE c.idMoneda = :idMoneda AND c.fecha BETWEEN :fechaInicio AND :fechaFin ORDER BY c.fecha ASC")
    List<CambioMoneda> listarCambiosPorMoneda(@Param("idMoneda") Integer idMoneda,
                                              @Param("fechaInicio") Date fechaInicio,
                                              @Param("fechaFin") Date fechaFin);
}
