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

        // GET: api/random
        [HttpGet]
        public IActionResult Get()
        {
            var randomData = new
            {
                Id = new Random().Next(1, 100),
                Name = "Sample Item",
                Description = "This is a randomly generated item",
                Timestamp = DateTime.UtcNow
            };

            return Ok(randomData);
        }

        // GET: api/random/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            var randomData = new
            {
                Id = id,
                Name = $"Item {id}",
                Description = $"Description for item {id}",
                Timestamp = DateTime.UtcNow
            };

            return Ok(randomData);
        }

        // POST: api/random
        [HttpPost]
        public IActionResult Post([FromBody] object value)
        {
            if (value == null)
            {
                return BadRequest("Request body cannot be empty");
            }

            return Ok(new { message = "Item created successfully", timestamp = DateTime.UtcNow });
        }

        // PUT: api/random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object value)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            if (value == null)
            {
                return BadRequest("Request body cannot be empty");
            }

            return Ok(new { message = $"Item {id} updated successfully", timestamp = DateTime.UtcNow });
        }

        // DELETE: api/random/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            return Ok(new { message = $"Item {id} deleted successfully", timestamp = DateTime.UtcNow });
        }
    }
}