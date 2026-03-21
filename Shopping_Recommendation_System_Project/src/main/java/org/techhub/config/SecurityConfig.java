package org.techhub.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.util.matcher.AntPathRequestMatcher;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;

@Configuration
@EnableWebSecurity
public class SecurityConfig {

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {

        http
            .csrf(csrf -> csrf.disable())
            .authorizeHttpRequests(auth -> auth

            	    .requestMatchers(new AntPathRequestMatcher("/")).permitAll()
            	    .requestMatchers(new AntPathRequestMatcher("/login")).permitAll()
            	    .requestMatchers(new AntPathRequestMatcher("/design")).permitAll()  // ✅ ADD THIS
            	    .requestMatchers(new AntPathRequestMatcher("/register")).permitAll()
            	    .requestMatchers(new AntPathRequestMatcher("/checkEmail")).permitAll()
            	    
            	    .requestMatchers(new AntPathRequestMatcher("/WEB-INF/**")).permitAll()

            	    .requestMatchers(new AntPathRequestMatcher("/admin")).hasRole("ADMIN")
            	    .requestMatchers(new AntPathRequestMatcher("/admin/**")).hasRole("ADMIN")

            	    .requestMatchers(new AntPathRequestMatcher("/user")).hasRole("USER")
            	    .requestMatchers(new AntPathRequestMatcher("/user/**")).hasRole("USER")

            	    .anyRequest().authenticated()
            	)
            .formLogin(form -> form
                .loginPage("/login")
                .loginProcessingUrl("/dologin")
                .defaultSuccessUrl("/redirect", true)
                .permitAll()
            )
            .logout(logout -> logout
                .logoutRequestMatcher(new AntPathRequestMatcher("/logout"))
                .logoutSuccessUrl("/")
            );

        return http.build();
    }
    
    @Bean
    public org.springframework.security.crypto.password.PasswordEncoder passwordEncoder() {
        return new org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder();
    }
}