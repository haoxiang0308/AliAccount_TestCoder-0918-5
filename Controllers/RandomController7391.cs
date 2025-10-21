using Microsoft.AspNetCore.Mvc;

namespace Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController7391 : ControllerBase
    {
        private readonly ILogger<RandomController7391> _logger;

        public RandomController7391(ILogger<RandomController7391> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var sampleData = new
            {
                Message = "Hello from Sample Controller!",
                Timestamp = DateTime.UtcNow,
                Status = "Active"
            };
            
            return Ok(sampleData);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            var sampleItem = new
            {
                Id = id,
                Name = $"Sample Item {id}",
                Description = "This is a sample item from the controller"
            };

            return Ok(sampleItem);
        }

        [HttpPost]
        public IActionResult Post([FromBody] dynamic requestData)
        {
            if (requestData == null)
            {
                return BadRequest("Request body cannot be empty");
            }

            // Process the request data here
            _logger.LogInformation($"Received POST request with data: {requestData}");

            var response = new
            {
                Success = true,
                Message = "Data received successfully",
                ReceivedAt = DateTime.UtcNow
            };

            return Ok(response);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic requestData)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            if (requestData == null)
            {
                return BadRequest("Request body cannot be empty");
            }

            var response = new
            {
                Success = true,
                Message = $"Item {id} updated successfully",
                UpdatedAt = DateTime.UtcNow
            };

            return Ok(response);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            var response = new
            {
                Success = true,
                Message = $"Item {id} deleted successfully",
                DeletedAt = DateTime.UtcNow
            };

            return Ok(response);
        }
    }
}