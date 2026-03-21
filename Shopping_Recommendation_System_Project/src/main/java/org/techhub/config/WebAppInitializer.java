package org.techhub.config;

import java.io.File;

import org.springframework.web.WebApplicationInitializer;
import org.springframework.web.context.support.AnnotationConfigWebApplicationContext;
import org.springframework.web.servlet.DispatcherServlet;

import jakarta.servlet.MultipartConfigElement;
import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRegistration;

public class WebAppInitializer implements WebApplicationInitializer{

	public static String imgFilepath;

	@Override
	public void onStartup(ServletContext servletContext) throws ServletException {

		AnnotationConfigWebApplicationContext context = new AnnotationConfigWebApplicationContext();
        
		context.register(WebMvcConfig.class, DBConfig.class, SecurityConfig.class);
		//context.register(WebMvcConfig.class, DBConfig.class);

		DispatcherServlet ds = new DispatcherServlet(context);

		ServletRegistration.Dynamic servlet = servletContext.addServlet("dispatcher", ds);

		servlet.addMapping("/");
		servlet.setLoadOnStartup(1);

		// Image Folder
		File imgFile = new File("C:\\Users\\HP\\Documents\\workspace-spring-tool-suite-4-4.19.1.RELEASE\\Shopping_Recommendation_System_Project\\src\\main\\webapp\\img");

		if(!imgFile.exists())
		{
			imgFile.mkdirs();
		}

		imgFilepath = imgFile.toString();

		// Multipart Configuration
		MultipartConfigElement multiConfigElement = new MultipartConfigElement(
				"C:\\Users\\HP\\Documents\\workspace-spring-tool-suite-4-4.19.1.RELEASE\\Shopping_Recommendation_System_Project\\src\\main\\webapp\\img",
				10 * 1024 * 1024,
				20 * 1024 * 1024,
				0
		);

		servlet.setMultipartConfig(multiConfigElement);
	}
}