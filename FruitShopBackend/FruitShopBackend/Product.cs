namespace FruitShopBackend;

public class Product
{
    // --- Nhóm 1: Thông tin cơ bản (Dùng để hiển thị lên Flutter UI) ---
    public int Id { get; set; }
    public string Name { get; set; } = string.Empty; // Map với cột fruit_name
    public decimal Price { get; set; }               // Sinh thêm để làm web bán hàng
    public string ImageUrl { get; set; } = string.Empty; // Sinh thêm để load ảnh

    // --- Nhóm 2: Đặc trưng Content-based (Lấy từ Dataset Kaggle) ---
    public double SugarG { get; set; }               // Lượng đường (kiểu double vì có số thập phân)
    public int Calories { get; set; }                // Calo (kiểu int)
    public double AcidityPH { get; set; }            // Độ pH chua (kiểu double)
    public string Season { get; set; } = string.Empty; // Mùa vụ
    public string TopVitamin { get; set; } = string.Empty; // Vitamin chính
    public string TopMineral { get; set; } = string.Empty; // Khoáng chất chính
    public int WaterPercent { get; set; }            // Tỷ lệ nước (kiểu int)
    public double FiberGPer100g { get; set; }        // Lượng chất xơ (kiểu double)
    public string TasteProfile { get; set; } = string.Empty; // Vị đặc trưng (Ngọt, Chua...)
}