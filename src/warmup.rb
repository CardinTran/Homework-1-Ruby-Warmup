def fib(n)
    return [] if n == 0
    return [0] if n == 1
    return [0, 1] if n == 2

    result = [0, 1]

    (2...n).each do |i|
        result << result[i-1] + result[i-2]
    end

    return result

    raise Exception, "Not Implemented"
end

def isPalindrome(n)
    stringNum = n.to_s
    stringReverse = stringNum.reverse

    if stringNum == stringReverse
        return true
    else
        return false
    end
    raise Exception, "Not Implemented"
end

def nthmax(n, a)
    return nil if a.empty?
    sorted = a.uniq.sort.reverse
    return sorted[n]

    raise Exception, "Not Implemented"
end

def freq(s)
    return "" if s.empty?
  
    characterCount = {}
    s.each_char do |char|
        characterCount[char] = characterCount[char].to_i + 1
    end
    
    maxCharacter = characterCount.max_by { |char, count| count }[0]
    
    return maxCharacter
    raise Exception, "Not Implemented"
end

def zipHash(arr1, arr2)
    return nil if arr1.length != arr2.length
    
    result = {}
    arr1.each_with_index do |key, index|
        result[key] = arr2[index]
    end
    
    return result
    raise Exception, "Not Implemented"
end

def hashToArray(hash)
    result = []
    hash.each do |key, value|
        result << [key, value]
    end
    return result
    raise Exception, "Not Implemented"
end
