#[
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
   
]#
# Generated Code Do Not Modify
# package org.allbinary.globals

{.warning[UnusedImport]: off.}
import allbinary_java

type
    GLOBALS2* = ref object of JObject

proc newGLOBALS2*(): GLOBALS2

var GLOBALS2_GETCURRENTLOCATIONValue: string
var GLOBALS2_GETCURRENTLOCATIONSet = false
proc GETCURRENTLOCATION*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_GETCURRENTLOCATIONSet:
        GLOBALS2_GETCURRENTLOCATIONSet = true
        GLOBALS2_GETCURRENTLOCATIONValue = "Get Current Location"
    GLOBALS2_GETCURRENTLOCATIONValue

var GLOBALS2_GETCURRENTHOMELOCATIONValue: string
var GLOBALS2_GETCURRENTHOMELOCATIONSet = false
proc GETCURRENTHOMELOCATION*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_GETCURRENTHOMELOCATIONSet:
        GLOBALS2_GETCURRENTHOMELOCATIONSet = true
        GLOBALS2_GETCURRENTHOMELOCATIONValue = "Get Current Home Location"
    GLOBALS2_GETCURRENTHOMELOCATIONValue

var GLOBALS2_GENERATEALLSTORESValue: string
var GLOBALS2_GENERATEALLSTORESSet = false
proc GENERATEALLSTORES*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_GENERATEALLSTORESSet:
        GLOBALS2_GENERATEALLSTORESSet = true
        GLOBALS2_GENERATEALLSTORESValue = "Generate All Stores"
    GLOBALS2_GENERATEALLSTORESValue

var GLOBALS2_LICENSEAGREEMENTValue: string
var GLOBALS2_LICENSEAGREEMENTSet = false
proc LICENSEAGREEMENT*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_LICENSEAGREEMENTSet:
        GLOBALS2_LICENSEAGREEMENTSet = true
        GLOBALS2_LICENSEAGREEMENTValue = "License Agreement"
    GLOBALS2_LICENSEAGREEMENTValue

var GLOBALS2_CREATEDATABASESValue: string
var GLOBALS2_CREATEDATABASESSet = false
proc CREATEDATABASES*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_CREATEDATABASESSet:
        GLOBALS2_CREATEDATABASESSet = true
        GLOBALS2_CREATEDATABASESValue = "Create Databases"
    GLOBALS2_CREATEDATABASESValue

var GLOBALS2_VIEWNAMEValue: string
var GLOBALS2_VIEWNAMESet = false
proc VIEWNAME*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_VIEWNAMESet:
        GLOBALS2_VIEWNAMESet = true
        GLOBALS2_VIEWNAMEValue = "VIEW_NAME"
    GLOBALS2_VIEWNAMEValue

var GLOBALS2_SETSHIPPINGTYPEValue: string
var GLOBALS2_SETSHIPPINGTYPESet = false
proc SETSHIPPINGTYPE*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_SETSHIPPINGTYPESet:
        GLOBALS2_SETSHIPPINGTYPESet = true
        GLOBALS2_SETSHIPPINGTYPEValue = "Set Shipping Type"
    GLOBALS2_SETSHIPPINGTYPEValue

var GLOBALS2_VIEWSUMMARYValue: string
var GLOBALS2_VIEWSUMMARYSet = false
proc VIEWSUMMARY*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_VIEWSUMMARYSet:
        GLOBALS2_VIEWSUMMARYSet = true
        GLOBALS2_VIEWSUMMARYValue = "View Summary"
    GLOBALS2_VIEWSUMMARYValue

var GLOBALS2_SETValue: string
var GLOBALS2_SETSet = false
proc SET*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_SETSet:
        GLOBALS2_SETSet = true
        GLOBALS2_SETValue = "Set"
    GLOBALS2_SETValue

var GLOBALS2_SELECTValue: string
var GLOBALS2_SELECTSet = false
proc SELECT*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_SELECTSet:
        GLOBALS2_SELECTSet = true
        GLOBALS2_SELECTValue = "Select"
    GLOBALS2_SELECTValue

