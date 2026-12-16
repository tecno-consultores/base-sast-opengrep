using System.Runtime.Serialization.Formatters.Binary;

public sealed class VulnSerializer
{
    public object CreateFormatter()
    {
        return new BinaryFormatter();
    }
}
