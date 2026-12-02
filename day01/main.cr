def read_and_parse : Array(Int32)
  File.read_lines("input.txt").map { |line| line.to_i32 }
end

def frequencies_of(ids : Array(Int32)) : Array(NamedTuple(id: Int32, freq: Int32))
  ids.tally.map { |id, freq| {id: id, freq: freq} }
end

def part1(ids : Array(Int32))
  frequencies_of(ids)
    .sort! { |x, y| y[:freq] <=> x[:freq] }
    .first(3)
    .product(&.[:id])
end

def part2(ids : Array(Int32))
  frequencies_of(ids)
    .sort! { |x, y| x[:freq] <=> y[:freq] }
    .first(3)
    .product(&.[:id])
end

# main
input = read_and_parse()
res1 = part1(input)
res2 = part2(input)

puts "Answer for part 1: #{res1}"
puts "Answer for part 2: #{res2}"
