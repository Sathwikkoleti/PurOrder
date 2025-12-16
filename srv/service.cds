using { Purchase.db } from '../db/schema';


service MyService @(requires : 'authenticated-user') {

    @(odata.draft.enabled : true)
    @restrict:[{grant:'*',to:'admin'}]
    entity PoHeader as projection on db.PoHeader;
    @restrict:[{grant:'READ',to:'manager'}]
    entity PoItems as projection on db.PoItems;

}