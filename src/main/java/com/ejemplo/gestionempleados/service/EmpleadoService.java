package com.ejemplo.gestionempleados.service;

import com.ejemplo.gestionempleados.model.Empleado;
import com.ejemplo.gestionempleados.repository.EmpleadoRepository;
import java.util.List;
import java.util.Optional;
import org.springframework.stereotype.Service;

@Service
public class EmpleadoService {

    private final EmpleadoRepository empleadoRepository;

    public EmpleadoService(EmpleadoRepository empleadoRepository) {
        this.empleadoRepository = empleadoRepository;
    }

    public List<Empleado> listarTodos() {
        return empleadoRepository.findAll();
    }

    public Optional<Empleado> buscarPorId(Integer id) {
        return empleadoRepository.findById(id);
    }

    public Empleado guardar(Empleado empleado) {
        return empleadoRepository.save(empleado);
    }

    public void eliminar(Integer id) {
        empleadoRepository.deleteById(id);
    }

    public boolean emailYaExiste(String email, Integer id) {
        if (id == null) {
            return empleadoRepository.existsByEmail(email);
        }
        return empleadoRepository.existsByEmailAndIdNot(email, id);
    }
}
