package com.campeonato.controller;

import com.campeonato.model.Ciudad;
import com.campeonato.repository.CiudadRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/ciudades")
public class CiudadController {
    
    @Autowired
    private CiudadRepository repositorio;
    
    // ===== CRUD Completo =====
    
    @RequestMapping(value = "/listar", method = RequestMethod.GET)
    public List<Ciudad> listar() {
        return repositorio.findAll();
    }
    
    @RequestMapping(value = "/obtener/{id}", method = RequestMethod.GET)
    public ResponseEntity<Ciudad> obtener(@PathVariable int id) {
        Optional<Ciudad> ciudad = repositorio.findById(id);
        return ciudad.map(ResponseEntity::ok).orElse(ResponseEntity.notFound().build());
    }
    
    @RequestMapping(value = "/crear", method = RequestMethod.POST)
    public Ciudad crear(@RequestBody Ciudad ciudad) {
        return repositorio.save(ciudad);
    }
    
    @RequestMapping(value = "/actualizar/{id}", method = RequestMethod.PUT)
    public ResponseEntity<Ciudad> actualizar(@PathVariable int id, @RequestBody Ciudad ciudadActualizada) {
        Optional<Ciudad> ciudadExistente = repositorio.findById(id);
        if (ciudadExistente.isPresent()) {
            Ciudad ciudad = ciudadExistente.get();
            ciudad.setNombre(ciudadActualizada.getNombre());
            ciudad.setPais(ciudadActualizada.getPais());
            return ResponseEntity.ok(repositorio.save(ciudad));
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
    
    @RequestMapping(value = "/listarpais/{idPais}", method = RequestMethod.GET)
    public List<Ciudad> listarPorPais(@PathVariable int idPais) {
        return repositorio.listarPorPais(idPais);
    }
}
