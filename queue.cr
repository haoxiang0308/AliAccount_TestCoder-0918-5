# A simple queue implementation in Crystal
class CrystalQueue(T)
  @data : Array(T)

  def initialize
    @data = Array(T).new
  end

  # Add an element to the back of the queue
  def enqueue(item : T)
    @data << item
  end

  # Remove and return the front element of the queue
  def dequeue : T?
    @data.shift
  end

  # Return the front element without removing it
  def front : T?
    @data.first?
  end

  # Check if the queue is empty
  def empty? : Bool
    @data.empty?
  end

  # Get the size of the queue
  def size : Int32
    @data.size
  end

  # Clear the queue
  def clear : Nil
    @data.clear
  end

  # String representation of the queue
  def to_s : String
    @data.to_s
  end
end

# Example usage:
# queue = CrystalQueue(Int32).new
# queue.enqueue(1)
# queue.enqueue(2)
# queue.enqueue(3)
# puts queue.dequeue # => 1
# puts queue.size    # => 2