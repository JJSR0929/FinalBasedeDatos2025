package com.monedas.dominio;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Date;

@Entity
@Table(name = "CambioMoneda")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class CambioMoneda {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "Id")
    private Integer id;
    
    @Column(name = "IdMoneda", nullable = false)
    private Integer idMoneda;
    
    @Column(name = "Fecha", nullable = false)
    @Temporal(TemporalType.TIMESTAMP)
    private Date fecha;
    
    @Column(name = "Cambio", nullable = false)
    private Float cambio;
    
    @ManyToOne
    @JoinColumn(name = "IdMoneda", referencedColumnName = "Id", insertable = false, updatable = false)
    private Moneda moneda;
}
