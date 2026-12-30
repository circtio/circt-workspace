// Compile alongside the unchanged upstream sources. The upstream Core
// exposes the two cache interfaces, keeping guest memories outside the DUT.
import circt.stage.ChiselStage
import java.nio.file.{Files, Paths}

object Emit {
  def main(args: Array[String]): Unit = {
    val destination = Paths.get(args(0))
    def core = new mini.Core(args(1) match {
      case "area"   => mini.MiniConfig().core
      case "simple" => mini.CoreConfig(xlen = 32)
    })
    Files.writeString(destination.resolve("Core.fir"), ChiselStage.emitCHIRRTL(core))
    // A separate elaboration provides the executable oracle. Its SV never
    // enters the importer or the generated Ruby build.
    val reference = ChiselStage.emitSystemVerilog(core, firtoolOpts = Array(
      "--disable-all-randomization", "--strip-debug-info", "--lowering-options=disallowLocalVariables"
    ))
    Files.writeString(destination.resolve("reference.sv"), reference)
  }
}
