@isTest
private class accountriggerhnadlerclasstest {

    @isTest
    static void checkAccountExist_returnsInput() {
        String input = 'Wassuppppppp';

        Test.startTest();
        String result = accountTriggerHandlerClass.checkAccountExist(input);
        Test.stopTest();

        Assert.areEqual(input, result, 'Method should return the input string unchanged');
    }

    @isTest
    static void checkAccountExist_handlesNull() {
        Assert.isNull(accountTriggerHandlerClass.checkAccountExist(null), 'Null input should return null');
    }

    @isTest
    static void checkAccountExist_handlesEmptyString() {
        Assert.areEqual('', accountTriggerHandlerClass.checkAccountExist(''), 'Empty input should return empty string');
    }
}
