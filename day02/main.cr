enum Waypoint
  Red    = 1
  Orange
  Yellow
  Green
  Blue
  Violet

  def distance_to(other : Waypoint) : Int32
    other.value > self.value ? other.value - self.value : other.value + (6 - self.value)
  end
end

def read_and_parse_input : Array(Waypoint)
  File.read("input.txt").chars.map do |c|
    case c
    when 'r' then Waypoint::Red
    when 'o' then Waypoint::Orange
    when 'y' then Waypoint::Yellow
    when 'g' then Waypoint::Green
    when 'b' then Waypoint::Blue
    when 'v' then Waypoint::Violet
    else          Waypoint::Red
    end
  end
end

def total_distance(waypoints : Array(Waypoint)) : Int32
  _, distance = waypoints.reduce({Waypoint::Red, 0}) { |(current, distance), nex| {nex, distance + current.distance_to nex} }
  distance
end

def rearrange(waypoints : Array(Waypoint)) : Array(Waypoint)
  counts = waypoints.tally
  rearranged = Array(Waypoint).new
  current = Waypoint::Red

  waypoints.each do
    farthest, count = counts.max_by { |k, _| current.distance_to k }

    if count == 1
      counts.delete farthest
    else
      counts[farthest] = count - 1
    end

    rearranged << farthest
    current = farthest
  end

  rearranged
end

def part1(program : Array(Waypoint)) : Int32
  total_distance(program)
end

def part2(program : Array(Waypoint)) : Int32
  total_distance(rearrange(program))
end

# main
input = read_and_parse_input()
res1 = part1 input
res2 = part2 input

puts "Answer for part 1: #{res1}"
puts "Answer for part 2: #{res2}"
