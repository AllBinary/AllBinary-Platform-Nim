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
# package org.allbinary.business.user

{.warning[UnusedImport]: off.}
import allbinary_java

type
    UserData* = ref object of JObject

proc newUserData*(): UserData
proc initUserData*(this: UserData)

var UserData_MAXLENValue: int32
var UserData_MAXLENSet = false
var UserData_MAXLENFailed = false
proc MAXLEN*(t: typedesc[UserData]): int32 =
    if not UserData_MAXLENSet:
        UserData_MAXLENSet = true
        try:
            UserData_MAXLENValue = 250
        except JException:
            UserData_MAXLENFailed = true
            raise
    elif UserData_MAXLENFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserData")
    UserData_MAXLENValue
proc `MAXLEN=`*(t: typedesc[UserData], value: int32) =
    UserData_MAXLENSet = true
    UserData_MAXLENValue = value

var UserData_NAMEValue: string
var UserData_NAMESet = false
var UserData_NAMEFailed = false
proc NAME*(t: typedesc[UserData]): string =
    if not UserData_NAMESet:
        UserData_NAMESet = true
        try:
            UserData_NAMEValue = "USER_NAME"
        except JException:
            UserData_NAMEFailed = true
            raise
    elif UserData_NAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserData")
    UserData_NAMEValue

var UserData_USERNAMEValue: string
var UserData_USERNAMESet = false
var UserData_USERNAMEFailed = false
proc USERNAME*(t: typedesc[UserData]): string =
    if not UserData_USERNAMESet:
        UserData_USERNAMESet = true
        try:
            UserData_USERNAMEValue = "CUSTOMER_USER_NAME"
        except JException:
            UserData_USERNAMEFailed = true
            raise
    elif UserData_USERNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserData")
    UserData_USERNAMEValue

var UserData_PASSWORDValue: string
var UserData_PASSWORDSet = false
var UserData_PASSWORDFailed = false
proc PASSWORD*(t: typedesc[UserData]): string =
    if not UserData_PASSWORDSet:
        UserData_PASSWORDSet = true
        try:
            UserData_PASSWORDValue = "CUSTOMER_PASSWORD"
        except JException:
            UserData_PASSWORDFailed = true
            raise
    elif UserData_PASSWORDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserData")
    UserData_PASSWORDValue

var UserData_PREFIXNAMEValue: string
var UserData_PREFIXNAMESet = false
var UserData_PREFIXNAMEFailed = false
proc PREFIXNAME*(t: typedesc[UserData]): string =
    if not UserData_PREFIXNAMESet:
        UserData_PREFIXNAMESet = true
        try:
            UserData_PREFIXNAMEValue = "CUSTOMER_PREFIX_NAME"
        except JException:
            UserData_PREFIXNAMEFailed = true
            raise
    elif UserData_PREFIXNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserData")
    UserData_PREFIXNAMEValue

var UserData_FIRSTNAMEValue: string
var UserData_FIRSTNAMESet = false
var UserData_FIRSTNAMEFailed = false
proc FIRSTNAME*(t: typedesc[UserData]): string =
    if not UserData_FIRSTNAMESet:
        UserData_FIRSTNAMESet = true
        try:
            UserData_FIRSTNAMEValue = "CUSTOMER_FIRST_NAME"
        except JException:
            UserData_FIRSTNAMEFailed = true
            raise
    elif UserData_FIRSTNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserData")
    UserData_FIRSTNAMEValue

var UserData_LASTNAMEValue: string
var UserData_LASTNAMESet = false
var UserData_LASTNAMEFailed = false
proc LASTNAME*(t: typedesc[UserData]): string =
    if not UserData_LASTNAMESet:
        UserData_LASTNAMESet = true
        try:
            UserData_LASTNAMEValue = "CUSTOMER_LAST_NAME"
        except JException:
            UserData_LASTNAMEFailed = true
            raise
    elif UserData_LASTNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserData")
    UserData_LASTNAMEValue

