public class Demo {

    static String someFunction(int clientAppVersion) throws ClientUpgradeRequiredException {
        if (clientAppVersion < 2) {
            throw new ClientUpgradeRequiredException();
        } else {
            return "Some result";
        }
    }
}
