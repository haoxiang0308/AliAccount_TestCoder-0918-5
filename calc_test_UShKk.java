import org.junit.Test;
import static org.junit.Assert.assertEquals;

public class calc_test_UShKk {
    
    @Test
    public void testAdd() {
        Calculator calculator = new Calculator();
        int result = calculator.add(2, 3);
        assertEquals(5, result);
    }
    
    @Test
    public void testAddWithNegativeNumbers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(-2, 3);
        assertEquals(1, result);
    }
    
    @Test
    public void testAddWithZeros() {
        Calculator calculator = new Calculator();
        int result = calculator.add(0, 0);
        assertEquals(0, result);
    }
}