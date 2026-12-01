import { CustomTypeormEntityBase, CustomTypeormFields } from '@vyapti/core';
export class Organisation extends CustomTypeormEntityBase {
    static tableName = 'organisation';
    organisation_id = CustomTypeormFields.AutoPK({
        db_column: 'organisation_id',
    });
    legal_name = CustomTypeormFields.CharacterString({
        db_column: 'legal_name',
    });
    organisation_type = CustomTypeormFields.CharacterString({
        db_column: 'organisation_type',
    });
    status = CustomTypeormFields.CharacterString({ db_column: 'status' });
    deleted_at = CustomTypeormFields.Integer({
        db_column: 'deleted_at',
        null: true,
    });
}
