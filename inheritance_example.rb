# Ruby class with inheritance and method overriding

# Parent class
class Animal
  def initialize(name)
    @name = name
  end

  def speak
    "#{@name} makes a sound"
  end

  def move
    "#{@name} is moving"
  end
end

# Child class that inherits from Animal
class Dog < Animal
  def initialize(name, breed)
    super(name)  # Call parent's initialize method
    @breed = breed
  end

  # Method overriding - overriding the parent's speak method
  def speak
    "#{@name} barks loudly!"
  end

  # Inherited method move is not overridden, so it uses parent's implementation
end

# Another child class
class Cat < Animal
  def initialize(name, color)
    super(name)  # Call parent's initialize method
    @color = color
  end

  # Method overriding - overriding the parent's speak method
  def speak
    "#{@name} meows softly"
  end
end

# Example usage
dog = Dog.new("Buddy", "Golden Retriever")
cat = Cat.new("Whiskers", "Orange")

puts dog.speak  # Output: Buddy barks loudly!
puts cat.speak  # Output: Whiskers meows softly
puts dog.move   # Output: Buddy is moving (inherited from parent)
puts cat.move   # Output: Whiskers is moving (inherited from parent)