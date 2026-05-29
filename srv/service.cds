using { RiskManagement as my } from '../db/schema.cds';


@path : '/service/RiskManagementService'
service RiskManagementService
{
    @cds.redirection.target
    @odata.draft.enabled
    entity Risks as
        projection on my.Risks;

    @cds.redirection.target
    @odata.draft.enabled
    entity Mitigations as
        projection on my.Mitigations;
}

annotate RiskManagementService with @requires :
[
    'authenticated-user'
];
using { API_BUSINESS_PARTNER as A2X } from './external/API_BUSINESS_PARTNER';

extend service RiskManagementService {
    entity BusinessPartner as projection on A2X.A_BusinessPartner {
        BusinessPartner,
        Customer,
        Supplier,
        BusinessPartnerCategory,
        BusinessPartnerFullName,
        BusinessPartnerIsBlocked
    }
}