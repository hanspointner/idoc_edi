import ballerina/data.xmldata;

const string? RECEIVE_NS = "http://Microsoft.LobServices.Sap/2007/03/Idoc/3/INVOIC01//702/Receive";
const string? INVOIC_NS = "http://Microsoft.LobServices.Sap/2007/03/Types/Idoc/3/INVOIC01//702";
const string? COMMON_NS = "http://Microsoft.LobServices.Sap/2007/03/Types/Idoc/Common/";

@xmldata:Namespace {uri: COMMON_NS}
type InvoiceDocNum record {|
    string? \#content;
|};

@xmldata:Namespace {uri: INVOIC_NS}
type InvoiceEdiDc40 record {|
    @xmldata:Namespace {uri: COMMON_NS}
    string? DOCNUM;
|};

@xmldata:Namespace {uri: INVOIC_NS}
type InvoiceHeader record {|
    string? CURCY?;
    string? KUNDEUINR?;
    string? EIGENUINR?;
    string? BELNR;
|};

@xmldata:Namespace {uri: INVOIC_NS}
type InvoiceDateSegment record {|
    string? IDDAT;
    string? DATUM;
|};

@xmldata:Namespace {uri: INVOIC_NS}
type InvoicePaymentTerms record {|
    string? QUALF;
    string? TAGE;
    string? PRZNT;
    string? ZTERM_TXT;
|};

@xmldata:Namespace {uri: INVOIC_NS}
type InvoiceLineItem record {|
    string? POSEX;
    string? MENGE;
    string? MENEE;
|};

@xmldata:Namespace {
    uri: "http://Microsoft.LobServices.Sap/2007/03/Types/Idoc/3/INVOIC01//702"
}
type InvoiceLineGroup record {|
    InvoiceLineItem E2EDP01008;
    E2EDP02001[] E2EDP02001;
    E2EDP19002[] E2EDP19002;
|};

@xmldata:Namespace {
    uri: "http://Microsoft.LobServices.Sap/2007/03/Idoc/3/INVOIC01//702/Receive"
}
type InvoiceIdocData record {|
    @xmldata:Namespace {
        uri: "http://Microsoft.LobServices.Sap/2007/03/Types/Idoc/3/INVOIC01//702"
    }
    InvoiceEdiDc40 EDI_DC40;
    @xmldata:Namespace {
        uri: "http://Microsoft.LobServices.Sap/2007/03/Types/Idoc/3/INVOIC01//702"
    }
    InvoiceHeader E2EDK01005;
    @xmldata:Namespace {
        uri: "http://Microsoft.LobServices.Sap/2007/03/Types/Idoc/3/INVOIC01//702"
    }
    E2EDKA1003[] E2EDKA1003;
    @xmldata:Namespace {
        uri: "http://Microsoft.LobServices.Sap/2007/03/Types/Idoc/3/INVOIC01//702"
    }
    InvoiceDateSegment[] E2EDK03;
    @xmldata:Namespace {
        uri: "http://Microsoft.LobServices.Sap/2007/03/Types/Idoc/3/INVOIC01//702"
    }
    InvoicePaymentTerms[] E2EDK18;
    @xmldata:Namespace {
        uri: "http://Microsoft.LobServices.Sap/2007/03/Types/Idoc/3/INVOIC01//702"
    }
    InvoiceLineGroup[] E2EDP01008GRP;
       @xmldata:Namespace {
        uri: "http://Microsoft.LobServices.Sap/2007/03/Types/Idoc/3/INVOIC01//702"
       }
      E2EDS01[] E2EDS01;
|};

@xmldata:Name {value: "Receive"}
@xmldata:Namespace {uri: RECEIVE_NS}
type Receive record {|
    InvoiceIdocData idocData;
|};

type UNH2 record {
    string? UNH21;
    string? UNH22;
    string? UNH23;
    string? UNH24;
    string? UNH25;
};

type UNH record {
    string? UNH1;
    UNH2 UNH2;
};

