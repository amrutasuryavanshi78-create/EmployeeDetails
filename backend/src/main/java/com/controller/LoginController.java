package com.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import com.model.Admin;
import com.repository.AdminRepository;
import com.service.LoginRequest;

@RestController
@CrossOrigin(origins = "*")
@RequestMapping("/api")   // 🔴 IMPORTANT
public class LoginController {

    @Autowired
    private AdminRepository adminRepository;

    @PostMapping("/login")
    public String login(@RequestBody LoginRequest request) {

        Admin admin = adminRepository
                .findByUsernameAndPassword(
                        request.getUsername(),
                        request.getPassword()
                );

        if (admin != null) {
            return "success";
        }
        return "fail";
    }
}
