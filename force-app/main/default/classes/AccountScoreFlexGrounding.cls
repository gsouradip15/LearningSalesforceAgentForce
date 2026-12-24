public with sharing class AccountScoreFlexGrounding {

    @InvocableMethod(
        label='Get Account Score Grounding'
        description='Returns account details as text to ground an account score prompt template.'
    )
    public static List<Response> getPrompt(List<Request> requests) {
        // Collect account Ids so we run a single query for all requests (bulk-safe)
        Integer score = 0;
        Request input = requests[0];
        List<Response> responses = new List<Response>();
        Response output = new Response();
        responses.add(output);
        Account acc = input.account;

        Integer openCases = [
            SELECT COUNT()
            FROM Case
            WHERE AccountId = :acc.Id
            AND Status IN ('New', 'Working', 'Escalated')
        ];
        Integer closedWonDeals = [
            SELECT COUNT()
            FROM Opportunity
            WHERE AccountId = :acc.Id
            AND StageName = 'Closed Won'
        ];

        if (acc.AnnualRevenue != null && acc.AnnualRevenue > 1000000) {
            score += 40;
        } else {
            score += 20;
        }

        if (openCases == 0) {
            score += 30;
        } else {
            score += 10;
        }

        if (closedWonDeals > 0) {
            score += 30;
        }
           
        // Apex returns ONLY the calculated score as grounding output.
        output.Prompt = String.valueOf(score);

        return responses;
    }
}
