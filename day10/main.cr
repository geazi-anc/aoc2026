def conway_frequency_from(input : Array(Int32), times : Int32) : Array(Int32)
  times.times do
    map = Array(NamedTuple(freq: Int32, digit: Int32)).new

    input.each do |digit|
      if map.empty? || map.last[:digit] != digit
        map << {freq: 1, digit: digit}
        next
      end

      last = map.pop
      map << {freq: last[:freq] + 1, digit: digit}
    end

    input = map.map { |i| [i[:freq], i[:digit]] }.flatten
  end
  input
end

def part1(input : Array(Int32)) : Int32
  conway_frequency_from(input, times: 40).size
end

def part2(input : Array(Int32)) : Int32
  conway_frequency_from(input, times: 50).size
end

# main
input = [3, 1, 1, 3, 3, 2, 2, 1, 1, 3]
res1 = part1(input)
res2 = part2(input)

puts "Answer for part 1: #{res1}"
puts "Answer for part 2: #{res2}"
