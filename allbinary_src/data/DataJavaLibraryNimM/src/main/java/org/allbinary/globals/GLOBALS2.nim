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
var GLOBALS2_GETCURRENTLOCATIONFailed = false
proc GETCURRENTLOCATION*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_GETCURRENTLOCATIONSet:
        GLOBALS2_GETCURRENTLOCATIONSet = true
        try:
            GLOBALS2_GETCURRENTLOCATIONValue = "Get Current Location"
        except JException:
            GLOBALS2_GETCURRENTLOCATIONFailed = true
            raise
    elif GLOBALS2_GETCURRENTLOCATIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_GETCURRENTLOCATIONValue

var GLOBALS2_GETCURRENTHOMELOCATIONValue: string
var GLOBALS2_GETCURRENTHOMELOCATIONSet = false
var GLOBALS2_GETCURRENTHOMELOCATIONFailed = false
proc GETCURRENTHOMELOCATION*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_GETCURRENTHOMELOCATIONSet:
        GLOBALS2_GETCURRENTHOMELOCATIONSet = true
        try:
            GLOBALS2_GETCURRENTHOMELOCATIONValue = "Get Current Home Location"
        except JException:
            GLOBALS2_GETCURRENTHOMELOCATIONFailed = true
            raise
    elif GLOBALS2_GETCURRENTHOMELOCATIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_GETCURRENTHOMELOCATIONValue

var GLOBALS2_GENERATEALLSTORESValue: string
var GLOBALS2_GENERATEALLSTORESSet = false
var GLOBALS2_GENERATEALLSTORESFailed = false
proc GENERATEALLSTORES*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_GENERATEALLSTORESSet:
        GLOBALS2_GENERATEALLSTORESSet = true
        try:
            GLOBALS2_GENERATEALLSTORESValue = "Generate All Stores"
        except JException:
            GLOBALS2_GENERATEALLSTORESFailed = true
            raise
    elif GLOBALS2_GENERATEALLSTORESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_GENERATEALLSTORESValue

var GLOBALS2_LICENSEAGREEMENTValue: string
var GLOBALS2_LICENSEAGREEMENTSet = false
var GLOBALS2_LICENSEAGREEMENTFailed = false
proc LICENSEAGREEMENT*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_LICENSEAGREEMENTSet:
        GLOBALS2_LICENSEAGREEMENTSet = true
        try:
            GLOBALS2_LICENSEAGREEMENTValue = "License Agreement"
        except JException:
            GLOBALS2_LICENSEAGREEMENTFailed = true
            raise
    elif GLOBALS2_LICENSEAGREEMENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_LICENSEAGREEMENTValue

var GLOBALS2_CREATEDATABASESValue: string
var GLOBALS2_CREATEDATABASESSet = false
var GLOBALS2_CREATEDATABASESFailed = false
proc CREATEDATABASES*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_CREATEDATABASESSet:
        GLOBALS2_CREATEDATABASESSet = true
        try:
            GLOBALS2_CREATEDATABASESValue = "Create Databases"
        except JException:
            GLOBALS2_CREATEDATABASESFailed = true
            raise
    elif GLOBALS2_CREATEDATABASESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_CREATEDATABASESValue

var GLOBALS2_VIEWNAMEValue: string
var GLOBALS2_VIEWNAMESet = false
var GLOBALS2_VIEWNAMEFailed = false
proc VIEWNAME*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_VIEWNAMESet:
        GLOBALS2_VIEWNAMESet = true
        try:
            GLOBALS2_VIEWNAMEValue = "VIEW_NAME"
        except JException:
            GLOBALS2_VIEWNAMEFailed = true
            raise
    elif GLOBALS2_VIEWNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_VIEWNAMEValue

var GLOBALS2_SETSHIPPINGTYPEValue: string
var GLOBALS2_SETSHIPPINGTYPESet = false
var GLOBALS2_SETSHIPPINGTYPEFailed = false
proc SETSHIPPINGTYPE*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_SETSHIPPINGTYPESet:
        GLOBALS2_SETSHIPPINGTYPESet = true
        try:
            GLOBALS2_SETSHIPPINGTYPEValue = "Set Shipping Type"
        except JException:
            GLOBALS2_SETSHIPPINGTYPEFailed = true
            raise
    elif GLOBALS2_SETSHIPPINGTYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_SETSHIPPINGTYPEValue

