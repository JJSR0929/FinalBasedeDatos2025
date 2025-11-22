package com.monedas.controladores;

import com.monedas.dominio.Moneda;
import com.monedas.repositorios.MonedaRepositorio;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/monedas")
public class MonedaControlador {
    
    @Autowired
    private MonedaRepositorio repositorio;
    
    @RequestMapping(value = "/listar", method = RequestMethod.GET)
    public List<Moneda> listar() {
        return repositorio.findAll();
    }
    
    @RequestMapping(value = "/{id}", method = RequestMethod.GET)
    public ResponseEntity<Moneda> obtenerPorId(@PathVariable Integer id) {
        Optional<Moneda> moneda = repositorio.findById(id);
        return moneda.map(ResponseEntity::ok)
                     .orElseGet(() -> ResponseEntity.notFound().build());
    }
    
    @RequestMapping(value = "/", method = RequestMethod.POST)
    public ResponseEntity<Moneda> crear(@RequestBody Moneda moneda) {
        try {
            Moneda nuevaMoneda = repositorio.save(moneda);
            return ResponseEntity.status(HttpStatus.CREATED).body(nuevaMoneda);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).build();
        }
    }
    
    @RequestMapping(value = "/", method = RequestMethod.PUT)
    public ResponseEntity<Moneda> actualizar(@RequestBody Moneda moneda) {
        if (moneda.getId() == null || !repositorio.existsById(moneda.getId())) {
            return ResponseEntity.notFound().build();
        }
        try {
            Moneda monedaActualizada = repositorio.save(moneda);
            return ResponseEntity.ok(monedaActualizada);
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
