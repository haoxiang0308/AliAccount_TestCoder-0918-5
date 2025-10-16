class CrystalQueue
  def initialize
    @queue = [] of Object
  end

  # Add an item to the end of the queue
  def enqueue(item)
    @queue << item
  end

  # Remove and return the first item from the queue
  def dequeue
    if @queue.empty?
      raise "Queue is empty"
    else
      @queue.shift
    end
  end

  # Return the first item without removing it
  def peek
    if @queue.empty?
      raise "Queue is empty"
    else
      @queue.first
    end
  end

  # Check if the queue is empty
  def empty?
    @queue.empty?
  end

  # Return the size of the queue
  def size
    @queue.size
  end

  # Clear the queue
  def clear
    @queue.clear
  end

  # Display all items in the queue
  def display
    @queue.each_with_index do |item, index|
      puts "#{index}: #{item}"
    end
  end
end

# Example usage:
# queue = CrystalQueue.new
# queue.enqueue("First")
# queue.enqueue("Second")
# queue.enqueue("Third")
# 
# puts "Queue size: #{queue.size}"
# queue.display
# 
# puts "Dequeued: #{queue.dequeue}"
# puts "Queue size after dequeue: #{queue.size}"
# 
# puts "Peek at first item: #{queue.peek}"