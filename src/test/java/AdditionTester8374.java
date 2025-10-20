import org.junit.Test;
import static org.junit.Assert.*;

public class AdditionTester8374 {
    private Calculator calculator = new Calculator();

    @Test
    public void testAddPositiveNumbers() {
        int result = calculator.add(2, 3);
        assertEquals(5, result);
    }

    @Test
    public void testAddNegativeNumbers() {
        int result = calculator.add(-2, -3);
        assertEquals(-5, result);
    }

    @Test
    public void testAddZero() {
        int result = calculator.add(5, 0);
        assertEquals(5, result);
    }

    @Test
    public void testAddPositiveAndNegative() {
        int result = calculator.add(10, -5);
        assertEquals(5, result);
    }
}