var GLOBALS2_SELECTNEWValue: string
var GLOBALS2_SELECTNEWSet = false
proc SELECTNEW*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_SELECTNEWSet:
        GLOBALS2_SELECTNEWSet = true
        GLOBALS2_SELECTNEWValue = "Select New"
    GLOBALS2_SELECTNEWValue

var GLOBALS2_SELECTEXISTINGValue: string
var GLOBALS2_SELECTEXISTINGSet = false
proc SELECTEXISTING*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_SELECTEXISTINGSet:
        GLOBALS2_SELECTEXISTINGSet = true
        GLOBALS2_SELECTEXISTINGValue = "Select Existing"
    GLOBALS2_SELECTEXISTINGValue

var GLOBALS2_PROCESSValue: string
var GLOBALS2_PROCESSSet = false
proc PROCESS*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_PROCESSSet:
        GLOBALS2_PROCESSSet = true
        GLOBALS2_PROCESSValue = "Process"
    GLOBALS2_PROCESSValue

var GLOBALS2_LOGINSUCCESSValue: string
var GLOBALS2_LOGINSUCCESSSet = false
proc LOGINSUCCESS*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_LOGINSUCCESSSet:
        GLOBALS2_LOGINSUCCESSSet = true
        GLOBALS2_LOGINSUCCESSValue = "Login Successful"
    GLOBALS2_LOGINSUCCESSValue

var GLOBALS2_LOGINFAILEDValue: string
var GLOBALS2_LOGINFAILEDSet = false
proc LOGINFAILED*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_LOGINFAILEDSet:
        GLOBALS2_LOGINFAILEDSet = true
        GLOBALS2_LOGINFAILEDValue = "Login Failed"
    GLOBALS2_LOGINFAILEDValue

var GLOBALS2_NONEValue: string
var GLOBALS2_NONESet = false
proc NONE*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_NONESet:
        GLOBALS2_NONESet = true
        GLOBALS2_NONEValue = "None"
    GLOBALS2_NONEValue

var GLOBALS2_TOPValue: string
var GLOBALS2_TOPSet = false
proc TOP*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_TOPSet:
        GLOBALS2_TOPSet = true
        GLOBALS2_TOPValue = "Top"
    GLOBALS2_TOPValue

var GLOBALS2_LEFTValue: string
var GLOBALS2_LEFTSet = false
proc LEFT*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_LEFTSet:
        GLOBALS2_LEFTSet = true
        GLOBALS2_LEFTValue = "Left"
    GLOBALS2_LEFTValue

var GLOBALS2_RIGHTValue: string
var GLOBALS2_RIGHTSet = false
proc RIGHT*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_RIGHTSet:
        GLOBALS2_RIGHTSet = true
        GLOBALS2_RIGHTValue = "Right"
    GLOBALS2_RIGHTValue

var GLOBALS2_BACKValue: string
var GLOBALS2_BACKSet = false
proc BACK*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_BACKSet:
        GLOBALS2_BACKSet = true
        GLOBALS2_BACKValue = "Back"
    GLOBALS2_BACKValue

var GLOBALS2_BOTTOMValue: string
var GLOBALS2_BOTTOMSet = false
proc BOTTOM*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_BOTTOMSet:
        GLOBALS2_BOTTOMSet = true
        GLOBALS2_BOTTOMValue = "Bottom"
    GLOBALS2_BOTTOMValue

var GLOBALS2_FRONTValue: string
var GLOBALS2_FRONTSet = false
proc FRONT*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_FRONTSet:
        GLOBALS2_FRONTSet = true
        GLOBALS2_FRONTValue = "Front"
    GLOBALS2_FRONTValue

var GLOBALS2_AUTHORIZEValue: string
var GLOBALS2_AUTHORIZESet = false
proc AUTHORIZE*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_AUTHORIZESet:
        GLOBALS2_AUTHORIZESet = true
        GLOBALS2_AUTHORIZEValue = "Authorize"
    GLOBALS2_AUTHORIZEValue

