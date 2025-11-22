package com.campeonato.controller;

import com.campeonato.model.Estadio;
import com.campeonato.repository.EstadioRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/estadios")
public class EstadioController {
    
    @Autowired
    private EstadioRepository repositorio;
    
    // ===== CRUD Completo =====
    
    @RequestMapping(value = "/listar", method = RequestMethod.GET)
    public List<Estadio> listar() {
        return repositorio.findAll();
    }
    
    @RequestMapping(value = "/obtener/{id}", method = RequestMethod.GET)
    public ResponseEntity<Estadio> obtener(@PathVariable int id) {
        Optional<Estadio> estadio = repositorio.findById(id);
        return estadio.map(ResponseEntity::ok).orElse(ResponseEntity.notFound().build());
    }
    
    @RequestMapping(value = "/crear", method = RequestMethod.POST)
    public Estadio crear(@RequestBody Estadio estadio) {
        return repositorio.save(estadio);
    }
    
    @RequestMapping(value = "/actualizar/{id}", method = RequestMethod.PUT)
    public ResponseEntity<Estadio> actualizar(@PathVariable int id, @RequestBody Estadio estadioActualizado) {
        Optional<Estadio> estadioExistente = repositorio.findById(id);
        if (estadioExistente.isPresent()) {
            Estadio estadio = estadioExistente.get();
            estadio.setNombre(estadioActualizado.getNombre());
            estadio.setCapacidad(estadioActualizado.getCapacidad());
            estadio.setCiudad(estadioActualizado.getCiudad());
            return ResponseEntity.ok(repositorio.save(estadio));
        }
        return ResponseEntity.notFound().build();
    }
    
    @RequestMapping(value = "/eliminar/{id}", method = RequestMethod.DELETE)
    public ResponseEntity<Void> eliminar(@PathVariable int id) {
        if (repositorio.existsById(id)) {
            repositorio.deleteById(id);
            return ResponseEntity.ok().build();
        }
        return ResponseEntity.notFound().build();
    }
    
    // ===== Métodos Especiales =====
    
    @RequestMapping(value = "/listarciudad/{idCiudad}", method = RequestMethod.GET)
    public List<Estadio> listarPorCiudad(@PathVariable int idCiudad) {
        return repositorio.listarPorCiudad(idCiudad);
    }
}
