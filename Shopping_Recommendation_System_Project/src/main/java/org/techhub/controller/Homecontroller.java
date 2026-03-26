package org.techhub.controller;

import java.io.File;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.view.RedirectView;
import org.techhub.config.WebAppInitializer;
import org.techhub.model.CategoryModel;
import org.techhub.services.CategoryService;
import org.techhub.services.ProductService;
import org.techhub.services.TransactionService;
import org.techhub.services.UserService;
import org.springframework.ui.Model;

import org.techhub.model.ProductModel;
import org.techhub.model.User;

@Controller
public class Homecontroller {

	@Autowired 
	CategoryService categoryService;
	
	@Autowired
	ProductService productService;
	
	@Autowired
	UserService userService;
	
	@Autowired
    private TransactionService service;
	
	@GetMapping("/transactions")
    public String viewTransactions(Model model) {
        model.addAttribute("transactions", service.getAllTransactions());
        return "transactions";
    }
	
    @RequestMapping("/")
    public String homePage() {
        return "home";
    }
    
    @GetMapping("/login")
    public String loginPage() {
        return "Login";
    }

    @GetMapping("/redirect")
    public String redirect(Authentication auth) {

        String role = auth.getAuthorities().toString();

        if (role.contains("ROLE_ADMIN")) {
            return "redirect:/admin";   // ✅ CORRECT
        } else {
            return "redirect:/user";    // ✅ CORRECT
        }
    }
    
 // Load Register Page
    @GetMapping("/register")
    public String registerPage() {
        return "register";
    }

    // Save User
    @PostMapping("/register")
    public String saveUser(User user) {

        if (user.getRole() == null || user.getRole().isEmpty()) {
            user.setRole("ROLE_USER");
        }

        userService.save(user);

        return "redirect:/login";
    }

    // Email Check AJAX
    @GetMapping("/checkEmail")
    @ResponseBody
    public String checkEmail(@RequestParam("email") String email) {

        User u = userService.getUserByEmail(email);

        return (u != null) ? "EXISTS" : "AVAILABLE";
    }
    
    @RequestMapping("/admin")
    public String adminPage() {
        return "admin_Dashboard";
    }
    
    @GetMapping("/search")
    @ResponseBody
    public List<CategoryModel> searchCategory(@RequestParam("name") String name)
    {
    	List<CategoryModel> list = categoryService.getCategoryByName(name);

    	return list;
    }
    
    @GetMapping("/design")
    public String designs()
    {
    	return "index";
    }
    
    @GetMapping("/electronicProduct")
    public String electronic()
    {
    	return "Zelectronic";
    }
    
    @GetMapping("/book")
	 public String viewBooks()
	 {
		 return "ZBook";
	 }
    
    @GetMapping("/beauty")
	 public String getBeautyProducts()
	 {
		 return "ZBeauty";
	 }
    
    @GetMapping("/DressProduct")
    public String Dreass()
    {
    	return "ZDress";
    }
    
    @GetMapping("/Bags")
    public String Bags()
    {
    	return "Zbags";
    }
    
    @GetMapping("/footware")
    public String Footware()
    {
    	return "Zfootware";
    }
    @GetMapping("/newCategory")
    public String newCategory() {
        return "AddCategory";
    }
    
    @GetMapping("/viewc")
	public String viewCategory(Map<String, List<CategoryModel>> map) {
		List<CategoryModel> list = categoryService.getAllCategory();
		map.put("categoryList", list);
		return "viewCategory";

	}

    @PostMapping("/savecategory")
    public String saveCategory(CategoryModel categoryModel, Map<String, String> map) {

        boolean b = categoryService.isAddCategory(categoryModel);

        if (b) {
            map.put("msg", "Category Added Successfully");
        } else {
            map.put("msg", "Category Not Added");
        }

        return "AddCategory";
    }
    
    @PostMapping("/finalupdate")
	public RedirectView finalUpdate(CategoryModel model) {
		categoryService.isFinalUpdate(model);
		RedirectView rv = new RedirectView();
		rv.setUrl("viewc");
		return rv;
	}

    @GetMapping("/upd")
	public String updatePage(@RequestParam("cid") Integer cid, @RequestParam("cname") String name,
			Map<String, Object> map) {
		map.put("cid", cid);
		map.put("cname", name);
		return "Update";
	}
    	
    @GetMapping("/delCategory")
	public RedirectView delCategory(@RequestParam("cid") Integer cid) {
		categoryService.isDeleteCategoryById(cid);
		RedirectView rd = new RedirectView();
		rd.setUrl("viewc");
		return rd;
	}
    
    @GetMapping("/AddProduct")
    public String newProduct(Map<String,Object> map)
    {
        List<CategoryModel> list = categoryService.getAllCategory();

        map.put("catlist", list);

        return "ProductAdd";
    }

    @PostMapping("/saveproduct")
    public String saveProduct(
            @RequestParam("pname") String pname,
            @RequestParam("price") double price,
            @RequestParam("cid") int cid,
            @RequestParam("description") String description,
            @RequestParam("stock") int stock,
            @RequestParam("image") MultipartFile file,
            Map<String,String> map)
    {

        try {

            ProductModel productModel = new ProductModel();

            productModel.setPname(pname);
            productModel.setPrice(price);
            productModel.setCid(cid);
            productModel.setDescription(description);
            productModel.setStock(stock);

            if(!file.isEmpty())
            {
                String path = WebAppInitializer.imgFilepath;

                File destination = new File(path + "\\" + file.getOriginalFilename());

                file.transferTo(destination);

                productModel.setImage(file.getOriginalFilename());
            }

            boolean b = productService.isAddProduct(productModel);

            if(b)
            {
                map.put("msg","Product Added Successfully");
            }
            else
            {
                map.put("msg","Product Not Added");
            }

        } 
        catch (Exception e) {

            e.printStackTrace();
        }

        return "ProductAdd";
    }
    
    @GetMapping("/viewProduct")
    public String viewProduct(Map<String,Object> map)
    {
        List<ProductModel> list = productService.getAllProducts();

        map.put("productList", list);

        return "ProductView";
    }
    
    @GetMapping("/delProduct")
    public RedirectView delProduct(@RequestParam("pid") Integer pid) 
    {
        productService.isDeleteProductById(pid);   

        RedirectView rd = new RedirectView();
        rd.setUrl("viewProduct");               
        return rd;
    }
    
    @GetMapping("/updProduct")
    public String getProductForUpdate(@RequestParam("pid") int pid, Model model)
    {
        ProductModel product = productService.getProductById(pid);

        model.addAttribute("product", product);
        model.addAttribute("catlist", categoryService.getAllCategory());

        return "ProductUpdate";
    }


    @PostMapping("/updateproduct")
    public RedirectView updateProduct(ProductModel model,
            @RequestParam(value="file", required=false) MultipartFile file) throws Exception
    {
        if(file != null && !file.isEmpty())
        {
            String filename = file.getOriginalFilename();

            String path = WebAppInitializer.imgFilepath;

            File destination = new File(path + "\\" + filename);

            file.transferTo(destination);

            model.setImage(filename);
        }

        productService.isUpdateProduct(model);

        RedirectView rv = new RedirectView();
        rv.setUrl("viewProduct");

        return rv;
    }
    
    @GetMapping("/searchProduct")
    @ResponseBody
    public List<ProductModel> searchProduct(@RequestParam("name") String name)
    {
        List<ProductModel> list = productService.searchProductByName(name);
        return list;
    }
}