package com.monedas.controladores;

import com.monedas.dominio.CambioMoneda;
import com.monedas.repositorios.CambioMonedaRepositorio;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Date;
import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/cambios")
public class CambioMonedaControlador {
    
    @Autowired
    private CambioMonedaRepositorio repositorio;
    
    @RequestMapping(value = "/listar", method = RequestMethod.GET)
    public List<CambioMoneda> listar() {
        return repositorio.findAll();
    }
    
    @RequestMapping(value = "/listarPorMoneda", method = RequestMethod.GET)
    public ResponseEntity<List<CambioMoneda>> listarCambiosPorMoneda(
            @RequestParam Integer idMoneda,
            @RequestParam @DateTimeFormat(pattern = "yyyy-MM-dd") Date fechaInicio,
            @RequestParam @DateTimeFormat(pattern = "yyyy-MM-dd") Date fechaFin) {
        try {
            List<CambioMoneda> cambios = repositorio.listarCambiosPorMoneda(idMoneda, fechaInicio, fechaFin);
            return ResponseEntity.ok(cambios);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).build();
        }
    }
    
    @RequestMapping(value = "/{id}", method = RequestMethod.GET)
    public ResponseEntity<CambioMoneda> obtenerPorId(@PathVariable Integer id) {
        Optional<CambioMoneda> cambio = repositorio.findById(id);
        return cambio.map(ResponseEntity::ok)
                     .orElseGet(() -> ResponseEntity.notFound().build());
    }
    
    @RequestMapping(value = "/", method = RequestMethod.POST)
    public ResponseEntity<CambioMoneda> crear(@RequestBody CambioMoneda cambio) {
        try {
            CambioMoneda nuevoCambio = repositorio.save(cambio);
            return ResponseEntity.status(HttpStatus.CREATED).body(nuevoCambio);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).build();
        }
    }
    
    @RequestMapping(value = "/", method = RequestMethod.PUT)
    public ResponseEntity<CambioMoneda> actualizar(@RequestBody CambioMoneda cambio) {
        if (cambio.getId() == null || !repositorio.existsById(cambio.getId())) {
            return ResponseEntity.notFound().build();
        }
        try {
            CambioMoneda cambioActualizado = repositorio.save(cambio);
            return ResponseEntity.ok(cambioActualizado);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).build();
        }
    }
    
    @RequestMapping(value = "/{id}", method = RequestMethod.DELETE)
    public ResponseEntity<Void> eliminar(@PathVariable Integer id) {
        if (!repositorio.existsById(id)) {
            return ResponseEntity.notFound().build();
        }
        try {
            repositorio.deleteById(id);
            return ResponseEntity.noContent().build();
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).build();
        }
    }
}
