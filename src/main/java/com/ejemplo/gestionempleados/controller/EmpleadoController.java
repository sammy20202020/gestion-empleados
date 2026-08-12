package com.ejemplo.gestionempleados.controller;

import com.ejemplo.gestionempleados.model.Empleado;
import com.ejemplo.gestionempleados.service.EmpleadoService;
import jakarta.validation.Valid;
import org.springframework.dao.DataAccessException;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/empleados")
public class EmpleadoController {

    private final EmpleadoService empleadoService;

    public EmpleadoController(EmpleadoService empleadoService) {
        this.empleadoService = empleadoService;
    }

    @GetMapping({"", "/"})
    public String listar(Model model) {
        model.addAttribute("empleados", empleadoService.listarTodos());
        return "empleados";
    }

    @GetMapping("/nuevo")
    public String mostrarFormularioCrear(Model model) {
        Empleado empleado = new Empleado();
        empleado.setActivo(true);
        model.addAttribute("empleado", empleado);
        return "crear-empleado";
    }

    @PostMapping("/guardar")
    public String guardar(
            @Valid @ModelAttribute("empleado") Empleado empleado,
            BindingResult result,
            RedirectAttributes redirectAttributes) {

        if (!result.hasFieldErrors("email")
                && empleado.getEmail() != null
                && empleadoService.emailYaExiste(empleado.getEmail(), empleado.getId())) {
            result.rejectValue("email", "email.duplicado", "Ya existe un empleado con este email.");
        }

        if (result.hasErrors()) {
            return vistaFormulario(empleado);
        }

        try {
            empleadoService.guardar(empleado);
            redirectAttributes.addFlashAttribute("mensaje", "Empleado guardado correctamente.");
            return "redirect:/empleados";
        } catch (DataIntegrityViolationException ex) {
            result.rejectValue("email", "email.duplicado", "Ya existe un empleado con este email.");
            return vistaFormulario(empleado);
        } catch (DataAccessException ex) {
            result.rejectValue("salario", "salario.invalido",
                    "El salario no es válido. Usa un número hasta 99,999,999.99");
            return vistaFormulario(empleado);
        }
    }

    private String vistaFormulario(Empleado empleado) {
        return empleado.getId() != null ? "editar-empleado" : "crear-empleado";
    }

    @GetMapping("/editar/{id}")
    public String mostrarFormularioEditar(@PathVariable Integer id, Model model, RedirectAttributes redirectAttributes) {
        return empleadoService.buscarPorId(id)
                .map(empleado -> {
                    model.addAttribute("empleado", empleado);
                    return "editar-empleado";
                })
                .orElseGet(() -> {
                    redirectAttributes.addFlashAttribute("error", "Empleado no encontrado.");
                    return "redirect:/empleados";
                });
    }

    @GetMapping("/ver/{id}")
    public String ver(@PathVariable Integer id, Model model, RedirectAttributes redirectAttributes) {
        return empleadoService.buscarPorId(id)
                .map(empleado -> {
                    model.addAttribute("empleado", empleado);
                    return "ver-empleado";
                })
                .orElseGet(() -> {
                    redirectAttributes.addFlashAttribute("error", "Empleado no encontrado.");
                    return "redirect:/empleados";
                });
    }

    @GetMapping("/eliminar/{id}")
    public String eliminar(@PathVariable Integer id, RedirectAttributes redirectAttributes) {
        if (empleadoService.buscarPorId(id).isPresent()) {
            empleadoService.eliminar(id);
            redirectAttributes.addFlashAttribute("mensaje", "Empleado eliminado correctamente.");
        } else {
            redirectAttributes.addFlashAttribute("error", "Empleado no encontrado.");
        }
        return "redirect:/empleados";
    }
}