var GLOBALS2_VIEWSUMMARYValue: string
var GLOBALS2_VIEWSUMMARYSet = false
var GLOBALS2_VIEWSUMMARYFailed = false
proc VIEWSUMMARY*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_VIEWSUMMARYSet:
        GLOBALS2_VIEWSUMMARYSet = true
        try:
            GLOBALS2_VIEWSUMMARYValue = "View Summary"
        except JException:
            GLOBALS2_VIEWSUMMARYFailed = true
            raise
    elif GLOBALS2_VIEWSUMMARYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_VIEWSUMMARYValue

var GLOBALS2_SETValue: string
var GLOBALS2_SETSet = false
var GLOBALS2_SETFailed = false
proc SET*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_SETSet:
        GLOBALS2_SETSet = true
        try:
            GLOBALS2_SETValue = "Set"
        except JException:
            GLOBALS2_SETFailed = true
            raise
    elif GLOBALS2_SETFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_SETValue

var GLOBALS2_SELECTValue: string
var GLOBALS2_SELECTSet = false
var GLOBALS2_SELECTFailed = false
proc SELECT*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_SELECTSet:
        GLOBALS2_SELECTSet = true
        try:
            GLOBALS2_SELECTValue = "Select"
        except JException:
            GLOBALS2_SELECTFailed = true
            raise
    elif GLOBALS2_SELECTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_SELECTValue

var GLOBALS2_SELECTNEWValue: string
var GLOBALS2_SELECTNEWSet = false
var GLOBALS2_SELECTNEWFailed = false
proc SELECTNEW*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_SELECTNEWSet:
        GLOBALS2_SELECTNEWSet = true
        try:
            GLOBALS2_SELECTNEWValue = "Select New"
        except JException:
            GLOBALS2_SELECTNEWFailed = true
            raise
    elif GLOBALS2_SELECTNEWFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_SELECTNEWValue

var GLOBALS2_SELECTEXISTINGValue: string
var GLOBALS2_SELECTEXISTINGSet = false
var GLOBALS2_SELECTEXISTINGFailed = false
proc SELECTEXISTING*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_SELECTEXISTINGSet:
        GLOBALS2_SELECTEXISTINGSet = true
        try:
            GLOBALS2_SELECTEXISTINGValue = "Select Existing"
        except JException:
            GLOBALS2_SELECTEXISTINGFailed = true
            raise
    elif GLOBALS2_SELECTEXISTINGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_SELECTEXISTINGValue

var GLOBALS2_PROCESSValue: string
var GLOBALS2_PROCESSSet = false
var GLOBALS2_PROCESSFailed = false
proc PROCESS*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_PROCESSSet:
        GLOBALS2_PROCESSSet = true
        try:
            GLOBALS2_PROCESSValue = "Process"
        except JException:
            GLOBALS2_PROCESSFailed = true
            raise
    elif GLOBALS2_PROCESSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_PROCESSValue

var GLOBALS2_LOGINSUCCESSValue: string
var GLOBALS2_LOGINSUCCESSSet = false
var GLOBALS2_LOGINSUCCESSFailed = false
proc LOGINSUCCESS*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_LOGINSUCCESSSet:
        GLOBALS2_LOGINSUCCESSSet = true
        try:
            GLOBALS2_LOGINSUCCESSValue = "Login Successful"
        except JException:
            GLOBALS2_LOGINSUCCESSFailed = true
            raise
    elif GLOBALS2_LOGINSUCCESSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_LOGINSUCCESSValue

var GLOBALS2_LOGINFAILEDValue: string
var GLOBALS2_LOGINFAILEDSet = false
var GLOBALS2_LOGINFAILEDFailed = false
proc LOGINFAILED*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_LOGINFAILEDSet:
        GLOBALS2_LOGINFAILEDSet = true
        try:
            GLOBALS2_LOGINFAILEDValue = "Login Failed"
        except JException:
            GLOBALS2_LOGINFAILEDFailed = true
            raise
    elif GLOBALS2_LOGINFAILEDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_LOGINFAILEDValue

var GLOBALS2_NONEValue: string
var GLOBALS2_NONESet = false
var GLOBALS2_NONEFailed = false
proc NONE*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_NONESet:
        GLOBALS2_NONESet = true
        try:
            GLOBALS2_NONEValue = "None"
        except JException:
            GLOBALS2_NONEFailed = true
            raise
    elif GLOBALS2_NONEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_NONEValue

var GLOBALS2_TOPValue: string
var GLOBALS2_TOPSet = false
var GLOBALS2_TOPFailed = false
proc TOP*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_TOPSet:
        GLOBALS2_TOPSet = true
        try:
            GLOBALS2_TOPValue = "Top"
        except JException:
            GLOBALS2_TOPFailed = true
            raise
    elif GLOBALS2_TOPFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_TOPValue

