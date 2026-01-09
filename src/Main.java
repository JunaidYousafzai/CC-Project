import java.io.*;

public class Main {
    public static void main(String[] args) {
        try {
            System.out.println("Enter an expression (e.g., 3 + 4 * 2 or sin(0.5)):");
            Scanner scanner = new Scanner(new InputStreamReader(System.in));
            Parser parser = new Parser(scanner);
            Object result = parser.parse().value;
            System.out.println("Result: " + result);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
