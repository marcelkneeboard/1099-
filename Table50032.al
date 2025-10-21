table 50032 "Promo Line Filter" //50032
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Promo Code"; Code[50])
        {
            DataClassification = ToBeClassified;
        }

        field(2; "Promo Line Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Item,Brand,Customer;
            OptionCaption = 'Item,Brand,Customer';
        }

        field(3; "Promo Line Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }

        field(15; "Action"; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = Exclude,Include;
            OptionCaption = 'Exclude,Include';
        }

        field(30; "Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Promo Code", "Promo Line Type", "Promo Line Code")
        {
            Clustered = true;
        }
    }
}