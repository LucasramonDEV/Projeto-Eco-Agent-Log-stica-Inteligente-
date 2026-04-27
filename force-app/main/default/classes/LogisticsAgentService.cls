public with sharing class LogisticsAgentService {
    
    // Este método é para o AGENTFORCE / FLOW
    @InvocableMethod(label='Consultar Status de Rastreio' description='Consulta o sistema externo via Postman')
    public static List<String> getTrackingStatusInvocable(List<String> trackingNumbers) {
        return performCallout(trackingNumbers);
    }

    // Este método é para o LWC
    @AuraEnabled(cacheable=true)
    public static List<String> getTrackingStatusLWC(List<String> trackingNumbers) {
        return performCallout(trackingNumbers);
    }

    // Lógica única de integração que serve para ambos
    private static List<String> performCallout(List<String> trackingNumbers) {
        List<String> results = new List<String>();
        
        if (trackingNumbers == null || trackingNumbers.isEmpty()) {
            return new List<String>{'Nenhum número fornecido.'};
        }

        HttpRequest req = new HttpRequest();
        req.setEndpoint('https://c2f9c7b3-93f9-425b-aeaa-b2c697694588.mock.pstmn.io/rastreio');
        req.setMethod('GET');
        req.setHeader('x-api-key', 'PMAK-69ef571a6b9df60001aacfaa-85adf910cf136858962e6327faf7a54783');

        try {
            Http http = new Http();
            HttpResponse res = http.send(req);

            if (res.getStatusCode() == 200) {
                Map<String, Object> responseBody = (Map<String, Object>) JSON.deserializeUntyped(res.getBody());
                String status = (String) responseBody.get('status');
                String local = (String) responseBody.get('last_location');
                results.add('Status: ' + status + ' | Local: ' + local);
            } else {
                results.add('Erro na API: ' + res.getStatusCode());
            }
        } catch (Exception e) {
            results.add('Erro de Conexão: ' + e.getMessage());
        }
        
        return results;
    }
}