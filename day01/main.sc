import scala.io.Source
import scala.util.Using

def readAndParseInput(): List[Int] =
  Using(Source.fromFile("input.txt"))(_.getLines().toList).get.map(_.toInt)

def getFrequencyOf(ids: List[Int]): List[(id: Int, freq: Int)] =
  ids.groupBy(x => x).map((k, v) => k -> v.length).toList

def part1(ids: List[Int]): Int = getFrequencyOf(ids)
  .sortWith((x, y) => x.freq > y.freq)
  .take(3)
  .map(_.id)
  .reduce((l, r) => l * r)

def part2(ids: List[Int]): Int = getFrequencyOf(ids)
  .sortWith((x, y) => x.freq < y.freq)
  .take(3)
  .map(_.id)
  .reduce((l, r) => l * r)

// main
val input = readAndParseInput()
val res1 = part1(input)
val res2 = part2(input)

println(s"Answer for part 1: $res1")
println(s"Answer for part 2: $res2")
