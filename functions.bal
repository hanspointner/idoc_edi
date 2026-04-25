
function mapArrayToRecord2(E2EDS01[] s01List) returns Ns0_TAXLoop5 {
    E2EDS01[] only010 = from var s in s01List
        where s.SUMID == "010"
        select s;

    Ns0_MOA_14[] moa14 = from var s in only010
        select {
            C516_14: {
                C51601: s.SUMID,
                C51602: s.SUMME
            }
        };

    E2EDS01? first010 = only010.length() > 0 ? only010[0] : ();

    return {
        TAX_5: {
            TAX01: "7",
            C241_5: {C24101: "VAT"},
            C243_5: {C24304: first010?.SUMME},
            TAX06: first010?.WAERQ
        },
        MOA_14: moa14
    };
}

function mapArrayToRecord3(E2EDS01[] s01List) returns Ns0_TAXLoop5 {
    E2EDS01[] only011 = from var s in s01List
        where s.SUMID == "011"
        select s;

    Ns0_MOA_14[] moa14 = from var s in only011
        select {
            C516_14: {
                C51601: s.SUMID,
                C51602: s.SUMME
            }
        };

    E2EDS01? first011 = only011.length() > 0 ? only011[0] : ();

    return {
        TAX_5: {
            TAX01: "7",
            C241_5: {C24101: "VAT"},
            C243_5: {C24304: first011?.SUMME},
            TAX06: first011?.WAERQ
        },
        MOA_14: moa14
    };
}