var UserData_MIDDLENAMEValue: string
var UserData_MIDDLENAMESet = false
var UserData_MIDDLENAMEFailed = false
proc MIDDLENAME*(t: typedesc[UserData]): string =
    if not UserData_MIDDLENAMESet:
        UserData_MIDDLENAMESet = true
        try:
            UserData_MIDDLENAMEValue = "CUSTOMER_MIDDLE_NAME"
        except JException:
            UserData_MIDDLENAMEFailed = true
            raise
    elif UserData_MIDDLENAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserData")
    UserData_MIDDLENAMEValue

var UserData_SUFFIXNAMEValue: string
var UserData_SUFFIXNAMESet = false
var UserData_SUFFIXNAMEFailed = false
proc SUFFIXNAME*(t: typedesc[UserData]): string =
    if not UserData_SUFFIXNAMESet:
        UserData_SUFFIXNAMESet = true
        try:
            UserData_SUFFIXNAMEValue = "CUSTOMER_SUFFIX_NAME"
        except JException:
            UserData_SUFFIXNAMEFailed = true
            raise
    elif UserData_SUFFIXNAMEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserData")
    UserData_SUFFIXNAMEValue

var UserData_COMPANYValue: string
var UserData_COMPANYSet = false
var UserData_COMPANYFailed = false
proc COMPANY*(t: typedesc[UserData]): string =
    if not UserData_COMPANYSet:
        UserData_COMPANYSet = true
        try:
            UserData_COMPANYValue = "CUSTOMER_COMPANY"
        except JException:
            UserData_COMPANYFailed = true
            raise
    elif UserData_COMPANYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserData")
    UserData_COMPANYValue

var UserData_POSITIONATCOMPANYValue: string
var UserData_POSITIONATCOMPANYSet = false
var UserData_POSITIONATCOMPANYFailed = false
proc POSITIONATCOMPANY*(t: typedesc[UserData]): string =
    if not UserData_POSITIONATCOMPANYSet:
        UserData_POSITIONATCOMPANYSet = true
        try:
            UserData_POSITIONATCOMPANYValue = "CUSTOMER_POSITION_AT_COMPANY"
        except JException:
            UserData_POSITIONATCOMPANYFailed = true
            raise
    elif UserData_POSITIONATCOMPANYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserData")
    UserData_POSITIONATCOMPANYValue

var UserData_MAINEMAILValue: string
var UserData_MAINEMAILSet = false
var UserData_MAINEMAILFailed = false
proc MAINEMAIL*(t: typedesc[UserData]): string =
    if not UserData_MAINEMAILSet:
        UserData_MAINEMAILSet = true
        try:
            UserData_MAINEMAILValue = "CUSTOMER_MAIN_EMAIL"
        except JException:
            UserData_MAINEMAILFailed = true
            raise
    elif UserData_MAINEMAILFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserData")
    UserData_MAINEMAILValue

var UserData_SECONDARYEMAILValue: string
var UserData_SECONDARYEMAILSet = false
var UserData_SECONDARYEMAILFailed = false
proc SECONDARYEMAIL*(t: typedesc[UserData]): string =
    if not UserData_SECONDARYEMAILSet:
        UserData_SECONDARYEMAILSet = true
        try:
            UserData_SECONDARYEMAILValue = "CUSTOMER_SECONDARY_EMAIL"
        except JException:
            UserData_SECONDARYEMAILFailed = true
            raise
    elif UserData_SECONDARYEMAILFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserData")
    UserData_SECONDARYEMAILValue

var UserData_HOMEPHONEValue: string
var UserData_HOMEPHONESet = false
var UserData_HOMEPHONEFailed = false
proc HOMEPHONE*(t: typedesc[UserData]): string =
    if not UserData_HOMEPHONESet:
        UserData_HOMEPHONESet = true
        try:
            UserData_HOMEPHONEValue = "CUSTOMER_HOME_PHONE"
        except JException:
            UserData_HOMEPHONEFailed = true
            raise
    elif UserData_HOMEPHONEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserData")
    UserData_HOMEPHONEValue

var UserData_CELLPHONEValue: string
var UserData_CELLPHONESet = false
var UserData_CELLPHONEFailed = false
proc CELLPHONE*(t: typedesc[UserData]): string =
    if not UserData_CELLPHONESet:
        UserData_CELLPHONESet = true
        try:
            UserData_CELLPHONEValue = "CUSTOMER_CELL_PHONE"
        except JException:
            UserData_CELLPHONEFailed = true
            raise
    elif UserData_CELLPHONEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserData")
    UserData_CELLPHONEValue

