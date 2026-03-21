package org.techhub.controller;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.techhub.services.CartService;
import org.techhub.services.ProductService;

import org.springframework.ui.Model;

import org.techhub.model.ProductModel;

@Controller
public class UserController {

	@Autowired
	ProductService productService;
	
	@Autowired
    CartService cartService;

	
    @GetMapping("/user")
    public String loadUserPage() {
        return "User_Dashboard";   
    }
    
    @GetMapping("/UserViewProducts")
    public String viewProducts(Map<String,Object> map)
    {
        List<ProductModel> list = productService.getAllProducts();
        map.put("productList", list);

        return "UserProductView";   
    }
    
    @GetMapping("/addToCart")
    public String addToCart(@RequestParam("pid") int pid) {
        cartService.addProductToCart(pid);
        return "redirect:/UserViewProducts?msg=added";  
    }
    
    @RequestMapping("/viewCart")
    public String viewCart(Model m) {
        m.addAttribute("cartList", cartService.viewCart());
        return "CartView";
    }
}