type Ns0_C002 record {
    string? C00201;
};

type Ns0_C106 record {
    string? C10601;
};
@xmldata:Namespace {prefix: "ns0", uri: "http://schemas.microsoft.com/BizTalk/EDI/EDIFACT/2006"}
type Ns0_BGM record {
    Ns0_C002 C002;
    Ns0_C106 C106;
    string? BGM03;
};
@xmldata:Namespace {prefix: "ns0", uri: "http://schemas.microsoft.com/BizTalk/EDI/EDIFACT/2006"}

type Ns0_C507 record {
    string? C50701;
    string? C50702;
};
@xmldata:Namespace {prefix: "ns0", uri: "http://schemas.microsoft.com/BizTalk/EDI/EDIFACT/2006"}

type Ns0_DTM record {
    Ns0_C507 C507;
};

type Ns0_C107 record {
};

type Ns0_C108 record {
    string? C10801;
};

type Ns0_FTX record {
    string? FTX01;
    Ns0_C107 C107;
    Ns0_C108 C108;
};

type Ns0_C506 record {
    string? C50601;
    string? C50602;
};

type Ns0_RFF record {
    Ns0_C506 C506;
};

type Ns0_C507_2 record {
    string? C50701;
    string? C50702;
    string? C50703;
};

type Ns0_DTM_2 record {
    Ns0_C507_2 C507_2;
};
@xmldata:Namespace {prefix: "ns0", uri: "http://schemas.microsoft.com/BizTalk/EDI/EDIFACT/2006"}

type Ns0_RFFLoop1 record {
    Ns0_RFF RFF;
    Ns0_DTM_2 DTM_2;
};

type Ns0_C082 record {
    string? C08201;
    string? C08203;
};

type Ns0_C080 record {
    string? C08001;
};

type Ns0_C059 record {
    string? C05901;
};
@xmldata:Namespace {prefix: "ns0", uri: "http://schemas.microsoft.com/BizTalk/EDI/EDIFACT/2006"}

type Ns0_NAD record {
    string? NAD01;
    Ns0_C082 C082;
    Ns0_C080 C080;
    Ns0_C059 C059;
    string? NAD06;
    string? NAD08;
    string? NAD09;
};

type Ns0_C506_2 record {
    string? C50601;
    string? C50602;
};

type Ns0_RFF_2 record {
    Ns0_C506_2 C506_2;
};

type Ns0_RFFLoop2 record {
    Ns0_RFF_2 RFF_2;
};

type Ns0_NADLoop1 record {
    Ns0_NAD NAD;
    Ns0_RFFLoop2 RFFLoop2;
};

type Ns0_C504 record {
    string? C50401;
    string? C50402;
    string? C50403;
};

type Ns0_CUX record {
    Ns0_C504 C504;
};

type Ns0_CUXLoop1 record {
    Ns0_CUX CUX;
};

type Ns0_C112 record {
    string? C11201;
    string? C11203;
    string? C11204;
};

type Ns0_PAT record {
    string? PAT01;
    Ns0_C112 C112;
};

type Ns0_PATLoop1 record {
    Ns0_PAT PAT;
};

type Ns0_LIN record {
    string? LIN01;
    string? LIN02?;
    Ns0_C212_2 C212_2?;
};

type Ns0_C212_2 record {
    string? C21201;
    string? C21202;
    string? C21204;
};

type Ns0_PIA record {
    string? PIA01;
    Ns0_C212_2 C212_2;
};

type Ns0_C273_2 record {
    string? C27304;
};

type Ns0_IMD_2 record {
    string? IMD01;
    Ns0_C273_2 C273_2;
};

type Ns0_C186_3 record {
    string? C18601;
    string? C18602;
    string? C18603;
};

type Ns0_QTY_3 record {
    Ns0_C186_3 C186_3;
};

type Ns0_C516_7 record {
    string? C51601;
    string? C51602;
};

type Ns0_MOA_7 record {
    Ns0_C516_7 C516_7;
};

