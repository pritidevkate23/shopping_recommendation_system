package org.techhub.controller;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.techhub.services.CartService;
import org.techhub.services.OrderService;
import org.techhub.services.ProductService;
import org.techhub.services.UserService;

import jakarta.servlet.http.HttpSession;

import org.springframework.ui.Model;
import org.techhub.model.Cart;
import org.techhub.model.Order;
import org.techhub.model.ProductModel;
import org.techhub.model.User;

@Controller
public class UserController {

	@Autowired
	ProductService productService;
	
	@Autowired
    CartService cartService;

	@Autowired
    private OrderService orderService;

	@Autowired
	UserService userService;
	
	@PostMapping("/login")
	public String loginUser(@RequestParam String email,
	                        @RequestParam String password,
	                        HttpSession session,
	                        Model model) {

	    User user = userService.login(email, password);

	    if (user != null) {

	        // ✅ STORE USER SESSION
	        session.setAttribute("uid", user.getUid());
	        session.setAttribute("user", user);

	        return "redirect:/user";   // dashboard
	    } else {
	        model.addAttribute("error", "Invalid Email or Password");
	        return "login";
	    }
	}
	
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
    
    @GetMapping("/product")
    public String productPage(@RequestParam int pid, Model model) {
        ProductModel p = productService.getProductById(pid);
        model.addAttribute("product", p);
        return "UserProductView";
    }
    
    @GetMapping("/productDetails")
    public String productDetails(
            @RequestParam(value="pid", required=false) Integer pid,
            Model m) {

        if(pid != null){
            m.addAttribute("product", productService.getProductById(pid));
        }

        return "CardAdded";
    }
    
    @GetMapping("/addToCart")
    public String addToCart(
            @RequestParam("pid") int pid,
            @RequestParam(value="qty", defaultValue="1") int qty,
            Model model) {

        cartService.addProductToCart(pid, qty);

        ProductModel p = productService.getProductById(pid);
        model.addAttribute("product", p);

        return "ProductDetail";
    }
    
    @GetMapping("/viewCart")
    public String viewCart(Model m) {
        List<Cart> list = cartService.viewCart();
        
        double total = 0;
        for(Cart c : list){
            total += c.getPrice() * c.getQuantity();
        }

        m.addAttribute("cartList", list);
        m.addAttribute("totalAmount", total);

        return "CartView";
    }
    
    @GetMapping("/addOrder")
    public String showOrderPage(Model model, Authentication auth) {
        if (auth == null || !auth.isAuthenticated()) {
            model.addAttribute("error", "Please login first.");
            return "Login";
        }
        return "OrderAdd";
    }

    @PostMapping("/placeOrder")
    public String placeOrder(@ModelAttribute Order order, Model model, Authentication auth) {

        if (auth == null || !auth.isAuthenticated()) {
            model.addAttribute("error", "Please login first to place an order.");
            return "Login";
        }

        UserDetails userDetails = (UserDetails) auth.getPrincipal();
        User user = userService.getUserByEmail(userDetails.getUsername());

        if(user == null){
            model.addAttribute("error", "User not found.");
            return "Login";
        }

        order.setUid(user.getUid());

        List<Cart> cartList = cartService.viewCart();
        double total = 0;
        for (Cart c : cartList) {
            total += c.getPrice() * c.getQuantity();
        }
        order.setTotal(total);

        orderService.placeOrder(order);

        model.addAttribute("total", total);
        return "ordersuccess";
    }
    
    // VIEW ORDERS
    @GetMapping("/myOrders")
    public String viewOrders(Authentication auth, Model model) {

        if (auth == null || !auth.isAuthenticated()) {
            model.addAttribute("error", "Please login first to view orders.");
            return "Login";
        }

        UserDetails userDetails = (UserDetails) auth.getPrincipal();
        User user = userService.getUserByEmail(userDetails.getUsername());

        if(user == null){
            model.addAttribute("error", "User not found.");
            return "Login";
        }

        List<Order> orders = orderService.getOrdersByUser(user.getUid());
        model.addAttribute("orders", orders);

        return "myOrders";
    }

    @GetMapping("/deleteOrder")
    public String deleteOrder(@RequestParam(name = "orderId") int orderId,
                              Authentication auth,
                              Model model) {

        if(auth == null || !auth.isAuthenticated()) {
            model.addAttribute("error", "Please login first.");
            return "Login";
        }

        UserDetails userDetails = (UserDetails) auth.getPrincipal();
        User user = userService.getUserByEmail(userDetails.getUsername());

        if(user == null){
            model.addAttribute("error", "User not found.");
            return "Login";
        }

        Order order = orderService.getOrderById(orderId);

        if(order != null && order.getUid() == user.getUid()){
            orderService.deleteOrder(orderId);
        } else {
            model.addAttribute("error", "You cannot delete this order.");
        }

        return "redirect:/myOrders";
    }
}