var GLOBALS2_AUTHORIZEANDEVALBODYValue: string
var GLOBALS2_AUTHORIZEANDEVALBODYSet = false
proc AUTHORIZEANDEVALBODY*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_AUTHORIZEANDEVALBODYSet:
        GLOBALS2_AUTHORIZEANDEVALBODYSet = true
        GLOBALS2_AUTHORIZEANDEVALBODYValue = "Authorize AND EVAL BODY"
    GLOBALS2_AUTHORIZEANDEVALBODYValue

var GLOBALS2_AUTHORIZEANDEVALBODYONERRORValue: string
var GLOBALS2_AUTHORIZEANDEVALBODYONERRORSet = false
proc AUTHORIZEANDEVALBODYONERROR*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_AUTHORIZEANDEVALBODYONERRORSet:
        GLOBALS2_AUTHORIZEANDEVALBODYONERRORSet = true
        GLOBALS2_AUTHORIZEANDEVALBODYONERRORValue = "Authorize AND EVAL BODY On Error"
    GLOBALS2_AUTHORIZEANDEVALBODYONERRORValue

var GLOBALS2_AUTHORIZEORDEREVALBODYONERRORValue: string
var GLOBALS2_AUTHORIZEORDEREVALBODYONERRORSet = false
proc AUTHORIZEORDEREVALBODYONERROR*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_AUTHORIZEORDEREVALBODYONERRORSet:
        GLOBALS2_AUTHORIZEORDEREVALBODYONERRORSet = true
        GLOBALS2_AUTHORIZEORDEREVALBODYONERRORValue = "Authorize Order Eval On Error"
    GLOBALS2_AUTHORIZEORDEREVALBODYONERRORValue

var GLOBALS2_AUTHORIZEFORMEVALBODYONERRORValue: string
var GLOBALS2_AUTHORIZEFORMEVALBODYONERRORSet = false
proc AUTHORIZEFORMEVALBODYONERROR*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_AUTHORIZEFORMEVALBODYONERRORSet:
        GLOBALS2_AUTHORIZEFORMEVALBODYONERRORSet = true
        GLOBALS2_AUTHORIZEFORMEVALBODYONERRORValue = "Authorize Form Eval On Error"
    GLOBALS2_AUTHORIZEFORMEVALBODYONERRORValue

var GLOBALS2_AUTHORIZEORDERANDSKIPBODYValue: string
var GLOBALS2_AUTHORIZEORDERANDSKIPBODYSet = false
proc AUTHORIZEORDERANDSKIPBODY*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_AUTHORIZEORDERANDSKIPBODYSet:
        GLOBALS2_AUTHORIZEORDERANDSKIPBODYSet = true
        GLOBALS2_AUTHORIZEORDERANDSKIPBODYValue = "Authorize Order Skip"
    GLOBALS2_AUTHORIZEORDERANDSKIPBODYValue

var GLOBALS2_AUTHORIZEORDERANDEVALBODYValue: string
var GLOBALS2_AUTHORIZEORDERANDEVALBODYSet = false
proc AUTHORIZEORDERANDEVALBODY*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_AUTHORIZEORDERANDEVALBODYSet:
        GLOBALS2_AUTHORIZEORDERANDEVALBODYSet = true
        GLOBALS2_AUTHORIZEORDERANDEVALBODYValue = "Authorize Order Eval"
    GLOBALS2_AUTHORIZEORDERANDEVALBODYValue

var GLOBALS2_EDITPRICINGValue: string
var GLOBALS2_EDITPRICINGSet = false
proc EDITPRICING*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_EDITPRICINGSet:
        GLOBALS2_EDITPRICINGSet = true
        GLOBALS2_EDITPRICINGValue = "Edit Pricing"
    GLOBALS2_EDITPRICINGValue

var GLOBALS2_UPDATEPRICINGValue: string
var GLOBALS2_UPDATEPRICINGSet = false
proc UPDATEPRICING*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_UPDATEPRICINGSet:
        GLOBALS2_UPDATEPRICINGSet = true
        GLOBALS2_UPDATEPRICINGValue = "Update Pricing"
    GLOBALS2_UPDATEPRICINGValue

