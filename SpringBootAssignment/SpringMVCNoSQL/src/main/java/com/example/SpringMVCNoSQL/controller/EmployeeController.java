package com.example.SpringMVCNoSQL.controller;

import com.example.SpringMVCNoSQL.dto.EmployeeRequestDto;
import com.example.SpringMVCNoSQL.model.Employee;
import com.example.SpringMVCNoSQL.service.EmployeeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;


@Controller

public class EmployeeController {

    @Autowired
    private EmployeeService employeeService;

    // Landing Page
    @GetMapping("/")
    public String home(Model model) {

        model.addAttribute("employee", new Employee());

        return "index";
    }

    @GetMapping("/employees/displayAll")
    public String getAllEmployees(Model model) {
        model.addAttribute("employees", employeeService.getEmployees());
        return "employees";
    }

    @GetMapping("/employees/{id}")
    public String getEmployeeByID(@PathVariable("id") Integer id, Model model) {
        model.addAttribute("employee", employeeService.getEmployeeByID(id));
        return "update";
    }

    @PostMapping("/employees")
    public String saveEmployeeDetails(@ModelAttribute EmployeeRequestDto employeeRequestDto) {

        employeeService.saveEmployee(employeeRequestDto);
        return "redirect:/employees/displayAll";
    }

    @PostMapping("/employees/update/{id}")
    public String updateEmployee(@PathVariable Integer id,
                                 @ModelAttribute EmployeeRequestDto requestDto) {

        employeeService.updateEmployee(id, requestDto);
        return "redirect:/employees/displayAll";

    }

    @GetMapping("/employees/delete/{id}")
    String deleteEmployeeByID(@PathVariable("id") Integer id) {
        employeeService.deleteEmployeeByID(id);
        return "redirect:/employees/displayAll";

    }

    @GetMapping("/employees/deleteAll")
    String deleteAllEmployees() {
        employeeService.deleteAllEmployees();
        return "redirect:/employees/displayAll";
    }


}
