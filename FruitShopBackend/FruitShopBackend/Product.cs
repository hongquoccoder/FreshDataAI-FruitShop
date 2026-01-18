namespace FruitShopBackend;

public class Product
{
    public int Id { get; set; }
    public string Name { get; set; } = string.Empty;
    public decimal Price { get; set; }
    public string ImageUrl { get; set; } = string.Empty;
    public double Sweetness { get; set; }
    public double Sourness { get; set; }
    public double Crunchiness { get; set; }
}