var GLOBALS2_LEFTValue: string
var GLOBALS2_LEFTSet = false
var GLOBALS2_LEFTFailed = false
proc LEFT*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_LEFTSet:
        GLOBALS2_LEFTSet = true
        try:
            GLOBALS2_LEFTValue = "Left"
        except JException:
            GLOBALS2_LEFTFailed = true
            raise
    elif GLOBALS2_LEFTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_LEFTValue

var GLOBALS2_RIGHTValue: string
var GLOBALS2_RIGHTSet = false
var GLOBALS2_RIGHTFailed = false
proc RIGHT*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_RIGHTSet:
        GLOBALS2_RIGHTSet = true
        try:
            GLOBALS2_RIGHTValue = "Right"
        except JException:
            GLOBALS2_RIGHTFailed = true
            raise
    elif GLOBALS2_RIGHTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_RIGHTValue

var GLOBALS2_BACKValue: string
var GLOBALS2_BACKSet = false
var GLOBALS2_BACKFailed = false
proc BACK*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_BACKSet:
        GLOBALS2_BACKSet = true
        try:
            GLOBALS2_BACKValue = "Back"
        except JException:
            GLOBALS2_BACKFailed = true
            raise
    elif GLOBALS2_BACKFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_BACKValue

var GLOBALS2_BOTTOMValue: string
var GLOBALS2_BOTTOMSet = false
var GLOBALS2_BOTTOMFailed = false
proc BOTTOM*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_BOTTOMSet:
        GLOBALS2_BOTTOMSet = true
        try:
            GLOBALS2_BOTTOMValue = "Bottom"
        except JException:
            GLOBALS2_BOTTOMFailed = true
            raise
    elif GLOBALS2_BOTTOMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_BOTTOMValue

var GLOBALS2_FRONTValue: string
var GLOBALS2_FRONTSet = false
var GLOBALS2_FRONTFailed = false
proc FRONT*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_FRONTSet:
        GLOBALS2_FRONTSet = true
        try:
            GLOBALS2_FRONTValue = "Front"
        except JException:
            GLOBALS2_FRONTFailed = true
            raise
    elif GLOBALS2_FRONTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_FRONTValue

var GLOBALS2_AUTHORIZEValue: string
var GLOBALS2_AUTHORIZESet = false
var GLOBALS2_AUTHORIZEFailed = false
proc AUTHORIZE*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_AUTHORIZESet:
        GLOBALS2_AUTHORIZESet = true
        try:
            GLOBALS2_AUTHORIZEValue = "Authorize"
        except JException:
            GLOBALS2_AUTHORIZEFailed = true
            raise
    elif GLOBALS2_AUTHORIZEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_AUTHORIZEValue

var GLOBALS2_AUTHORIZEANDEVALBODYValue: string
var GLOBALS2_AUTHORIZEANDEVALBODYSet = false
var GLOBALS2_AUTHORIZEANDEVALBODYFailed = false
proc AUTHORIZEANDEVALBODY*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_AUTHORIZEANDEVALBODYSet:
        GLOBALS2_AUTHORIZEANDEVALBODYSet = true
        try:
            GLOBALS2_AUTHORIZEANDEVALBODYValue = "Authorize AND EVAL BODY"
        except JException:
            GLOBALS2_AUTHORIZEANDEVALBODYFailed = true
            raise
    elif GLOBALS2_AUTHORIZEANDEVALBODYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_AUTHORIZEANDEVALBODYValue

var GLOBALS2_AUTHORIZEANDEVALBODYONERRORValue: string
var GLOBALS2_AUTHORIZEANDEVALBODYONERRORSet = false
var GLOBALS2_AUTHORIZEANDEVALBODYONERRORFailed = false
proc AUTHORIZEANDEVALBODYONERROR*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_AUTHORIZEANDEVALBODYONERRORSet:
        GLOBALS2_AUTHORIZEANDEVALBODYONERRORSet = true
        try:
            GLOBALS2_AUTHORIZEANDEVALBODYONERRORValue = "Authorize AND EVAL BODY On Error"
        except JException:
            GLOBALS2_AUTHORIZEANDEVALBODYONERRORFailed = true
            raise
    elif GLOBALS2_AUTHORIZEANDEVALBODYONERRORFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_AUTHORIZEANDEVALBODYONERRORValue

