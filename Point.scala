// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointApp extends App {
  // 创建一个点的实例
  val point = Point(3.5, 4.2)
  
  // 生成随机文件名
  import java.util.UUID
  val randomFileName = s"point_${UUID.randomUUID().toString}.txt"
  
  // 将点信息写入文件
  import java.io.PrintWriter
  val writer = new PrintWriter(randomFileName)
  writer.write(point.toString)
  writer.close()
  
  println(s"坐标点已保存到文件: $randomFileName")
  println(s"点的坐标: $point")
}