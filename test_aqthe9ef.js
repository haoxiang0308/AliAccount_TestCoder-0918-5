const { expect } = require('chai');
const { addNumbers, multiplyNumbers } = require('./calculate');

describe('Calculate Functions', function() {
  describe('addNumbers', function() {
    it('should add two positive numbers correctly', function() {
      const result = addNumbers(2, 3);
      expect(result).to.equal(5);
    });

    it('should add two negative numbers correctly', function() {
      const result = addNumbers(-2, -3);
      expect(result).to.equal(-5);
    });

    it('should add a positive and negative number correctly', function() {
      const result = addNumbers(5, -3);
      expect(result).to.equal(2);
    });
  });

  describe('multiplyNumbers', function() {
    it('should multiply two positive numbers correctly', function() {
      const result = multiplyNumbers(3, 4);
      expect(result).to.equal(12);
    });

    it('should multiply two negative numbers correctly', function() {
      const result = multiplyNumbers(-3, -4);
      expect(result).to.equal(12);
    });

    it('should multiply a positive and negative number correctly', function() {
      const result = multiplyNumbers(5, -3);
      expect(result).to.equal(-15);
    });
  });
});