type Ns0_MOALoop2 record {
    Ns0_MOA_7 MOA_7;
};

type Ns0_C509 record {
    string? C50901;
    string? C50902;
};

type Ns0_PRI record {
    Ns0_C509 C509;
};

type Ns0_PRILoop1 record {
    Ns0_PRI PRI;
};

type Ns0_C506_7 record {
    string? C50601;
    string? C50602;
    string? C50603;
};

type Ns0_RFF_7 record {
    Ns0_C506_7 C506_7;
};

type Ns0_C507_16 record {
    string? C50701;
    string? C50702;
    string? C50703;
};

type Ns0_DTM_16 record {
    Ns0_C507_16 C507_16;
};

type Ns0_RFFLoop5 record {
    Ns0_RFF_7 RFF_7;
    Ns0_DTM_16 DTM_16?;
};

type Ns0_C241_3 record {
    string? C24101;
};

type Ns0_C243_3 record {
    string? C24304;
};

type Ns0_TAX_3 record {
    string? TAX01;
    Ns0_C241_3 C241_3;
    Ns0_C243_3 C243_3;
    string? TAX06;
};

type Ns0_C516_9 record {
    string? C51601;
    string? C51602;
};

type Ns0_MOA_9 record {
    Ns0_C516_9 C516_9;
};

type Ns0_TAXLoop3 record {
    Ns0_TAX_3 TAX_3;
    Ns0_MOA_9 MOA_9;
};
@xmldata:Namespace {prefix: "ns0", uri: "http://schemas.microsoft.com/BizTalk/EDI/EDIFACT/2006"}
type Ns0_LINLoop1 record {
    Ns0_LIN LIN;
    Ns0_PIA PIA?;
    Ns0_IMD_2 IMD_2?;
    Ns0_QTY_3 QTY_3;
    Ns0_MOALoop2 MOALoop2?;
    Ns0_PRILoop1[] PRILoop1?;
    Ns0_RFFLoop5[] RFFLoop5?;
    Ns0_TAXLoop3 TAXLoop3?;
};

type Ns0_UNS record {
    string? UNS01;
};

type Ns0_C270 record {
    string? C27001;
    string? C27002;
};

type Ns0_CNT record {
    Ns0_C270 C270;
};
@xmldata:Namespace {prefix: "ns0", uri: "http://schemas.microsoft.com/BizTalk/EDI/EDIFACT/2006"}
type Ns0_C516_13 record {
    string? C51601;
    string? C51602;
};
@xmldata:Namespace {prefix: "ns0", uri: "http://schemas.microsoft.com/BizTalk/EDI/EDIFACT/2006"}
type Ns0_MOA_13 record {
    Ns0_C516_13 C516_13;
};
@xmldata:Namespace {prefix: "ns0", uri: "http://schemas.microsoft.com/BizTalk/EDI/EDIFACT/2006"}
type Ns0_MOALoop4 record {
    Ns0_MOA_13 MOA_13;
};

type Ns0_C241_5 record {
    string? C24101;
};

type Ns0_C243_5 record {
    string? C24304;
};

type Ns0_TAX_5 record {
    string? TAX01;
    Ns0_C241_5 C241_5;
    Ns0_C243_5 C243_5;
    string? TAX06;
};

type Ns0_C516_14 record {
    string? C51601;
    string? C51602;
};

type Ns0_MOA_14 record {
    Ns0_C516_14 C516_14;
};

type Ns0_TAXLoop5 record {
    Ns0_TAX_5 TAX_5;
    Ns0_MOA_14[] MOA_14;
};
@xmldata:Name {value: "EFACT_D01B_INVOIC"}
@xmldata:Namespace {prefix: "ns0", uri: "http://schemas.microsoft.com/BizTalk/EDI/EDIFACT/2006"}
type Ns0_EFACT_D01B_INVOIC record {
    UNH UNH;
    Ns0_BGM BGM;
    Ns0_DTM[] DTM?;
    Ns0_FTX[] FTX?;
    Ns0_RFFLoop1[] RFFLoop1?;
    Ns0_NADLoop1[] NADLoop1?;
    Ns0_CUXLoop1 CUXLoop1?;
    Ns0_PATLoop1 PATLoop1?;
    Ns0_LINLoop1[] LINLoop1?;
    Ns0_UNS UNS?;
    Ns0_CNT CNT?;
    Ns0_MOALoop4[] MOALoop4?;
    Ns0_TAXLoop5[] TAXLoop5?;
};

