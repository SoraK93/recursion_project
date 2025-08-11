module Fibonacci
  def self.fibs(num)
    array = [0, 1]
    
    if num == 0
      return array[0..0]
    elsif num == 1
      return array[0..1]
    else
      for i in (2...num+1)
        array << array[i-1] + array[i-2]
      end
    end

    return array
  end

  def self.fibs_rec(num)
    if num == 0
      return [0]
    elsif num == 1
      return [0, 1]
    else
      fib = self.fibs_rec(num-1)
      fib << fib[-1] + fib[-2]
    end
  end
end

num = 8
p Fibonacci.fibs(num)
p Fibonacci.fibs_rec(num)
