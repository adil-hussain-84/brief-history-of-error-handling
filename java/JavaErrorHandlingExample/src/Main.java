public class Main {
    public static void main(String[] args) {
        try {
            var result = Demo.someFunction(2);
            System.out.printf("Success: %s", result);
        } catch (ClientUpgradeRequiredException e) {
            System.out.print("Error: Client upgrade required.");
        } catch (Exception e) {
            System.out.print("Error: Something went wrong.");
        }
    }
}
