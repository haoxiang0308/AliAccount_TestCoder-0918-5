using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class ProductsController : ControllerBase
    {
        private readonly ILogger<ProductsController> _logger;

        public ProductsController(ILogger<ProductsController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var products = new[]
            {
                new { Id = 1, Name = "Laptop", Price = 999.99m },
                new { Id = 2, Name = "Mouse", Price = 29.99m },
                new { Id = 3, Name = "Keyboard", Price = 79.99m }
            };

            return Ok(products);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid product ID");
            }

            var product = new { Id = id, Name = "Sample Product", Price = 199.99m };
            return Ok(product);
        }

        [HttpPost]
        public IActionResult Post([FromBody] dynamic product)
        {
            if (product == null)
            {
                return BadRequest("Product data is required");
            }

            // In a real application, you would save the product to a database
            _logger.LogInformation("Product created: {ProductName}", product?.Name?.ToString());

            return CreatedAtAction(nameof(Get), new { id = 4 }, product);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic product)
        {
            if (id <= 0 || product == null)
            {
                return BadRequest("Invalid product ID or data");
            }

            // In a real application, you would update the product in a database
            _logger.LogInformation("Product updated: {ProductId}", id);

            return NoContent();
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid product ID");
            }

            // In a real application, you would delete the product from a database
            _logger.LogInformation("Product deleted: {ProductId}", id);

            return NoContent();
        }
    }
}