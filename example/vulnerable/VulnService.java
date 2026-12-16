public final class VulnService {
  public void execUnsafe(String cmd) throws Exception {
    Runtime.getRuntime().exec(cmd);
  }
}