type TABNAM record {
    string? \#content;
};

type MANDT record {
    string? \#content;
};

type DOCNUM record {
    string? \#content;
};

type DOCREL record {
    string? \#content;
};

type STATUS record {
    string? \#content;
};

type DIRECT record {
    string? \#content;
};

type OUTMOD record {
    string? \#content;
};

type EXPRSS record {
};

type TEST record {
};

type IDOCTYP record {
    string? \#content;
};

type CIMTYP record {
};

type MESTYP record {
    string? \#content;
};

type MESCOD record {
};

type MESFCT record {
};

type STD record {
};

type STDVRS record {
};

type STDMES record {
};

type SNDPOR record {
    string? \#content?;
};

type SNDPRT record {
    string? \#content;
};

type SNDPFC record {
};

type SNDPRN record {
    string? \#content?;
};

type SNDSAD record {
};

type SNDLAD record {
};

type RCVPOR record {
    string? \#content?;
};

type RCVPRT record {
    string? \#content;
};

type RCVPFC record {
    string? \#content?;
};

type RCVPRN record {
    string? \#content;
};

type RCVSAD record {
};

type RCVLAD record {
};

type CREDAT record {
    string? \#content;
};

type CRETIM record {
    string? \#content;
};

type REFINT record {
};

type REFGRP record {
};

type REFMES record {
};

type ARCKEY record {
};

type SERIAL record {
    string? \#content;
};

type EDI_DC40 record {
    string? TABNAM?;
    string? MANDT?;
    string? DOCNUM;
    string? DOCREL;
    string? STATUS;
    string? DIRECT;
    string? OUTMOD;
    string? EXPRSS;
    string? TEST;
    string? IDOCTYP;
    string? CIMTYP;
    string? MESTYP;
    string? MESCOD;
    string? MESFCT;
    string? STD;
    string? STDVRS;
    string? STDMES;
    string? SNDPOR;
    string? SNDPRT;
    string? SNDPFC;
    string? SNDPRN;
    string? SNDSAD;
    string? SNDLAD;
    string? RCVPOR;
    string? RCVPRT;
    string? RCVPFC;
    string? RCVPRN;
    string? RCVSAD;
    string? RCVLAD;
    string? CREDAT;
    string? CRETIM;
    string? REFINT;
    string? REFGRP;
    string? REFMES;
    string? ARCKEY;
    string? SERIAL;
};

type ACTION record {
};

type KZABS record {
};

type ABLAD record {
};

type BSTZD record {
};

type VSART record {
};

type VSART_BEZ record {
};

type KZAZU record {
};

type AUTLF record {
};

type AUGRU record {
};

type AUGRU_BEZ record {
};

type ABRVW record {
};

type ABRVW_BEZ record {
};

type LIFSK record {
};

type LIFSK_BEZ record {
};

type EMPST record {
};

type ABTNR record {
};

type DELCO record {
};

type WKURS_M record {
};

type SEGMENTPAD record {
};

