import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class CalculatorTest6422 {

    @Test
    public void testAdd() {
        Calculator calculator = new Calculator();
        
        // Test positive numbers
        assertEquals(5, calculator.add(2, 3));
        
        // Test negative numbers
        assertEquals(-5, calculator.add(-2, -3));
        
        // Test mixed positive and negative
        assertEquals(1, calculator.add(3, -2));
        
        // Test with zero
        assertEquals(3, calculator.add(3, 0));
        assertEquals(3, calculator.add(0, 3));
        
        // Test large numbers
        assertEquals(2000000000L, calculator.add(1000000000, 1000000000));
    }
}
