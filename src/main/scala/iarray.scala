// To see expected error, uncomment the directive in the next line
// //> using option -source future
@main
def demoIArray() =
  val immutable = IArray(1, 2, 3, 4)
  println(s"Before immutable=${immutable.mkString(", ")}")
  val status = immutable match
    case a: Array[Int] => a(0) = 42; "updated"
    case _ => "unaltered"
  println(s"$status -- after immutable=${immutable.mkString(", ")}")