type E2EDK01005 record {
    string? DATAHEADERCOLUMN_SEGNAM?;
    string? DATAHEADERCOLUMN_MANDT?;
    string? DATAHEADERCOLUMN_DOCNUM?;
    string? DATAHEADERCOLUMN_SEGNUM?;
    string? DATAHEADERCOLUMN_PSGNUM?;
    string? DATAHEADERCOLUMN_HLEVEL?;
    string? ACTION;
    string? KZABS;
    string? CURCY?;
    string? HWAER?;
    string? WKURS?;
    string? ZTERM?;
    string? KUNDEUINR?;
    string? EIGENUINR?;
    string? BSART?;
    string? BELNR;
    string? NTGEW?;
    string? BRGEW?;
    string? GEWEI?;
    string? FKART_RL?;
    string? ABLAD?;
    string? BSTZD?;
    string? VSART?;
    string? VSART_BEZ?;
    string? RECIPNT_NO?;
    string? KZAZU?;
    string? AUTLF?;
    string? AUGRU?;
    string? AUGRU_BEZ?;
    string? ABRVW?;
    string? ABRVW_BEZ?;
    string? FKTYP?;
    string? LIFSK?;
    string? LIFSK_BEZ?;
    string? EMPST?;
    string? ABTNR?;
    string? DELCO?;
    string? WKURS_M?;
    string? SEGMENTPAD?;
};

type PARTN record {
};

type NAME2 record {
};

type NAME3 record {
};

type NAME4 record {
};

type STRS2 record {
};

type PFACH record {
};

type COUNC record {
};

type PSTL2 record {
};

type PERNR record {
};

type PARNR record {
};

type TELF1 record {
};

type TELF2 record {
};

type TELBX record {
};

type TELFX record {
};

type TELTX record {
};

type TELX1 record {
};

type ANRED record {
};

type ORT02 record {
};

type HAUSN record {
};

type STOCK record {
};

type REGIO record {
};

type PARGE record {
};

type ISOAL record {
};

type ISONU record {
};

type FCODE record {
};

type IHREZ record {
};

type ORGTX record {
};

type PAGRU record {
};

type KNREF record {
};

type PFORT record {
};

type SPRAS_ISO record {
};

type TITLE record {
};

type E2EDKA1003 record {
    string? DATAHEADERCOLUMN_SEGNAM;
    string? DATAHEADERCOLUMN_MANDT;
    string? DATAHEADERCOLUMN_DOCNUM;
    string? DATAHEADERCOLUMN_SEGNUM;
    string? DATAHEADERCOLUMN_PSGNUM;
    string? DATAHEADERCOLUMN_HLEVEL;
    string? PARVW;
    string? PARTN;
    string? LIFNR;
    string? NAME1;
    string? NAME2;
    string? NAME3;
    string? NAME4;
    string? STRAS;
    string? STRS2;
    string? PFACH;
    string? ORT01;
    string? COUNC;
    string? PSTLZ;
    string? PSTL2;
    string? LAND1;
    string? ABLAD;
    string? PERNR;
    string? PARNR;
    string? TELF1;
    string? TELF2;
    string? TELBX;
    string? TELFX;
    string? TELTX;
    string? TELX1;
    string? SPRAS;
    string? ANRED;
    string? ORT02;
    string? HAUSN;
    string? STOCK;
    string? REGIO;
    string? PARGE;
    string? ISOAL;
    string? ISONU;
    string? FCODE;
    string? IHREZ;
    string? BNAME;
    string? PAORG;
    string? ORGTX;
    string? PAGRU;
    string? KNREF;
    string? ILNNR;
    string? PFORT;
    string? SPRAS_ISO;
    string? TITLE;
    string? SEGMENTPAD;
};

type LIFNR record {
};

type SPRAS record {
};

type BNAME record {
};

type PAORG record {
};

type ILNNR record {
};

type POSNR record {
};

type UZEIT record {
};

type E2EDK02 record {
    string? DATAHEADERCOLUMN_SEGNAM;
    string? DATAHEADERCOLUMN_MANDT;
    string? DATAHEADERCOLUMN_DOCNUM;
    string? DATAHEADERCOLUMN_SEGNUM;
    string? DATAHEADERCOLUMN_PSGNUM;
    string? DATAHEADERCOLUMN_HLEVEL;
    string? QUALF;
    string? BELNR;
    string? POSNR;
    string? DATUM;
    string? UZEIT;
    string? SEGMENTPAD;
};

type DATUM record {
};

