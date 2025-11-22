package com.monedas.controladores;

import com.monedas.dominio.Usuario;
import com.monedas.repositorios.UsuarioRepositorio;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/usuarios")
public class UsuarioControlador {
    
    @Autowired
    private UsuarioRepositorio repositorio;
    
    @RequestMapping(value = "/listar", method = RequestMethod.GET)
    public List<Usuario> listar() {
        return repositorio.findAll();
    }
    
    @RequestMapping(value = "/{id}", method = RequestMethod.GET)
    public ResponseEntity<Usuario> obtenerPorId(@PathVariable Integer id) {
        Optional<Usuario> usuario = repositorio.findById(id);
        return usuario.map(ResponseEntity::ok)
                      .orElseGet(() -> ResponseEntity.notFound().build());
    }
    
    @RequestMapping(value = "/buscar/{usuario}", method = RequestMethod.GET)
    public ResponseEntity<Usuario> buscarPorUsuario(@PathVariable String usuario) {
        Optional<Usuario> usuarioEncontrado = repositorio.findByUsuario(usuario);
        return usuarioEncontrado.map(ResponseEntity::ok)
                                .orElseGet(() -> ResponseEntity.notFound().build());
    }
    
    @RequestMapping(value = "/", method = RequestMethod.POST)
    public ResponseEntity<Usuario> crear(@RequestBody Usuario usuario) {
        try {
            Usuario nuevoUsuario = repositorio.save(usuario);
            return ResponseEntity.status(HttpStatus.CREATED).body(nuevoUsuario);
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).build();
        }
    }
    
    @RequestMapping(value = "/", method = RequestMethod.PUT)
    public ResponseEntity<Usuario> actualizar(@RequestBody Usuario usuario) {
        if (usuario.getId() == null || !repositorio.existsById(usuario.getId())) {
            return ResponseEntity.notFound().build();
        }
        try {
            Usuario usuarioActualizado = repositorio.save(usuario);
            return ResponseEntity.ok(usuarioActualizado);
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