var GLOBALS2_SETPAYMENTMETHODValue: string
var GLOBALS2_SETPAYMENTMETHODSet = false
proc SETPAYMENTMETHOD*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_SETPAYMENTMETHODSet:
        GLOBALS2_SETPAYMENTMETHODSet = true
        GLOBALS2_SETPAYMENTMETHODValue = "Set Payment Method"
    GLOBALS2_SETPAYMENTMETHODValue

var GLOBALS2_BACKUPValue: string
var GLOBALS2_BACKUPSet = false
proc BACKUP*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_BACKUPSet:
        GLOBALS2_BACKUPSet = true
        GLOBALS2_BACKUPValue = "Backup"
    GLOBALS2_BACKUPValue

var GLOBALS2_RESTOREValue: string
var GLOBALS2_RESTORESet = false
proc RESTORE*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_RESTORESet:
        GLOBALS2_RESTORESet = true
        GLOBALS2_RESTOREValue = "Restore"
    GLOBALS2_RESTOREValue

var GLOBALS2_SUMMARYValue: string
var GLOBALS2_SUMMARYSet = false
proc SUMMARY*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_SUMMARYSet:
        GLOBALS2_SUMMARYSet = true
        GLOBALS2_SUMMARYValue = "Summary"
    GLOBALS2_SUMMARYValue

var GLOBALS2_DESCRIPTIONValue: string
var GLOBALS2_DESCRIPTIONSet = false
proc DESCRIPTION*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_DESCRIPTIONSet:
        GLOBALS2_DESCRIPTIONSet = true
        GLOBALS2_DESCRIPTIONValue = "Description"
    GLOBALS2_DESCRIPTIONValue

var GLOBALS2_IMGValue: string
var GLOBALS2_IMGSet = false
proc IMG*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_IMGSet:
        GLOBALS2_IMGSet = true
        GLOBALS2_IMGValue = "img"
    GLOBALS2_IMGValue

var GLOBALS2_HREFValue: string
var GLOBALS2_HREFSet = false
proc HREF*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_HREFSet:
        GLOBALS2_HREFSet = true
        GLOBALS2_HREFValue = "href"
    GLOBALS2_HREFValue

var GLOBALS2_KEYWORDValue: string
var GLOBALS2_KEYWORDSet = false
proc KEYWORD*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_KEYWORDSet:
        GLOBALS2_KEYWORDSet = true
        GLOBALS2_KEYWORDValue = "keyword"
    GLOBALS2_KEYWORDValue

var GLOBALS2_TYPEValue: string
var GLOBALS2_TYPESet = false
proc TYPE*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_TYPESet:
        GLOBALS2_TYPESet = true
        GLOBALS2_TYPEValue = "TYPE"
    GLOBALS2_TYPEValue

var GLOBALS2_DATAValue: string
var GLOBALS2_DATASet = false
proc DATA*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_DATASet:
        GLOBALS2_DATASet = true
        GLOBALS2_DATAValue = "DATA"
    GLOBALS2_DATAValue

var GLOBALS2_NUMValue: string
var GLOBALS2_NUMSet = false
proc NUM*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_NUMSet:
        GLOBALS2_NUMSet = true
        GLOBALS2_NUMValue = "NUM"
    GLOBALS2_NUMValue

var GLOBALS2_PRICEValue: string
var GLOBALS2_PRICESet = false
proc PRICE*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_PRICESet:
        GLOBALS2_PRICESet = true
        GLOBALS2_PRICEValue = "PRICE"
    GLOBALS2_PRICEValue

var GLOBALS2_REGISTERValue: string
var GLOBALS2_REGISTERSet = false
proc REGISTER*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_REGISTERSet:
        GLOBALS2_REGISTERSet = true
        GLOBALS2_REGISTERValue = "Register"
    GLOBALS2_REGISTERValue

