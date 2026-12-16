@istest
public with sharing class accountriggerhnadlerclasstest {
    @istest
    static void testaccounttrigger() {
        String abc = 'Wassuppppppp';
        String result = '';
        //accountTriggerHandlerClass handler = new accountTriggerHandlerClass();
        result = accountTriggerHandlerClass.checkAccountExist(abc);
        System.assertEquals(abc, result);
    }
}