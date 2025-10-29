# Crystal class for managing a queue
class Crystal
  def initialize
    @queue = [] of Int32 | String | Float64 | Bool
  end

  # Add an element to the end of the queue
  def enqueue(element)
    @queue << element
  end

  # Remove and return the first element from the queue
  def dequeue
    if @queue.empty?
      raise "Queue is empty"
    else
      @queue.shift
    end
  end

  # Check if the queue is empty
  def empty?
    @queue.empty?
  end

  # Get the size of the queue
  def size
    @queue.size
  end

  # Peek at the first element without removing it
  def peek
    if @queue.empty?
      raise "Queue is empty"
    else
      @queue.first
    end
  end

  # Display the queue contents
  def display
    puts @queue.inspect
  end
end

# Example usage:
# crystal_queue = Crystal.new
# crystal_queue.enqueue(1)
# crystal_queue.enqueue(2)
# crystal_queue.enqueue("hello")
# crystal_queue.display # => [1, 2, "hello"]
# puts crystal_queue.dequeue # => 1
# puts crystal_queue.size # => 2