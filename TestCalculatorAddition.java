import org.junit.Test;
import static org.junit.Assert.assertEquals;

public class TestCalculatorAddition {
    
    @Test
    public void testAddPositiveNumbers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(5, 3);
        assertEquals("5 + 3 should equal 8", 8, result);
    }
    
    @Test
    public void testAddNegativeNumbers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(-5, -3);
        assertEquals("-5 + (-3) should equal -8", -8, result);
    }
    
    @Test
    public void testAddPositiveAndNegativeNumber() {
        Calculator calculator = new Calculator();
        int result = calculator.add(10, -3);
        assertEquals("10 + (-3) should equal 7", 7, result);
    }
    
    @Test
    public void testAddWithZero() {
        Calculator calculator = new Calculator();
        int result = calculator.add(0, 5);
        assertEquals("0 + 5 should equal 5", 5, result);
        
        result = calculator.add(5, 0);
        assertEquals("5 + 0 should equal 5", 5, result);
    }
}