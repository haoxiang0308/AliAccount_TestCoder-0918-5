using Microsoft.AspNetCore.Mvc;
using System;
using System.Collections.Generic;
using System.Linq;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class JDwOcAyqVtController : ControllerBase
    {
        private static readonly string[] Summaries = new[]
        {
            "Freezing", "Bracing", "Chilly", "Cool", "Mild", "Warm", "Balmy", "Hot", "Sweltering", "Scorching"
        };

        [HttpGet]
        public ActionResult<IEnumerable<string>> Get()
        {
            var rng = new Random();
            return Ok(Enumerable.Range(1, 5).Select(index => new
            {
                Id = index,
                Date = DateTime.Now.AddDays(index),
                TemperatureC = rng.Next(-20, 55),
                Summary = Summaries[rng.Next(Summaries.Length)]
            }).ToArray());
        }

        [HttpGet("{id}")]
        public ActionResult<string> Get(int id)
        {
            return Ok(new { 
                Id = id, 
                Name = "Sample Item", 
                Description = $"This is sample item with ID {id}",
                CreatedAt = DateTime.Now 
            });
        }

        [HttpPost]
        public ActionResult<string> Post([FromBody] dynamic value)
        {
            return Ok(new { 
                Message = "Item created successfully", 
                Data = value,
                CreatedAt = DateTime.Now 
            });
        }

        [HttpPut("{id}")]
        public ActionResult<string> Put(int id, [FromBody] dynamic value)
        {
            return Ok(new { 
                Message = $"Item {id} updated successfully", 
                Data = value,
                UpdatedAt = DateTime.Now 
            });
        }

        [HttpDelete("{id}")]
        public ActionResult<string> Delete(int id)
        {
            return Ok(new { 
                Message = $"Item {id} deleted successfully",
                DeletedAt = DateTime.Now 
            });
        }
    }
}