var GLOBALS2_AUTHORIZEORDEREVALBODYONERRORValue: string
var GLOBALS2_AUTHORIZEORDEREVALBODYONERRORSet = false
var GLOBALS2_AUTHORIZEORDEREVALBODYONERRORFailed = false
proc AUTHORIZEORDEREVALBODYONERROR*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_AUTHORIZEORDEREVALBODYONERRORSet:
        GLOBALS2_AUTHORIZEORDEREVALBODYONERRORSet = true
        try:
            GLOBALS2_AUTHORIZEORDEREVALBODYONERRORValue = "Authorize Order Eval On Error"
        except JException:
            GLOBALS2_AUTHORIZEORDEREVALBODYONERRORFailed = true
            raise
    elif GLOBALS2_AUTHORIZEORDEREVALBODYONERRORFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_AUTHORIZEORDEREVALBODYONERRORValue

var GLOBALS2_AUTHORIZEFORMEVALBODYONERRORValue: string
var GLOBALS2_AUTHORIZEFORMEVALBODYONERRORSet = false
var GLOBALS2_AUTHORIZEFORMEVALBODYONERRORFailed = false
proc AUTHORIZEFORMEVALBODYONERROR*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_AUTHORIZEFORMEVALBODYONERRORSet:
        GLOBALS2_AUTHORIZEFORMEVALBODYONERRORSet = true
        try:
            GLOBALS2_AUTHORIZEFORMEVALBODYONERRORValue = "Authorize Form Eval On Error"
        except JException:
            GLOBALS2_AUTHORIZEFORMEVALBODYONERRORFailed = true
            raise
    elif GLOBALS2_AUTHORIZEFORMEVALBODYONERRORFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_AUTHORIZEFORMEVALBODYONERRORValue

var GLOBALS2_AUTHORIZEORDERANDSKIPBODYValue: string
var GLOBALS2_AUTHORIZEORDERANDSKIPBODYSet = false
var GLOBALS2_AUTHORIZEORDERANDSKIPBODYFailed = false
proc AUTHORIZEORDERANDSKIPBODY*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_AUTHORIZEORDERANDSKIPBODYSet:
        GLOBALS2_AUTHORIZEORDERANDSKIPBODYSet = true
        try:
            GLOBALS2_AUTHORIZEORDERANDSKIPBODYValue = "Authorize Order Skip"
        except JException:
            GLOBALS2_AUTHORIZEORDERANDSKIPBODYFailed = true
            raise
    elif GLOBALS2_AUTHORIZEORDERANDSKIPBODYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_AUTHORIZEORDERANDSKIPBODYValue

var GLOBALS2_AUTHORIZEORDERANDEVALBODYValue: string
var GLOBALS2_AUTHORIZEORDERANDEVALBODYSet = false
var GLOBALS2_AUTHORIZEORDERANDEVALBODYFailed = false
proc AUTHORIZEORDERANDEVALBODY*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_AUTHORIZEORDERANDEVALBODYSet:
        GLOBALS2_AUTHORIZEORDERANDEVALBODYSet = true
        try:
            GLOBALS2_AUTHORIZEORDERANDEVALBODYValue = "Authorize Order Eval"
        except JException:
            GLOBALS2_AUTHORIZEORDERANDEVALBODYFailed = true
            raise
    elif GLOBALS2_AUTHORIZEORDERANDEVALBODYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_AUTHORIZEORDERANDEVALBODYValue

var GLOBALS2_EDITPRICINGValue: string
var GLOBALS2_EDITPRICINGSet = false
var GLOBALS2_EDITPRICINGFailed = false
proc EDITPRICING*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_EDITPRICINGSet:
        GLOBALS2_EDITPRICINGSet = true
        try:
            GLOBALS2_EDITPRICINGValue = "Edit Pricing"
        except JException:
            GLOBALS2_EDITPRICINGFailed = true
            raise
    elif GLOBALS2_EDITPRICINGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_EDITPRICINGValue

var GLOBALS2_UPDATEPRICINGValue: string
var GLOBALS2_UPDATEPRICINGSet = false
var GLOBALS2_UPDATEPRICINGFailed = false
proc UPDATEPRICING*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_UPDATEPRICINGSet:
        GLOBALS2_UPDATEPRICINGSet = true
        try:
            GLOBALS2_UPDATEPRICINGValue = "Update Pricing"
        except JException:
            GLOBALS2_UPDATEPRICINGFailed = true
            raise
    elif GLOBALS2_UPDATEPRICINGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_UPDATEPRICINGValue