type E2EDK03 record {
    string? DATAHEADERCOLUMN_SEGNAM;
    string? DATAHEADERCOLUMN_MANDT;
    string? DATAHEADERCOLUMN_DOCNUM;
    string? DATAHEADERCOLUMN_SEGNUM;
    string? DATAHEADERCOLUMN_PSGNUM;
    string? DATAHEADERCOLUMN_HLEVEL;
    string? IDDAT;
    string? DATUM;
    string? UZEIT;
    string? SEGMENTPAD;
};

type TXJCD record {
};

type KTEXT record {
};

type E2EDK04001 record {
    string? DATAHEADERCOLUMN_SEGNAM;
    string? DATAHEADERCOLUMN_MANDT;
    string? DATAHEADERCOLUMN_DOCNUM;
    string? DATAHEADERCOLUMN_SEGNUM;
    string? DATAHEADERCOLUMN_PSGNUM;
    string? DATAHEADERCOLUMN_HLEVEL;
    string? MWSKZ;
    string? MSATZ;
    string? MWSBT;
    string? TXJCD;
    string? KTEXT;
    string? SEGMENTPAD;
};

type E2EDK17 record {
    string? DATAHEADERCOLUMN_SEGNAM;
    string? DATAHEADERCOLUMN_MANDT;
    string? DATAHEADERCOLUMN_DOCNUM;
    string? DATAHEADERCOLUMN_SEGNUM;
    string? DATAHEADERCOLUMN_PSGNUM;
    string? DATAHEADERCOLUMN_HLEVEL;
    string? QUALF;
    string? LKOND;
    string? LKTEXT;
    string? SEGMENTPAD;
};

type E2EDK18 record {
    string? DATAHEADERCOLUMN_SEGNAM?;
    string? DATAHEADERCOLUMN_MANDT?;
    string? DATAHEADERCOLUMN_DOCNUM?;
    string? DATAHEADERCOLUMN_SEGNUM?;
    string? DATAHEADERCOLUMN_PSGNUM?;
    string? DATAHEADERCOLUMN_HLEVEL?;
    string? QUALF;
    string? TAGE?;
    string? PRZNT?;
    string? ZTERM_TXT?;
    string? SEGMENTPAD?;
};

type TAGE record {
};

type PRZNT record {
};

type BIBAN record {
};

type E2EDK28001 record {
    string? DATAHEADERCOLUMN_SEGNAM;
    string? DATAHEADERCOLUMN_MANDT;
    string? DATAHEADERCOLUMN_DOCNUM;
    string? DATAHEADERCOLUMN_SEGNUM;
    string? DATAHEADERCOLUMN_PSGNUM;
    string? DATAHEADERCOLUMN_HLEVEL;
    string? BCOUN;
    string? BRNUM;
    string? BNAME;
    string? BALOC;
    string? ACNUM;
    string? ACNAM;
    string? BIBAN;
    string? SEGMENTPAD;
};

type E2EDK14 record {
    string? DATAHEADERCOLUMN_SEGNAM;
    string? DATAHEADERCOLUMN_MANDT;
    string? DATAHEADERCOLUMN_DOCNUM;
    string? DATAHEADERCOLUMN_SEGNUM;
    string? DATAHEADERCOLUMN_PSGNUM;
    string? DATAHEADERCOLUMN_HLEVEL;
    string? QUALF;
    string? ORGID;
    string? SEGMENTPAD;
};

type PSTYP record {
};

type BMNG2 record {
};

type PMENE record {
};

type ABFTZ record {
};

type VPREI record {
};

type PEINH record {
};

type NETWR record {
};

type ANETW record {
};

type SKFBP record {
};

type EINKZ record {
};

type CURCY record {
};

type PREIS record {
};

type MATKL record {
};

type UEPOS record {
};

type GRKOR record {
};

type EVERS record {
};

type BPUMN record {
};

type BPUMZ record {
};

type ABGRU record {
};

type ABGRT record {
};

type ANTLF record {
};

type FIXMG record {
};

type LPRIO record {
};

type LPRIO_BEZ record {
};

