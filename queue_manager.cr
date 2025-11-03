# Crystal class for managing a queue
class Crystal
  def initialize
    @queue = [] of Object
  end

  # Add an element to the back of the queue
  def enqueue(element)
    @queue.push(element)
  end

  # Remove and return the front element from the queue
  def dequeue
    if empty?
      raise "Queue is empty"
    end
    @queue.shift
  end

  # Return the front element without removing it
  def peek
    if empty?
      raise "Queue is empty"
    end
    @queue.first
  end

  # Check if the queue is empty
  def empty?
    @queue.empty?
  end

  # Get the size of the queue
  def size
    @queue.size
  end

  # Clear the queue
  def clear
    @queue.clear
  end

  # Display the queue contents
  def display
    puts @queue.inspect
  end
end

# Example usage:
# queue = Crystal.new
# queue.enqueue(1)
# queue.enqueue(2)
# queue.enqueue(3)
# puts queue.dequeue  # Output: 1
# puts queue.peek     # Output: 2
# puts queue.size     # Output: 2