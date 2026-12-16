import java.security.MessageDigest;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public final class SafeService {
  public ResultSet findUser(Connection conn, String id) throws Exception {
    PreparedStatement ps = conn.prepareStatement("SELECT id FROM users WHERE id = ?");
    ps.setString(1, id);
    return ps.executeQuery();
  }

  public byte[] hash(byte[] data) throws Exception {
    return MessageDigest.getInstance("SHA-256").digest(data);
  }
}
