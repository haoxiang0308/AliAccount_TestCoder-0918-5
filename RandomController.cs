using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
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
            var random = new Random();
            var randomNumber = random.Next(1, 100);
            return Ok(new { message = "Random number generated", value = randomNumber });
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }
            
            return Ok(new { id = id, message = $"Details for item {id}" });
        }

        [HttpPost]
        public IActionResult Post([FromBody] RandomRequest request)
        {
            if (request == null)
            {
                return BadRequest("Request body cannot be null");
            }

            var response = new RandomResponse
            {
                Id = new Random().Next(1, 1000),
                Message = request.Message,
                Timestamp = DateTime.UtcNow
            };

            return CreatedAtAction(nameof(Get), new { id = response.Id }, response);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] RandomRequest request)
        {
            if (id <= 0 || request == null)
            {
                return BadRequest("Invalid input parameters");
            }

            return Ok(new { id = id, message = "Item updated successfully", data = request });
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            return Ok(new { id = id, message = "Item deleted successfully" });
        }
    }

    public class RandomRequest
    {
        public string? Message { get; set; }
        public int Value { get; set; }
    }

    public class RandomResponse
    {
        public int Id { get; set; }
        public string? Message { get; set; }
        public DateTime Timestamp { get; set; }
        public int Value { get; set; }
    }
}