var GLOBALS2_SETPAYMENTMETHODValue: string
var GLOBALS2_SETPAYMENTMETHODSet = false
var GLOBALS2_SETPAYMENTMETHODFailed = false
proc SETPAYMENTMETHOD*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_SETPAYMENTMETHODSet:
        GLOBALS2_SETPAYMENTMETHODSet = true
        try:
            GLOBALS2_SETPAYMENTMETHODValue = "Set Payment Method"
        except JException:
            GLOBALS2_SETPAYMENTMETHODFailed = true
            raise
    elif GLOBALS2_SETPAYMENTMETHODFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_SETPAYMENTMETHODValue

var GLOBALS2_BACKUPValue: string
var GLOBALS2_BACKUPSet = false
var GLOBALS2_BACKUPFailed = false
proc BACKUP*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_BACKUPSet:
        GLOBALS2_BACKUPSet = true
        try:
            GLOBALS2_BACKUPValue = "Backup"
        except JException:
            GLOBALS2_BACKUPFailed = true
            raise
    elif GLOBALS2_BACKUPFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_BACKUPValue

var GLOBALS2_RESTOREValue: string
var GLOBALS2_RESTORESet = false
var GLOBALS2_RESTOREFailed = false
proc RESTORE*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_RESTORESet:
        GLOBALS2_RESTORESet = true
        try:
            GLOBALS2_RESTOREValue = "Restore"
        except JException:
            GLOBALS2_RESTOREFailed = true
            raise
    elif GLOBALS2_RESTOREFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_RESTOREValue

var GLOBALS2_SUMMARYValue: string
var GLOBALS2_SUMMARYSet = false
var GLOBALS2_SUMMARYFailed = false
proc SUMMARY*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_SUMMARYSet:
        GLOBALS2_SUMMARYSet = true
        try:
            GLOBALS2_SUMMARYValue = "Summary"
        except JException:
            GLOBALS2_SUMMARYFailed = true
            raise
    elif GLOBALS2_SUMMARYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_SUMMARYValue

var GLOBALS2_DESCRIPTIONValue: string
var GLOBALS2_DESCRIPTIONSet = false
var GLOBALS2_DESCRIPTIONFailed = false
proc DESCRIPTION*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_DESCRIPTIONSet:
        GLOBALS2_DESCRIPTIONSet = true
        try:
            GLOBALS2_DESCRIPTIONValue = "Description"
        except JException:
            GLOBALS2_DESCRIPTIONFailed = true
            raise
    elif GLOBALS2_DESCRIPTIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_DESCRIPTIONValue

var GLOBALS2_IMGValue: string
var GLOBALS2_IMGSet = false
var GLOBALS2_IMGFailed = false
proc IMG*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_IMGSet:
        GLOBALS2_IMGSet = true
        try:
            GLOBALS2_IMGValue = "img"
        except JException:
            GLOBALS2_IMGFailed = true
            raise
    elif GLOBALS2_IMGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_IMGValue

var GLOBALS2_HREFValue: string
var GLOBALS2_HREFSet = false
var GLOBALS2_HREFFailed = false
proc HREF*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_HREFSet:
        GLOBALS2_HREFSet = true
        try:
            GLOBALS2_HREFValue = "href"
        except JException:
            GLOBALS2_HREFFailed = true
            raise
    elif GLOBALS2_HREFFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_HREFValue

var GLOBALS2_KEYWORDValue: string
var GLOBALS2_KEYWORDSet = false
var GLOBALS2_KEYWORDFailed = false
proc KEYWORD*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_KEYWORDSet:
        GLOBALS2_KEYWORDSet = true
        try:
            GLOBALS2_KEYWORDValue = "keyword"
        except JException:
            GLOBALS2_KEYWORDFailed = true
            raise
    elif GLOBALS2_KEYWORDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_KEYWORDValue

var GLOBALS2_TYPEValue: string
var GLOBALS2_TYPESet = false
var GLOBALS2_TYPEFailed = false
proc TYPE*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_TYPESet:
        GLOBALS2_TYPESet = true
        try:
            GLOBALS2_TYPEValue = "TYPE"
        except JException:
            GLOBALS2_TYPEFailed = true
            raise
    elif GLOBALS2_TYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_TYPEValue

var GLOBALS2_DATAValue: string
var GLOBALS2_DATASet = false
var GLOBALS2_DATAFailed = false
proc DATA*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_DATASet:
        GLOBALS2_DATASet = true
        try:
            GLOBALS2_DATAValue = "DATA"
        except JException:
            GLOBALS2_DATAFailed = true
            raise
    elif GLOBALS2_DATAFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_DATAValue

