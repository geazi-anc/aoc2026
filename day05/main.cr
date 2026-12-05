def read_and_parse_input
  buttons = File.read("input.txt").split(" ")

  buttons.map do |button|
    case button
    when /\[(\d+)\]/
      ->(display : String) { display == "0" ? $1 : display + $1 }
    when /\[\*(\d+)\]/
      ->(display : String) { (display.to_i * $1.to_i).to_s }
    when /\[\/(\d+)\]/
      ->(display : String) { (display.to_i // $1.to_i).to_s }
    when /\[(\d+)->(\d+)\]/
      ->(display : String) { display.gsub($1, $2) }
    when /\[oct\]/
      ->(display : String) { display.to_i.to_s(8) }
    when /\[bksp\]/
      ->(display : String) { display == "0" || display.size == 1 ? "0" : display[0, display.size - 1] }
    else
      ->(display : String) { display }
    end
  end
end

def part1(buttons : Array((String) -> String)) : Int32
  buttons.repeated_permutations(3).map do |presses|
    press1, press2, press3 = presses
    press3.call(press2.call(press1.call("0"))).to_i
  end
    .uniq
    .sum
end

def part2(buttons : Array((String) -> String)) : Int64
  visited = Set{0}
  displays = ["0"]

  while !displays.empty?
    current = displays.shift

    buttons.each do |press|
      result = press.call(current)

      if result.size > 4
        next
      end

      if visited.add?(result.to_i)
        displays.push(result)
      end
    end
  end

  visited.sum(0_i64)
end

# main
input = read_and_parse_input
res1 = part1 input
res2 = part2 input

puts "Answer for part 1: #{res1}"
puts "Answer for part 2: #{res2}"
