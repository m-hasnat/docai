class RunCacheService
  def initialize
    @store = {}
  end

  def fetch(key, &block)
    if @store.key?(key)
      puts "🟢 RUN CACHE HIT: #{key}"
      @store[key]
    else
      puts "🔴 RUN CACHE MISS: #{key}"
      @store[key] = block.call
    end
  end

  def clear
    @store = {}
    puts "🧹 Run cache cleared"
  end
end