var GLOBALS2_NUMValue: string
var GLOBALS2_NUMSet = false
var GLOBALS2_NUMFailed = false
proc NUM*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_NUMSet:
        GLOBALS2_NUMSet = true
        try:
            GLOBALS2_NUMValue = "NUM"
        except JException:
            GLOBALS2_NUMFailed = true
            raise
    elif GLOBALS2_NUMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_NUMValue

var GLOBALS2_PRICEValue: string
var GLOBALS2_PRICESet = false
var GLOBALS2_PRICEFailed = false
proc PRICE*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_PRICESet:
        GLOBALS2_PRICESet = true
        try:
            GLOBALS2_PRICEValue = "PRICE"
        except JException:
            GLOBALS2_PRICEFailed = true
            raise
    elif GLOBALS2_PRICEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_PRICEValue

var GLOBALS2_REGISTERValue: string
var GLOBALS2_REGISTERSet = false
var GLOBALS2_REGISTERFailed = false
proc REGISTER*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_REGISTERSet:
        GLOBALS2_REGISTERSet = true
        try:
            GLOBALS2_REGISTERValue = "Register"
        except JException:
            GLOBALS2_REGISTERFailed = true
            raise
    elif GLOBALS2_REGISTERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_REGISTERValue

var GLOBALS2_CHECKOUTValue: string
var GLOBALS2_CHECKOUTSet = false
var GLOBALS2_CHECKOUTFailed = false
proc CHECKOUT*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_CHECKOUTSet:
        GLOBALS2_CHECKOUTSet = true
        try:
            GLOBALS2_CHECKOUTValue = "Checkout"
        except JException:
            GLOBALS2_CHECKOUTFailed = true
            raise
    elif GLOBALS2_CHECKOUTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_CHECKOUTValue

var GLOBALS2_ADMINCOMMANDValue: string
var GLOBALS2_ADMINCOMMANDSet = false
var GLOBALS2_ADMINCOMMANDFailed = false
proc ADMINCOMMAND*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_ADMINCOMMANDSet:
        GLOBALS2_ADMINCOMMANDSet = true
        try:
            GLOBALS2_ADMINCOMMANDValue = "AdminCommand"
        except JException:
            GLOBALS2_ADMINCOMMANDFailed = true
            raise
    elif GLOBALS2_ADMINCOMMANDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_ADMINCOMMANDValue

var GLOBALS2_PROCESSBODYIFNOTAUTHENTICATEDValue: string
var GLOBALS2_PROCESSBODYIFNOTAUTHENTICATEDSet = false
var GLOBALS2_PROCESSBODYIFNOTAUTHENTICATEDFailed = false
proc PROCESSBODYIFNOTAUTHENTICATED*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_PROCESSBODYIFNOTAUTHENTICATEDSet:
        GLOBALS2_PROCESSBODYIFNOTAUTHENTICATEDSet = true
        try:
            GLOBALS2_PROCESSBODYIFNOTAUTHENTICATEDValue = "Not Authenticated"
        except JException:
            GLOBALS2_PROCESSBODYIFNOTAUTHENTICATEDFailed = true
            raise
    elif GLOBALS2_PROCESSBODYIFNOTAUTHENTICATEDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_PROCESSBODYIFNOTAUTHENTICATEDValue

var GLOBALS2_PROCESSBODYIFAUTHENTICATEDValue: string
var GLOBALS2_PROCESSBODYIFAUTHENTICATEDSet = false
var GLOBALS2_PROCESSBODYIFAUTHENTICATEDFailed = false
proc PROCESSBODYIFAUTHENTICATED*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_PROCESSBODYIFAUTHENTICATEDSet:
        GLOBALS2_PROCESSBODYIFAUTHENTICATEDSet = true
        try:
            GLOBALS2_PROCESSBODYIFAUTHENTICATEDValue = "Authenticated"
        except JException:
            GLOBALS2_PROCESSBODYIFAUTHENTICATEDFailed = true
            raise
    elif GLOBALS2_PROCESSBODYIFAUTHENTICATEDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_PROCESSBODYIFAUTHENTICATEDValue

var GLOBALS2_PROCESSTRANSACTIONValue: string
var GLOBALS2_PROCESSTRANSACTIONSet = false
var GLOBALS2_PROCESSTRANSACTIONFailed = false
proc PROCESSTRANSACTION*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_PROCESSTRANSACTIONSet:
        GLOBALS2_PROCESSTRANSACTIONSet = true
        try:
            GLOBALS2_PROCESSTRANSACTIONValue = "Process Transaction"
        except JException:
            GLOBALS2_PROCESSTRANSACTIONFailed = true
            raise
    elif GLOBALS2_PROCESSTRANSACTIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_PROCESSTRANSACTIONValue

