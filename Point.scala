// 定义一个表示坐标点的Scala样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointExample extends App {
  // 创建一个坐标点实例
  val point = Point(3.5, 7.2)
  
  // 生成随机文件名
  val randomFileName = s"point_${System.currentTimeMillis()}.txt"
  
  // 将坐标点信息写入随机命名的文件中
  import java.io.PrintWriter
  val writer = new PrintWriter(randomFileName)
  try {
    writer.write(point.toString)
    println(s"坐标点已保存到文件: $randomFileName")
    println(s"坐标点信息: $point")
  } finally {
    writer.close()
  }
}