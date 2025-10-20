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

        // GET: api/random
        [HttpGet]
        public IActionResult Get()
        {
            var randomData = new
            {
                Id = new Random().Next(1, 100),
                Name = "Random Item",
                Value = new Random().NextDouble() * 100,
                Timestamp = DateTime.UtcNow
            };
            
            return Ok(randomData);
        }

        // GET: api/random/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var randomData = new
            {
                Id = id,
                Name = $"Random Item {id}",
                Value = new Random().NextDouble() * 100,
                Timestamp = DateTime.UtcNow
            };
            
            return Ok(randomData);
        }

        // POST: api/random
        [HttpPost]
        public IActionResult Post([FromBody] RandomInputModel model)
        {
            if (model == null)
            {
                return BadRequest("Invalid input data");
            }

            var result = new
            {
                Id = new Random().Next(1, 1000),
                Name = model.Name ?? "Random Item",
                Value = model.Value ?? new Random().NextDouble() * 100,
                Processed = true
            };

            return CreatedAtAction(nameof(Get), new { id = result.Id }, result);
        }

        // PUT: api/random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] RandomInputModel model)
        {
            if (model == null)
            {
                return BadRequest("Invalid input data");
            }

            var result = new
            {
                Id = id,
                Name = model.Name ?? "Updated Random Item",
                Value = model.Value ?? new Random().NextDouble() * 100,
                Updated = true
            };

            return Ok(result);
        }

        // DELETE: api/random/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            var result = new
            {
                Id = id,
                Deleted = true,
                Message = $"Random item {id} has been deleted"
            };

            return Ok(result);
        }
    }

    public class RandomInputModel
    {
        public string? Name { get; set; }
        public double? Value { get; set; }
    }
}