var UserData_WORKPHONEValue: string
var UserData_WORKPHONESet = false
var UserData_WORKPHONEFailed = false
proc WORKPHONE*(t: typedesc[UserData]): string =
    if not UserData_WORKPHONESet:
        UserData_WORKPHONESet = true
        try:
            UserData_WORKPHONEValue = "CUSTOMER_WORK_PHONE"
        except JException:
            UserData_WORKPHONEFailed = true
            raise
    elif UserData_WORKPHONEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserData")
    UserData_WORKPHONEValue

var UserData_OTHERCONTACTValue: string
var UserData_OTHERCONTACTSet = false
var UserData_OTHERCONTACTFailed = false
proc OTHERCONTACT*(t: typedesc[UserData]): string =
    if not UserData_OTHERCONTACTSet:
        UserData_OTHERCONTACTSet = true
        try:
            UserData_OTHERCONTACTValue = "CUSTOMER_OTHER_CONTACT"
        except JException:
            UserData_OTHERCONTACTFailed = true
            raise
    elif UserData_OTHERCONTACTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserData")
    UserData_OTHERCONTACTValue

var UserData_ELECTRONICDEVICEValue: string
var UserData_ELECTRONICDEVICESet = false
var UserData_ELECTRONICDEVICEFailed = false
proc ELECTRONICDEVICE*(t: typedesc[UserData]): string =
    if not UserData_ELECTRONICDEVICESet:
        UserData_ELECTRONICDEVICESet = true
        try:
            UserData_ELECTRONICDEVICEValue = "CUSTOMER_ELECTRONIC_DEVICE"
        except JException:
            UserData_ELECTRONICDEVICEFailed = true
            raise
    elif UserData_ELECTRONICDEVICEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserData")
    UserData_ELECTRONICDEVICEValue

var UserData_FAXValue: string
var UserData_FAXSet = false
var UserData_FAXFailed = false
proc FAX*(t: typedesc[UserData]): string =
    if not UserData_FAXSet:
        UserData_FAXSet = true
        try:
            UserData_FAXValue = "CUSTOMER_FAX"
        except JException:
            UserData_FAXFailed = true
            raise
    elif UserData_FAXFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserData")
    UserData_FAXValue

var UserData_SECRETValue: string
var UserData_SECRETSet = false
var UserData_SECRETFailed = false
proc SECRET*(t: typedesc[UserData]): string =
    if not UserData_SECRETSet:
        UserData_SECRETSet = true
        try:
            UserData_SECRETValue = "CUSTOMER_SECRET"
        except JException:
            UserData_SECRETFailed = true
            raise
    elif UserData_SECRETFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserData")
    UserData_SECRETValue

var UserData_PERMISSIONSValue: string
var UserData_PERMISSIONSSet = false
var UserData_PERMISSIONSFailed = false
proc PERMISSIONS*(t: typedesc[UserData]): string =
    if not UserData_PERMISSIONSSet:
        UserData_PERMISSIONSSet = true
        try:
            UserData_PERMISSIONSValue = "CUSTOMER_PERMISSIONS"
        except JException:
            UserData_PERMISSIONSFailed = true
            raise
    elif UserData_PERMISSIONSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserData")
    UserData_PERMISSIONSValue

var UserData_CONFIGURATIONValue: string
var UserData_CONFIGURATIONSet = false
var UserData_CONFIGURATIONFailed = false
proc CONFIGURATION*(t: typedesc[UserData]): string =
    if not UserData_CONFIGURATIONSet:
        UserData_CONFIGURATIONSet = true
        try:
            UserData_CONFIGURATIONValue = "CUSTOMER_CONFIGURATION"
        except JException:
            UserData_CONFIGURATIONFailed = true
            raise
    elif UserData_CONFIGURATIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserData")
    UserData_CONFIGURATIONValue



proc initUserData*(this: UserData) =
        discard
        discard

proc newUserData*(): UserData =
    result = jnewNamed(UserData(), "org.allbinary.business.user.UserData")
    initUserData(result)

