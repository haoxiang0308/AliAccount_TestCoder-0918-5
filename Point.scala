// 定义一个Scala样例类表示坐标点
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointApp extends App {
  // 创建一个坐标点实例
  val point = Point(3.5, 4.2)
  println(s"创建的坐标点: $point")
  
  // 生成随机文件名并保存坐标点信息
  import java.io.PrintWriter
  import scala.util.Random
  
  val randomFileName = s"point_${Random.nextInt(10000)}.txt"
  val writer = new PrintWriter(randomFileName)
  writer.write(point.toString)
  writer.close()
  
  println(s"坐标点已保存到文件: $randomFileName")
}