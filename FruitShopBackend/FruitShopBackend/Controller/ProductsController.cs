using Microsoft.AspNetCore.Mvc;          // Cần cho [Route], [ApiController], ControllerBase
using Microsoft.EntityFrameworkCore;     // Cần cho ToListAsync(), Where()
using System.Collections.Generic;        // Cần cho List<>
using System.Linq;                       // Cần cho Select()
using System.Threading.Tasks;            // Cần cho async Task
using System;                            // Cần cho Math.Sqrt, Console.WriteLine
using FruitShopBackend;                  // Cần cho AppDbContext (QUAN TRỌNG)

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

        // API lấy gợi ý: GET api/products/recommend/1
        [HttpGet("recommend/{id}")]
        public async Task<IActionResult> GetRecommendations(int id)
        {
            // --- LOG DEBUG ---
            Console.WriteLine($"---> [DEBUG] Đang nhận yêu cầu tìm ID: {id}");

            // 1. Lấy thông tin sản phẩm gốc
            var target = await _context.Products.FindAsync(id);
            
            if (target == null) 
            {
                Console.WriteLine($"---> [DEBUG] LỖI: Không tìm thấy sản phẩm ID {id}");
                return NotFound();
            }

            Console.WriteLine($"---> [DEBUG] Tìm thấy: {target.Name}. Đang tính toán...");

            // 2. Lấy danh sách các sản phẩm khác (trừ chính nó)
            var allProducts = await _context.Products
                                            .Where(p => p.Id != id)
                                            .ToListAsync();

            // 3. Tính toán khoảng cách (Euclidean Distance)
            var recommendations = allProducts.Select(p => new 
            {
                Product = p,
                Distance = Math.Sqrt(
                    Math.Pow(p.Sweetness - target.Sweetness, 2) +
                    Math.Pow(p.Sourness - target.Sourness, 2) +
                    Math.Pow(p.Crunchiness - target.Crunchiness, 2)
                )
            })
            .OrderBy(x => x.Distance) // Sắp xếp từ giống nhất -> khác nhất
            .Take(5) // Lấy 5 món
            .Select(x => x.Product)
            .ToList();

            return Ok(recommendations);
        }
    }
}