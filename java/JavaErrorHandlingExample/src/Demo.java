public class Demo {

    static String someFunction(int clientAppVersion) throws ClientUpgradeRequiredException {
        if (clientAppVersion < 1) {
            throw new ClientUpgradeRequiredException();
        } else {
            return "Some result";
        }
    }
}