type ROUTE record {
};

type ROUTE_BEZ record {
};

type LGORT record {
};

type VSTEL record {
};

type MATNR record {
};

type VALTG record {
};

type HIPOS record {
};

type HIEVW record {
};

type POSGUID record {
};

type MATNR_EXTERNAL record {
};

type MATNR_VERSION record {
};

type MATNR_GUID record {
};

type IUID_RELEVANT record {
};

type E2EDP01008 record {
    string? DATAHEADERCOLUMN_SEGNAM?;
    string? DATAHEADERCOLUMN_MANDT?;
    string? DATAHEADERCOLUMN_DOCNUM?;
    string? DATAHEADERCOLUMN_SEGNUM?;
    string? DATAHEADERCOLUMN_PSGNUM?;
    string? DATAHEADERCOLUMN_HLEVEL?;
    string? POSEX;
    string? ACTION?;
    string? PSTYP?;
    string? KZABS;
    string? MENGE;
    string? MENEE;
    string? BMNG2;
    string? PMENE;
    string? ABFTZ;
    string? VPREI;
    string? PEINH;
    string? NETWR;
    string? ANETW;
    string? SKFBP;
    string? NTGEW;
    string? GEWEI;
    string? EINKZ;
    string? CURCY;
    string? PREIS;
    string? MATKL;
    string? UEPOS;
    string? GRKOR;
    string? EVERS;
    string? BPUMN;
    string? BPUMZ;
    string? ABGRU;
    string? ABGRT;
    string? ANTLF;
    string? FIXMG;
    string? KZAZU;
    string? BRGEW;
    string? PSTYV;
    string? EMPST;
    string? ABTNR;
    string? ABRVW;
    string? WERKS;
    string? LPRIO;
    string? LPRIO_BEZ;
    string? ROUTE;
    string? ROUTE_BEZ;
    string? LGORT;
    string? VSTEL;
    string? DELCO;
    string? MATNR;
    string? VALTG;
    string? HIPOS;
    string? HIEVW;
    string? POSGUID;
    string? MATNR_EXTERNAL;
    string? MATNR_VERSION;
    string? MATNR_GUID;
    string? IUID_RELEVANT;
    string? SEGMENTPAD;
};

type E2EDP02001 record {
    string? DATAHEADERCOLUMN_SEGNAM;
    string? DATAHEADERCOLUMN_MANDT;
    string? DATAHEADERCOLUMN_DOCNUM;
    string? DATAHEADERCOLUMN_SEGNUM;
    string? DATAHEADERCOLUMN_PSGNUM;
    string? DATAHEADERCOLUMN_HLEVEL;
    string? QUALF;
    string? BELNR;
    string? ZEILE;
    string? DATUM;
    string? UZEIT;
    string? BSARK;
    string? IHREZ;
    string? SEGMENTPAD;
};

type BSARK record {
};

type E2EDP03 record {
    string? DATAHEADERCOLUMN_SEGNAM;
    string? DATAHEADERCOLUMN_MANDT;
    string? DATAHEADERCOLUMN_DOCNUM;
    string? DATAHEADERCOLUMN_SEGNUM;
    string? DATAHEADERCOLUMN_PSGNUM;
    string? DATAHEADERCOLUMN_HLEVEL;
    string? IDDAT;
    string? DATUM;
    string? UZEIT;
    string? SEGMENTPAD;
};

type MFRPN record {
};

type MFRNR record {
};

type IDTNR_EXTERNAL record {
};

type IDTNR_VERSION record {
};

type IDTNR_GUID record {
};

type E2EDP19002 record {
    string? DATAHEADERCOLUMN_SEGNAM;
    string? DATAHEADERCOLUMN_MANDT;
    string? DATAHEADERCOLUMN_DOCNUM;
    string? DATAHEADERCOLUMN_SEGNUM;
    string? DATAHEADERCOLUMN_PSGNUM;
    string? DATAHEADERCOLUMN_HLEVEL;
    string? QUALF;
    string? IDTNR;
    string? KTEXT;
    string? MFRPN;
    string? MFRNR;
    string? IDTNR_EXTERNAL;
    string? IDTNR_VERSION;
    string? IDTNR_GUID;
    string? SEGMENTPAD;
};

