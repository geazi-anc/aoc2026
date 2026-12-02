import scala.io.Source
import scala.util.Using

enum Waypoint:
  case Red, Orange, Yellow, Green, Blue, Violet

  def distanceTo(other: Waypoint): Int =
    if other.ordinal <= this.ordinal then other.ordinal + (6 - this.ordinal)
    else other.ordinal - this.ordinal

def readAndParseInput(): List[Waypoint] =
  Using(Source.fromFile("input.txt"))(_.toList).get.map:
    case 'r' => Waypoint.Red
    case 'o' => Waypoint.Orange
    case 'y' => Waypoint.Yellow
    case 'g' => Waypoint.Green
    case 'b' => Waypoint.Blue
    case 'v' => Waypoint.Violet

def totalDistance(program: List[Waypoint]): Int =
  val (_, distance) = program
    .foldLeft((Waypoint.Red, 0)):
      case ((current, distance), next) =>
        (next, distance + current.distanceTo(next))
  distance

def rearrangeWaypoints(waypoints: List[Waypoint]): List[Waypoint] =
  val initialCounts = waypoints.groupMapReduce(identity)(_ => 1)(_ + _)
  val (_, rearranged, _) =
    waypoints.foldLeft(Waypoint.Red, List.empty[Waypoint], initialCounts):
      case ((current, rearranged, remaining), _) =>
        val (farthest, count) = remaining.maxBy((k, _) => current.distanceTo(k))
        val nextRemaining = if count == 1 then remaining - farthest
        else remaining.updated(farthest, count - 1)

        (farthest, farthest :: rearranged, nextRemaining)
  rearranged.reverse

def part1(program: List[Waypoint]): Int = totalDistance(program)
def part2(program: List[Waypoint]): Int = totalDistance(rearrangeWaypoints(program))

// main
val input = readAndParseInput()
val res1 = part1(input)
val res2 = part2(input)

println(s"Answer for part 1: $res1")
println(s"Answer for part 2: $res2")