var GLOBALS2_NEWPASSWORDValue: string
var GLOBALS2_NEWPASSWORDSet = false
var GLOBALS2_NEWPASSWORDFailed = false
proc NEWPASSWORD*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_NEWPASSWORDSet:
        GLOBALS2_NEWPASSWORDSet = true
        try:
            GLOBALS2_NEWPASSWORDValue = "New Password"
        except JException:
            GLOBALS2_NEWPASSWORDFailed = true
            raise
    elif GLOBALS2_NEWPASSWORDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_NEWPASSWORDValue

var GLOBALS2_CHANGEPASSWORDValue: string
var GLOBALS2_CHANGEPASSWORDSet = false
var GLOBALS2_CHANGEPASSWORDFailed = false
proc CHANGEPASSWORD*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_CHANGEPASSWORDSet:
        GLOBALS2_CHANGEPASSWORDSet = true
        try:
            GLOBALS2_CHANGEPASSWORDValue = "Change Password"
        except JException:
            GLOBALS2_CHANGEPASSWORDFailed = true
            raise
    elif GLOBALS2_CHANGEPASSWORDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_CHANGEPASSWORDValue

var GLOBALS2_JDBCDRIVERValue: string
var GLOBALS2_JDBCDRIVERSet = false
var GLOBALS2_JDBCDRIVERFailed = false
proc JDBCDRIVER*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_JDBCDRIVERSet:
        GLOBALS2_JDBCDRIVERSet = true
        try:
            GLOBALS2_JDBCDRIVERValue = "Jdbc Driver"
        except JException:
            GLOBALS2_JDBCDRIVERFailed = true
            raise
    elif GLOBALS2_JDBCDRIVERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_JDBCDRIVERValue

var GLOBALS2_WEBAPPPATHValue: string
var GLOBALS2_WEBAPPPATHSet = false
var GLOBALS2_WEBAPPPATHFailed = false
proc WEBAPPPATH*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_WEBAPPPATHSet:
        GLOBALS2_WEBAPPPATHSet = true
        try:
            GLOBALS2_WEBAPPPATHValue = "Webapp Path"
        except JException:
            GLOBALS2_WEBAPPPATHFailed = true
            raise
    elif GLOBALS2_WEBAPPPATHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_WEBAPPPATHValue

var GLOBALS2_AMOUNTVALUEValue: string
var GLOBALS2_AMOUNTVALUESet = false
var GLOBALS2_AMOUNTVALUEFailed = false
proc AMOUNTVALUE*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_AMOUNTVALUESet:
        GLOBALS2_AMOUNTVALUESet = true
        try:
            GLOBALS2_AMOUNTVALUEValue = "Amount Value"
        except JException:
            GLOBALS2_AMOUNTVALUEFailed = true
            raise
    elif GLOBALS2_AMOUNTVALUEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_AMOUNTVALUEValue

var GLOBALS2_GETORDERIDFROMSESSIONValue: string
var GLOBALS2_GETORDERIDFROMSESSIONSet = false
var GLOBALS2_GETORDERIDFROMSESSIONFailed = false
proc GETORDERIDFROMSESSION*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_GETORDERIDFROMSESSIONSet:
        GLOBALS2_GETORDERIDFROMSESSIONSet = true
        try:
            GLOBALS2_GETORDERIDFROMSESSIONValue = "Get Order Id From Session"
        except JException:
            GLOBALS2_GETORDERIDFROMSESSIONFailed = true
            raise
    elif GLOBALS2_GETORDERIDFROMSESSIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_GETORDERIDFROMSESSIONValue

var GLOBALS2_SETUPPAYMENTMETHODSValue: string
var GLOBALS2_SETUPPAYMENTMETHODSSet = false
var GLOBALS2_SETUPPAYMENTMETHODSFailed = false
proc SETUPPAYMENTMETHODS*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_SETUPPAYMENTMETHODSSet:
        GLOBALS2_SETUPPAYMENTMETHODSSet = true
        try:
            GLOBALS2_SETUPPAYMENTMETHODSValue = "Setup Payment Methods"
        except JException:
            GLOBALS2_SETUPPAYMENTMETHODSFailed = true
            raise
    elif GLOBALS2_SETUPPAYMENTMETHODSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_SETUPPAYMENTMETHODSValue

