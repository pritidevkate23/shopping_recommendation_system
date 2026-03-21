package org.techhub.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.multipart.support.StandardServletMultipartResolver;
import org.springframework.web.servlet.config.annotation.EnableWebMvc;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;
import org.springframework.web.servlet.view.InternalResourceViewResolver;

@EnableWebMvc
@Configuration
@ComponentScan(basePackages = {"org.techhub"} )
public class WebMvcConfig implements WebMvcConfigurer{
	@Bean
    public InternalResourceViewResolver viewResolver()
    {
    	InternalResourceViewResolver vr=new InternalResourceViewResolver();
    	vr.setPrefix("/WEB-INF/views/");
    	vr.setSuffix(".jsp");
    	return vr;
    }
	
	@Bean
	public StandardServletMultipartResolver multipartResolver() {
	    return new StandardServletMultipartResolver();
	}
	
	public void addResourceHandlers(ResourceHandlerRegistry registry) 
	{
		registry.addResourceHandler("/resources/**")
		.addResourceLocations("/resources/");
		
		registry.addResourceHandler("/img/**")
		.addResourceLocations("/img/");
		
		registry.addResourceHandler("/images/**")
        .addResourceLocations("/images/");
	}
}
