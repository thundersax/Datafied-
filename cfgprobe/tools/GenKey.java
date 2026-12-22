import java.nio.file.Files;
import java.nio.file.Paths;
import java.security.KeyPairGenerator;

// Writes an RSA 4096 private key in PKCS#8 DER format, the format monkeyc expects.
public class GenKey {
    public static void main(String[] args) throws Exception {
        KeyPairGenerator gen = KeyPairGenerator.getInstance("RSA");
        gen.initialize(4096);
        byte[] der = gen.generateKeyPair().getPrivate().getEncoded();
        Files.write(Paths.get(args[0]), der);
    }
}
