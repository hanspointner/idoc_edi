import ballerina/data.xmldata;
import ballerina/http;
import ballerina/log;

listener http:Listener httpDefaultListener = http:getDefaultListener();

service /idoc2edi on httpDefaultListener {
    resource function post invoic(@http:Payload xml idocPayload) returns xml|string|http:Ok|http:BadRequest {
        do {

            Receive|error parsedInput = xmldata:parseAsType(idocPayload);
            if parsedInput is error {
                string parseErrorMessage = formatParseError(parsedInput);
                                log:printError(parseErrorMessage, parsedInput);
                log:printError(parsedInput.detail().toString());
                return parseErrorMessage;
            }
            Ns0_EFACT_D01B_INVOIC ns0EfactD01bInvoic = transform_invoice(parsedInput);
            xml responsePayload = check xmldata:toXml(ns0EfactD01bInvoic);
            return responsePayload;
            

        } on fail error err {
            log:printError("Fehler bei der Verarbeitung der Anfrage", err);
            return "Fehler bei der Verarbeitung der Anfrage";
        }
    }

    resource function get status() returns json {
        return {
            'service: "idoc2edi",
            endpoint: "/idoc2edi/invoic",
            method: "POST",
            consumes: "application/xml",
            produces: "application/xml"
        };
    }
}

function formatErrorWithCause(error err) returns string {
    error? cause = err.cause();
    if cause is error {
        return string `${err.message()} | Ursache: ${cause.toString()}`;
    }
    return err.toString();
}

function buildErrorMap(error err) returns map<anydata> {
    map<anydata> errorMap = {
        message: err.message(),
        details: err.detail().toString(),
        printable: err.toString()
    };

    error? cause = err.cause();
    if cause is error {
        errorMap["cause"] = buildErrorMap(cause);
    }

    return errorMap;
}

function formatParseError(error err) returns string {
    string? affectedField = findAffectedField(err);
    if affectedField is string {
        return string `Fehler beim Parsen der XML-Nutzlast (Feld: ${affectedField}): ${err.message()}`;
    }
    return string `Fehler beim Parsen der XML-Nutzlast: ${err.detail().toString()} | ${err.message()}`;
}

function findAffectedField(error err) returns string? {
    string[] candidateKeys = ["field", "fieldName", "fieldPath", "path", "xmlPath", "recordField", "element"];
    var details = err.detail();

    foreach string key in candidateKeys {
        if details.hasKey(key) {
            var detailValue = details[key];
            if detailValue is string && detailValue.length() > 0 {
                return detailValue;
            }
        }
    }

    if details.hasKey("message") {
        var messageDetail = details["message"];
        if messageDetail is string && messageDetail.length() > 0 {
            return messageDetail;
        }
    }

    error? cause = err.cause();
    if cause is error {
        return findAffectedField(cause);
    }

    return;
}

