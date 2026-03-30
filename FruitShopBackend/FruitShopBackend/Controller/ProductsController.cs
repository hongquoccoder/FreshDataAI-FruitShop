using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System;
using FruitShopBackend;

namespace FruitShopBackend.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class ProductsController : ControllerBase
    {
        private readonly AppDbContext _context;

        public ProductsController(AppDbContext context)
        {
            _context = context;
        }

        // --- HÀM MỚI BỔ SUNG: LẤY TẤT CẢ TRÁI CÂY CHO TRANG CHỦ ---
        [HttpGet]
        public async Task<IActionResult> GetAllProducts()
        {
            var products = await _context.Products.ToListAsync();
            return Ok(products);
        }

        // --- HÀM GỢI Ý K-NN (Đã fix công thức và xuất đủ dữ liệu mới) ---
        [HttpGet("recommend/{id}")]
        public async Task<IActionResult> GetRecommendations(int id)
        {
            var target = await _context.Products.FindAsync(id);
            if (target == null) return NotFound();

            var allProducts = await _context.Products.Where(p => p.Id != id).ToListAsync();

            var recommendations = allProducts.Select(p => new 
            {
                Product = p,
                // Tính khoảng cách Euclidean dựa trên 3 thông số: Đường, pH, Chất xơ
                Distance = Math.Sqrt(
                    Math.Pow(p.SugarG - target.SugarG, 2) +
                    Math.Pow(p.AcidityPH - target.AcidityPH, 2) +
                    Math.Pow(p.FiberGPer100g - target.FiberGPer100g, 2)
                )
            })
            .OrderBy(x => x.Distance)
            .Take(3)
            .Select(x => new {
                // Trả về đủ các field cho Flutter đọc
                id = x.Product.Id,
                name = x.Product.Name,
                price = x.Product.Price,
                imageUrl = x.Product.ImageUrl,
                sugarG = x.Product.SugarG,
                calories = x.Product.Calories,
                acidityPH = x.Product.AcidityPH,
                season = x.Product.Season,
                topVitamin = x.Product.TopVitamin,
                topMineral = x.Product.TopMineral,
                waterPercent = x.Product.WaterPercent,
                fiberGPer100g = x.Product.FiberGPer100g,
                tasteProfile = x.Product.TasteProfile,
                similarityScore = Math.Round(Math.Max(0, 100 - (x.Distance * 3)), 1) 
            })
            .ToList();

            return Ok(recommendations);
        }
    }
}