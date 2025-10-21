using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private readonly ILogger<RandomController> _logger;

        public RandomController(ILogger<RandomController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new { Id = new Random().Next(1, 100), Name = "Random Item" };
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
                return BadRequest("ID must be a positive number");

            var randomValue = new { Id = id, Name = $"Random Item {id}", Value = new Random().NextDouble() };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] RandomInputModel input)
        {
            if (input == null)
                return BadRequest("Input cannot be null");

            var result = new
            {
                Id = new Random().Next(1, 1000),
                Name = input.Name,
                GeneratedValue = Guid.NewGuid().ToString(),
                Timestamp = DateTime.UtcNow
            };

            return CreatedAtAction(nameof(Get), new { id = result.Id }, result);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] RandomInputModel input)
        {
            if (id <= 0)
                return BadRequest("ID must be a positive number");
            
            if (input == null)
                return BadRequest("Input cannot be null");

            var updatedValue = new
            {
                Id = id,
                Name = input.Name,
                UpdatedValue = Guid.NewGuid().ToString(),
                Timestamp = DateTime.UtcNow
            };

            return Ok(updatedValue);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
                return BadRequest("ID must be a positive number");

            // In a real application, you would delete the actual resource
            var result = new { Message = $"Item with ID {id} has been deleted", DeletedId = id };
            return Ok(result);
        }
    }

    public class RandomInputModel
    {
        public string? Name { get; set; }
        public string? Description { get; set; }
    }
}