var GLOBALS2_CHECKOUTValue: string
var GLOBALS2_CHECKOUTSet = false
proc CHECKOUT*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_CHECKOUTSet:
        GLOBALS2_CHECKOUTSet = true
        GLOBALS2_CHECKOUTValue = "Checkout"
    GLOBALS2_CHECKOUTValue

var GLOBALS2_ADMINCOMMANDValue: string
var GLOBALS2_ADMINCOMMANDSet = false
proc ADMINCOMMAND*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_ADMINCOMMANDSet:
        GLOBALS2_ADMINCOMMANDSet = true
        GLOBALS2_ADMINCOMMANDValue = "AdminCommand"
    GLOBALS2_ADMINCOMMANDValue

var GLOBALS2_PROCESSBODYIFNOTAUTHENTICATEDValue: string
var GLOBALS2_PROCESSBODYIFNOTAUTHENTICATEDSet = false
proc PROCESSBODYIFNOTAUTHENTICATED*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_PROCESSBODYIFNOTAUTHENTICATEDSet:
        GLOBALS2_PROCESSBODYIFNOTAUTHENTICATEDSet = true
        GLOBALS2_PROCESSBODYIFNOTAUTHENTICATEDValue = "Not Authenticated"
    GLOBALS2_PROCESSBODYIFNOTAUTHENTICATEDValue

var GLOBALS2_PROCESSBODYIFAUTHENTICATEDValue: string
var GLOBALS2_PROCESSBODYIFAUTHENTICATEDSet = false
proc PROCESSBODYIFAUTHENTICATED*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_PROCESSBODYIFAUTHENTICATEDSet:
        GLOBALS2_PROCESSBODYIFAUTHENTICATEDSet = true
        GLOBALS2_PROCESSBODYIFAUTHENTICATEDValue = "Authenticated"
    GLOBALS2_PROCESSBODYIFAUTHENTICATEDValue

var GLOBALS2_PROCESSTRANSACTIONValue: string
var GLOBALS2_PROCESSTRANSACTIONSet = false
proc PROCESSTRANSACTION*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_PROCESSTRANSACTIONSet:
        GLOBALS2_PROCESSTRANSACTIONSet = true
        GLOBALS2_PROCESSTRANSACTIONValue = "Process Transaction"
    GLOBALS2_PROCESSTRANSACTIONValue

var GLOBALS2_NEWPASSWORDValue: string
var GLOBALS2_NEWPASSWORDSet = false
proc NEWPASSWORD*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_NEWPASSWORDSet:
        GLOBALS2_NEWPASSWORDSet = true
        GLOBALS2_NEWPASSWORDValue = "New Password"
    GLOBALS2_NEWPASSWORDValue

var GLOBALS2_CHANGEPASSWORDValue: string
var GLOBALS2_CHANGEPASSWORDSet = false
proc CHANGEPASSWORD*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_CHANGEPASSWORDSet:
        GLOBALS2_CHANGEPASSWORDSet = true
        GLOBALS2_CHANGEPASSWORDValue = "Change Password"
    GLOBALS2_CHANGEPASSWORDValue

var GLOBALS2_JDBCDRIVERValue: string
var GLOBALS2_JDBCDRIVERSet = false
proc JDBCDRIVER*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_JDBCDRIVERSet:
        GLOBALS2_JDBCDRIVERSet = true
        GLOBALS2_JDBCDRIVERValue = "Jdbc Driver"
    GLOBALS2_JDBCDRIVERValue

var GLOBALS2_WEBAPPPATHValue: string
var GLOBALS2_WEBAPPPATHSet = false
proc WEBAPPPATH*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_WEBAPPPATHSet:
        GLOBALS2_WEBAPPPATHSet = true
        GLOBALS2_WEBAPPPATHValue = "Webapp Path"
    GLOBALS2_WEBAPPPATHValue

var GLOBALS2_AMOUNTVALUEValue: string
var GLOBALS2_AMOUNTVALUESet = false
proc AMOUNTVALUE*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_AMOUNTVALUESet:
        GLOBALS2_AMOUNTVALUESet = true
        GLOBALS2_AMOUNTVALUEValue = "Amount Value"
    GLOBALS2_AMOUNTVALUEValue

