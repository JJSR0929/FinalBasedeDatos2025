package com.monedas.dominio;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "Usuario")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Usuario {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "Id")
    private Integer id;
    
    @Column(name = "Usuario", length = 100, nullable = false, unique = true)
    private String usuario;
    
    @Column(name = "Nombre", length = 100, nullable = false)
    private String nombre;
    
    @Column(name = "Clave", length = 100, nullable = false)
    private String clave;
    
    @Column(name = "Activo", nullable = false)
    private Boolean activo = true;
    
    @Lob
    @Column(name = "Foto")
    private byte[] foto;
}
