package com.monedas.controladores;

import com.monedas.dominio.Pais;
import com.monedas.repositorios.PaisRepositorio;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/paises")
public class PaisControlador {
    
    @Autowired
    private PaisRepositorio repositorio;
    
    @RequestMapping(value = "/listar", method = RequestMethod.GET)
    public List<Pais> listar() {
        return repositorio.findAll();
    }
    
    @RequestMapping(value = "/{id}", method = RequestMethod.GET)
    public ResponseEntity<Pais> obtenerPorId(@PathVariable Integer id) {
        Optional<Pais> pais = repositorio.findById(id);
        return pais.map(ResponseEntity::ok)
                   .orElseGet(() -> ResponseEntity.notFound().build());
    }
    
    @RequestMapping(value = "/", method = RequestMethod.POST)
    public ResponseEntity<Pais> crear(@RequestBody Pais pais) {
        try {
            Pais nuevoPais = repositorio.save(pais);
            return ResponseEntity.status(HttpStatus.CREATED).body(nuevoPais);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).build();
        }
    }
    
    @RequestMapping(value = "/", method = RequestMethod.PUT)
    public ResponseEntity<Pais> actualizar(@RequestBody Pais pais) {
        if (pais.getId() == null || !repositorio.existsById(pais.getId())) {
            return ResponseEntity.notFound().build();
        }
        try {
            Pais paisActualizado = repositorio.save(pais);
            return ResponseEntity.ok(paisActualizado);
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
