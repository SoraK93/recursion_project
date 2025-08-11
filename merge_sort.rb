module Sort
  def self.merge_sort(array)
    if array.length < 2
      return array
    else
      low = 0
      high = array.length
      mid = low + (high - low) / 2
      left = self.merge_sort(array[low...mid])
      right = self.merge_sort(array[mid..])
      self.merge(left, right)
    end
  end

  def self.merge(l_array, r_array)
    left = 0
    right = 0
    result = []
    
    while left < l_array.length && right < r_array.length
      if l_array[left] <= r_array[right]
        result << l_array[left]
        left += 1
      else
        result << r_array[right]
        right += 1
      end
    end
    
    if left < l_array.length
      result.concat(l_array[left..])
    end
    
    if right < r_array.length
      result.concat(r_array[right..])
    end

    return result
  end
end

array = [3, 2, 1, 13, 8, 5, 0, 1]
array2 = [105, 79, 100, 110]
p Sort.merge_sort(array)
p Sort.merge_sort(array2)