var GLOBALS2_CANCELSTOREFRONTValue: string
var GLOBALS2_CANCELSTOREFRONTSet = false
var GLOBALS2_CANCELSTOREFRONTFailed = false
proc CANCELSTOREFRONT*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_CANCELSTOREFRONTSet:
        GLOBALS2_CANCELSTOREFRONTSet = true
        try:
            GLOBALS2_CANCELSTOREFRONTValue = "Cancel Store Front"
        except JException:
            GLOBALS2_CANCELSTOREFRONTFailed = true
            raise
    elif GLOBALS2_CANCELSTOREFRONTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_CANCELSTOREFRONTValue

var GLOBALS2_ADJUSTValue: string
var GLOBALS2_ADJUSTSet = false
var GLOBALS2_ADJUSTFailed = false
proc ADJUST*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_ADJUSTSet:
        GLOBALS2_ADJUSTSet = true
        try:
            GLOBALS2_ADJUSTValue = "Adjust"
        except JException:
            GLOBALS2_ADJUSTFailed = true
            raise
    elif GLOBALS2_ADJUSTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_ADJUSTValue

var GLOBALS2_ISASUBSETValue: string
var GLOBALS2_ISASUBSETSet = false
var GLOBALS2_ISASUBSETFailed = false
proc ISASUBSET*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_ISASUBSETSet:
        GLOBALS2_ISASUBSETSet = true
        try:
            GLOBALS2_ISASUBSETValue = "Is a Subset"
        except JException:
            GLOBALS2_ISASUBSETFailed = true
            raise
    elif GLOBALS2_ISASUBSETFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_ISASUBSETValue

var GLOBALS2_NOTASUBSETValue: string
var GLOBALS2_NOTASUBSETSet = false
var GLOBALS2_NOTASUBSETFailed = false
proc NOTASUBSET*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_NOTASUBSETSet:
        GLOBALS2_NOTASUBSETSet = true
        try:
            GLOBALS2_NOTASUBSETValue = "Not a Subset"
        except JException:
            GLOBALS2_NOTASUBSETFailed = true
            raise
    elif GLOBALS2_NOTASUBSETFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_NOTASUBSETValue

var GLOBALS2_GENERATEValue: string
var GLOBALS2_GENERATESet = false
var GLOBALS2_GENERATEFailed = false
proc GENERATE*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_GENERATESet:
        GLOBALS2_GENERATESet = true
        try:
            GLOBALS2_GENERATEValue = "Generate"
        except JException:
            GLOBALS2_GENERATEFailed = true
            raise
    elif GLOBALS2_GENERATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_GENERATEValue

var GLOBALS2_VIEWValue: string
var GLOBALS2_VIEWSet = false
var GLOBALS2_VIEWFailed = false
proc VIEW*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_VIEWSet:
        GLOBALS2_VIEWSet = true
        try:
            GLOBALS2_VIEWValue = "View"
        except JException:
            GLOBALS2_VIEWFailed = true
            raise
    elif GLOBALS2_VIEWFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_VIEWValue

var GLOBALS2_EDITValue: string
var GLOBALS2_EDITSet = false
var GLOBALS2_EDITFailed = false
proc EDIT*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_EDITSet:
        GLOBALS2_EDITSet = true
        try:
            GLOBALS2_EDITValue = "Edit"
        except JException:
            GLOBALS2_EDITFailed = true
            raise
    elif GLOBALS2_EDITFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_EDITValue

var GLOBALS2_NEWValue: string
var GLOBALS2_NEWSet = false
var GLOBALS2_NEWFailed = false
proc NEW*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_NEWSet:
        GLOBALS2_NEWSet = true
        try:
            GLOBALS2_NEWValue = "New"
        except JException:
            GLOBALS2_NEWFailed = true
            raise
    elif GLOBALS2_NEWFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_NEWValue

var GLOBALS2_SEARCHValue: string
var GLOBALS2_SEARCHSet = false
var GLOBALS2_SEARCHFailed = false
proc SEARCH*(t: typedesc[GLOBALS2]): string =
    if not GLOBALS2_SEARCHSet:
        GLOBALS2_SEARCHSet = true
        try:
            GLOBALS2_SEARCHValue = "Search"
        except JException:
            GLOBALS2_SEARCHFailed = true
            raise
    elif GLOBALS2_SEARCHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GLOBALS2")
    GLOBALS2_SEARCHValue



proc initGLOBALS2*(this: GLOBALS2) =
    discard

proc newGLOBALS2*(): GLOBALS2 =
    result = jnewNamed(GLOBALS2(), "org.allbinary.globals.GLOBALS2")
    initGLOBALS2(result)

