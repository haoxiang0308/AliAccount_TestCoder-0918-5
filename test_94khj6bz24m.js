const { add } = require('./add');
const { expect } = require('chai');

describe('Add function', function() {
  it('should add two positive numbers correctly', function() {
    const result = add(2, 3);
    expect(result).to.equal(5);
  });

  it('should add zero to a number correctly', function() {
    const result = add(5, 0);
    expect(result).to.equal(5);
  });

  it('should add negative numbers correctly', function() {
    const result = add(-2, -3);
    expect(result).to.equal(-5);
  });

  it('should add positive and negative numbers correctly', function() {
    const result = add(10, -3);
    expect(result).to.equal(7);
  });
});