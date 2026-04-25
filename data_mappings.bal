
function transform_invoice(Receive icox_xml) returns Ns0_EFACT_D01B_INVOIC => {
    BGM: {C002: {C00201: "380"}, C106: {C10601: icox_xml.idocData.E2EDK01005.BELNR}, BGM03: "9"},
    UNH: {UNH1: icox_xml.idocData.EDI_DC40.DOCNUM ?: "", UNH2: {UNH21: "INVOC", UNH22: "D", UNH23: "96A", UNH24: "EANCOM007", UNH25: ""}},
    LINLoop1: from var E2EDP01008GRPItem in icox_xml.idocData.E2EDP01008GRP
        select {
            LIN: {LIN01: E2EDP01008GRPItem.E2EDP01008.POSEX, C212_2: mapArrayToRecord1(E2EDP01008GRPItem.E2EDP19002)},
            QTY_3: {C186_3: {C18601: "47", C18602: E2EDP01008GRPItem.E2EDP01008.MENGE, C18603: ""}},
            RFFLoop5: from var E2EDP02001Item in E2EDP01008GRPItem.E2EDP02001
                where E2EDP02001Item.QUALF == "002"
                select {RFF_7: {C506_7: {C50601: "ON", C50602: E2EDP02001Item.BELNR, C50603: E2EDP02001Item.ZEILE}}}
        },
    DTM: from var E2EDK03Item in icox_xml.idocData.E2EDK03
        where E2EDK03Item.IDDAT == "003"

        select {
            C507: {C50701: "137", C50702: E2EDK03Item.DATUM}
        },
    NADLoop1: from var E2EDKA1003Item in icox_xml.idocData.E2EDKA1003
        where E2EDKA1003Item.PARVW == "RS" || E2EDKA1003Item.PARVW == "AG"

        select {NAD: {NAD01: E2EDKA1003Item.PARVW, C082: {C08201: (), C08203: ()}, C080: {C08001: ()}, C059: {C05901: ()}, NAD06: (), NAD08: (), NAD09: ()}, RFFLoop2: {RFF_2: {C506_2: {C50601: "VA", C50602: E2EDKA1003Item.PARVW == "RS" ? icox_xml.idocData.E2EDK01005?.EIGENUINR : icox_xml.idocData.E2EDK01005?.KUNDEUINR}}}},
    CUXLoop1: {CUX: {C504: {C50401: "2", C50403: "4", C50402: icox_xml.idocData.E2EDK01005?.CURCY}}},
    MOALoop4: from var E2EDS01Item in icox_xml.idocData.E2EDS01
        where E2EDS01Item.SUMID == "010"
        select {MOA_13: {C516_13: {C51601: E2EDS01Item.SUMID, C51602: E2EDS01Item.SUMME}}},
    TAXLoop5: [mapArrayToRecord2(icox_xml.idocData.E2EDS01), mapArrayToRecord3(icox_xml.idocData.E2EDS01)]

};

function mapArrayToRecord1(E2EDP19002[] items) returns Ns0_C212_2 {
    Ns0_C212_2[] matches = from var item in items
        where item.QUALF == "003" && item.IDTNR is string
        select {
            C21201: item.IDTNR,
            C21202: "b2",
            "C21203": "SRV",
            C21204: "9",
            "C21205": "1"
        };

    if matches.length() > 0 {
        return matches[0];
    }

    // required non-defaultable fields must always be present
    return {
        C21201: "",
        C21202: "",
        C21204: ""
    };
}