type E2EDP26 record {
    string? DATAHEADERCOLUMN_SEGNAM;
    string? DATAHEADERCOLUMN_MANDT;
    string? DATAHEADERCOLUMN_DOCNUM;
    string? DATAHEADERCOLUMN_SEGNUM;
    string? DATAHEADERCOLUMN_PSGNUM;
    string? DATAHEADERCOLUMN_HLEVEL;
    string? QUALF;
    string? BETRG;
    string? SEGMENTPAD;
};

type KPERC record {
};

type KOBTR record {
};

type MENGE record {
};

type MSATZ record {
};

type CURTP record {
};

type E2EDP05002 record {
    string? DATAHEADERCOLUMN_SEGNAM;
    string? DATAHEADERCOLUMN_MANDT;
    string? DATAHEADERCOLUMN_DOCNUM;
    string? DATAHEADERCOLUMN_SEGNUM;
    string? DATAHEADERCOLUMN_PSGNUM;
    string? DATAHEADERCOLUMN_HLEVEL;
    string? ALCKZ;
    string? KSCHL;
    string? KOTXT;
    string? BETRG;
    string? KPERC;
    string? KRATE;
    string? UPRBS;
    string? MEAUN;
    string? KOBTR;
    string? MENGE;
    string? PREIS;
    string? MWSKZ;
    string? MSATZ;
    string? KOEIN;
    string? CURTP;
    string? KOBAS;
    string? SEGMENTPAD;
};

type E2EDP04001 record {
    string? DATAHEADERCOLUMN_SEGNAM;
    string? DATAHEADERCOLUMN_MANDT;
    string? DATAHEADERCOLUMN_DOCNUM;
    string? DATAHEADERCOLUMN_SEGNUM;
    string? DATAHEADERCOLUMN_PSGNUM;
    string? DATAHEADERCOLUMN_HLEVEL;
    string? MWSKZ;
    string? MSATZ;
    string? MWSBT;
    string? TXJCD;
    string? KTEXT;
    string? SEGMENTPAD;
};

type E2EDP01008GRP record {
    E2EDP01008 E2EDP01008;
    E2EDP02001[] E2EDP02001 = [];
    E2EDP03[] E2EDP03 = [];
    E2EDP19002[] E2EDP19002 = [];
    E2EDP26[] E2EDP26 = [];
    E2EDP05002 E2EDP05002?;
    E2EDP04001 E2EDP04001?;
};

type SUNIT record {
};

type WAERQ record {
};
@xmldata:Namespace {uri: INVOIC_NS}
type E2EDS01 record {
    string? DATAHEADERCOLUMN_SEGNAM;
    string? DATAHEADERCOLUMN_MANDT;
    string? DATAHEADERCOLUMN_DOCNUM;
    string? DATAHEADERCOLUMN_SEGNUM;
    string? DATAHEADERCOLUMN_PSGNUM;
    string? DATAHEADERCOLUMN_HLEVEL;
    string? SUMID;
    string? SUMME;
    string? SUNIT;
    string? WAERQ;
    string? SEGMENTPAD;
};

type IdocData record {
    EDI_DC40 EDI_DC40;
    E2EDK01005 E2EDK01005;
    E2EDKA1003[] E2EDKA1003 = [];
    E2EDK02[] E2EDK02 = [];
    E2EDK03[] E2EDK03 = [];
    E2EDK04001 E2EDK04001?;
    E2EDK17[] E2EDK17 = [];
    E2EDK18[] E2EDK18 = [];
    E2EDK28001[] E2EDK28001 = [];
    E2EDK14[] E2EDK14 = [];
    E2EDP01008GRP[] E2EDP01008GRP = [];
    E2EDS01[] E2EDS01 = [];
};

