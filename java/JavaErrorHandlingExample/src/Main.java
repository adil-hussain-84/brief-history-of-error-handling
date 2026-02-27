public class Main {
    public static void main(String[] args) {
        try {
            var result = Demo.someFunction(2);
            System.out.printf("Success: %s", result);
        } catch (ClientUpgradeRequiredException e) {
            System.out.print("Error: This version of the app is no longer supported. Please upgrade to the latest version.");
        } catch (Exception e) {
            System.out.print("Error: Something went wrong. Please try again later.");
        }
    }
}
