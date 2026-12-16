using System.Security.Cryptography;

public sealed class SafeCrypto
{
    public byte[] Hash(byte[] data)
    {
        return SHA256.HashData(data);
    }
}
