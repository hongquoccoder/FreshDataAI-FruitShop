using FruitShopBackend;
using Microsoft.EntityFrameworkCore;

var builder = WebApplication.CreateBuilder(args);

// 1. Kết nối Database
var connectionString = "Host=localhost;Port=5432;Database=postgres;Username=postgres;Pooling=true;Password=123456";
builder.Services.AddDbContext<AppDbContext>(options =>
    options.UseNpgsql(connectionString));

// 2. MỞ KHÓA CORS (Cho phép Web Flutter truy cập)
builder.Services.AddCors(options =>
{
    options.AddPolicy("AllowAll", policy =>
    {
        policy.AllowAnyOrigin()
              .AllowAnyMethod()
              .AllowAnyHeader();
    });
});

// 3. QUAN TRỌNG: Dùng cấu hình mặc định (Tự động chuyển Id -> id)
// Mình đã bỏ đoạn "PropertyNamingPolicy = null" đi để nó về chuẩn mặc định.
builder.Services.AddControllers();

var app = builder.Build();

// 4. Kích hoạt CORS
app.UseCors("AllowAll");

app.MapControllers();

app.Run();