var GLOBALS2_GETORDERIDFROMSESSIONValue: string
var GLOBALS2_GETORDERIDFROMSESSIONSet = false
proc GETORDERIDFROMSESSION*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_GETORDERIDFROMSESSIONSet:
        GLOBALS2_GETORDERIDFROMSESSIONSet = true
        GLOBALS2_GETORDERIDFROMSESSIONValue = "Get Order Id From Session"
    GLOBALS2_GETORDERIDFROMSESSIONValue

var GLOBALS2_SETUPPAYMENTMETHODSValue: string
var GLOBALS2_SETUPPAYMENTMETHODSSet = false
proc SETUPPAYMENTMETHODS*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_SETUPPAYMENTMETHODSSet:
        GLOBALS2_SETUPPAYMENTMETHODSSet = true
        GLOBALS2_SETUPPAYMENTMETHODSValue = "Setup Payment Methods"
    GLOBALS2_SETUPPAYMENTMETHODSValue

var GLOBALS2_CANCELSTOREFRONTValue: string
var GLOBALS2_CANCELSTOREFRONTSet = false
proc CANCELSTOREFRONT*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_CANCELSTOREFRONTSet:
        GLOBALS2_CANCELSTOREFRONTSet = true
        GLOBALS2_CANCELSTOREFRONTValue = "Cancel Store Front"
    GLOBALS2_CANCELSTOREFRONTValue

var GLOBALS2_ADJUSTValue: string
var GLOBALS2_ADJUSTSet = false
proc ADJUST*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_ADJUSTSet:
        GLOBALS2_ADJUSTSet = true
        GLOBALS2_ADJUSTValue = "Adjust"
    GLOBALS2_ADJUSTValue

var GLOBALS2_ISASUBSETValue: string
var GLOBALS2_ISASUBSETSet = false
proc ISASUBSET*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_ISASUBSETSet:
        GLOBALS2_ISASUBSETSet = true
        GLOBALS2_ISASUBSETValue = "Is a Subset"
    GLOBALS2_ISASUBSETValue

var GLOBALS2_NOTASUBSETValue: string
var GLOBALS2_NOTASUBSETSet = false
proc NOTASUBSET*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_NOTASUBSETSet:
        GLOBALS2_NOTASUBSETSet = true
        GLOBALS2_NOTASUBSETValue = "Not a Subset"
    GLOBALS2_NOTASUBSETValue

var GLOBALS2_GENERATEValue: string
var GLOBALS2_GENERATESet = false
proc GENERATE*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_GENERATESet:
        GLOBALS2_GENERATESet = true
        GLOBALS2_GENERATEValue = "Generate"
    GLOBALS2_GENERATEValue

var GLOBALS2_VIEWValue: string
var GLOBALS2_VIEWSet = false
proc VIEW*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_VIEWSet:
        GLOBALS2_VIEWSet = true
        GLOBALS2_VIEWValue = "View"
    GLOBALS2_VIEWValue

var GLOBALS2_EDITValue: string
var GLOBALS2_EDITSet = false
proc EDIT*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_EDITSet:
        GLOBALS2_EDITSet = true
        GLOBALS2_EDITValue = "Edit"
    GLOBALS2_EDITValue

var GLOBALS2_NEWValue: string
var GLOBALS2_NEWSet = false
proc NEW*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_NEWSet:
        GLOBALS2_NEWSet = true
        GLOBALS2_NEWValue = "New"
    GLOBALS2_NEWValue

var GLOBALS2_SEARCHValue: string
var GLOBALS2_SEARCHSet = false
proc SEARCH*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_SEARCHSet:
        GLOBALS2_SEARCHSet = true
        GLOBALS2_SEARCHValue = "Search"
    GLOBALS2_SEARCHValue



proc initGLOBALS2*(this: GLOBALS2) =
    discard

proc newGLOBALS2*(): GLOBALS2 =
    result = GLOBALS2()
    initGLOBALS2(result)

