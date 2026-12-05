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
proc MAXLEN*(t: typedesc[UserData]): int32 =
    if not UserData_MAXLENSet:
        UserData_MAXLENSet = true
        UserData_MAXLENValue = 250
    UserData_MAXLENValue
proc `MAXLEN=`*(t: typedesc[UserData], value: int32) =
    UserData_MAXLENSet = true
    UserData_MAXLENValue = value

var UserData_NAMEValue: string
var UserData_NAMESet = false
proc NAME*(t: typedesc[UserData]): string =
    if not UserData_NAMESet:
        UserData_NAMESet = true
        UserData_NAMEValue = "USER_NAME"
    UserData_NAMEValue

var UserData_USERNAMEValue: string
var UserData_USERNAMESet = false
proc USERNAME*(t: typedesc[UserData]): string =
    if not UserData_USERNAMESet:
        UserData_USERNAMESet = true
        UserData_USERNAMEValue = "CUSTOMER_USER_NAME"
    UserData_USERNAMEValue

var UserData_PASSWORDValue: string
var UserData_PASSWORDSet = false
proc PASSWORD*(t: typedesc[UserData]): string =
    if not UserData_PASSWORDSet:
        UserData_PASSWORDSet = true
        UserData_PASSWORDValue = "CUSTOMER_PASSWORD"
    UserData_PASSWORDValue

var UserData_PREFIXNAMEValue: string
var UserData_PREFIXNAMESet = false
proc PREFIXNAME*(t: typedesc[UserData]): string =
    if not UserData_PREFIXNAMESet:
        UserData_PREFIXNAMESet = true
        UserData_PREFIXNAMEValue = "CUSTOMER_PREFIX_NAME"
    UserData_PREFIXNAMEValue

var UserData_FIRSTNAMEValue: string
var UserData_FIRSTNAMESet = false
proc FIRSTNAME*(t: typedesc[UserData]): string =
    if not UserData_FIRSTNAMESet:
        UserData_FIRSTNAMESet = true
        UserData_FIRSTNAMEValue = "CUSTOMER_FIRST_NAME"
    UserData_FIRSTNAMEValue

var UserData_LASTNAMEValue: string
var UserData_LASTNAMESet = false
proc LASTNAME*(t: typedesc[UserData]): string =
    if not UserData_LASTNAMESet:
        UserData_LASTNAMESet = true
        UserData_LASTNAMEValue = "CUSTOMER_LAST_NAME"
    UserData_LASTNAMEValue

var UserData_MIDDLENAMEValue: string
var UserData_MIDDLENAMESet = false
proc MIDDLENAME*(t: typedesc[UserData]): string =
    if not UserData_MIDDLENAMESet:
        UserData_MIDDLENAMESet = true
        UserData_MIDDLENAMEValue = "CUSTOMER_MIDDLE_NAME"
    UserData_MIDDLENAMEValue

var UserData_SUFFIXNAMEValue: string
var UserData_SUFFIXNAMESet = false
proc SUFFIXNAME*(t: typedesc[UserData]): string =
    if not UserData_SUFFIXNAMESet:
        UserData_SUFFIXNAMESet = true
        UserData_SUFFIXNAMEValue = "CUSTOMER_SUFFIX_NAME"
    UserData_SUFFIXNAMEValue

var UserData_COMPANYValue: string
var UserData_COMPANYSet = false
proc COMPANY*(t: typedesc[UserData]): string =
    if not UserData_COMPANYSet:
        UserData_COMPANYSet = true
        UserData_COMPANYValue = "CUSTOMER_COMPANY"
    UserData_COMPANYValue

var UserData_POSITIONATCOMPANYValue: string
var UserData_POSITIONATCOMPANYSet = false
proc POSITIONATCOMPANY*(t: typedesc[UserData]): string =
    if not UserData_POSITIONATCOMPANYSet:
        UserData_POSITIONATCOMPANYSet = true
        UserData_POSITIONATCOMPANYValue = "CUSTOMER_POSITION_AT_COMPANY"
    UserData_POSITIONATCOMPANYValue

var UserData_MAINEMAILValue: string
var UserData_MAINEMAILSet = false
proc MAINEMAIL*(t: typedesc[UserData]): string =
    if not UserData_MAINEMAILSet:
        UserData_MAINEMAILSet = true
        UserData_MAINEMAILValue = "CUSTOMER_MAIN_EMAIL"
    UserData_MAINEMAILValue

var UserData_SECONDARYEMAILValue: string
var UserData_SECONDARYEMAILSet = false
proc SECONDARYEMAIL*(t: typedesc[UserData]): string =
    if not UserData_SECONDARYEMAILSet:
        UserData_SECONDARYEMAILSet = true
        UserData_SECONDARYEMAILValue = "CUSTOMER_SECONDARY_EMAIL"
    UserData_SECONDARYEMAILValue

var UserData_HOMEPHONEValue: string
var UserData_HOMEPHONESet = false
proc HOMEPHONE*(t: typedesc[UserData]): string =
    if not UserData_HOMEPHONESet:
        UserData_HOMEPHONESet = true
        UserData_HOMEPHONEValue = "CUSTOMER_HOME_PHONE"
    UserData_HOMEPHONEValue

var UserData_CELLPHONEValue: string
var UserData_CELLPHONESet = false
proc CELLPHONE*(t: typedesc[UserData]): string =
    if not UserData_CELLPHONESet:
        UserData_CELLPHONESet = true
        UserData_CELLPHONEValue = "CUSTOMER_CELL_PHONE"
    UserData_CELLPHONEValue

var UserData_WORKPHONEValue: string
var UserData_WORKPHONESet = false
proc WORKPHONE*(t: typedesc[UserData]): string =
    if not UserData_WORKPHONESet:
        UserData_WORKPHONESet = true
        UserData_WORKPHONEValue = "CUSTOMER_WORK_PHONE"
    UserData_WORKPHONEValue

var UserData_OTHERCONTACTValue: string
var UserData_OTHERCONTACTSet = false
proc OTHERCONTACT*(t: typedesc[UserData]): string =
    if not UserData_OTHERCONTACTSet:
        UserData_OTHERCONTACTSet = true
        UserData_OTHERCONTACTValue = "CUSTOMER_OTHER_CONTACT"
    UserData_OTHERCONTACTValue

var UserData_ELECTRONICDEVICEValue: string
var UserData_ELECTRONICDEVICESet = false
proc ELECTRONICDEVICE*(t: typedesc[UserData]): string =
    if not UserData_ELECTRONICDEVICESet:
        UserData_ELECTRONICDEVICESet = true
        UserData_ELECTRONICDEVICEValue = "CUSTOMER_ELECTRONIC_DEVICE"
    UserData_ELECTRONICDEVICEValue

var UserData_FAXValue: string
var UserData_FAXSet = false
proc FAX*(t: typedesc[UserData]): string =
    if not UserData_FAXSet:
        UserData_FAXSet = true
        UserData_FAXValue = "CUSTOMER_FAX"
    UserData_FAXValue

var UserData_SECRETValue: string
var UserData_SECRETSet = false
proc SECRET*(t: typedesc[UserData]): string =
    if not UserData_SECRETSet:
        UserData_SECRETSet = true
        UserData_SECRETValue = "CUSTOMER_SECRET"
    UserData_SECRETValue

var UserData_PERMISSIONSValue: string
var UserData_PERMISSIONSSet = false
proc PERMISSIONS*(t: typedesc[UserData]): string =
    if not UserData_PERMISSIONSSet:
        UserData_PERMISSIONSSet = true
        UserData_PERMISSIONSValue = "CUSTOMER_PERMISSIONS"
    UserData_PERMISSIONSValue

var UserData_CONFIGURATIONValue: string
var UserData_CONFIGURATIONSet = false
proc CONFIGURATION*(t: typedesc[UserData]): string =
    if not UserData_CONFIGURATIONSet:
        UserData_CONFIGURATIONSet = true
        UserData_CONFIGURATIONValue = "CUSTOMER_CONFIGURATION"
    UserData_CONFIGURATIONValue



proc initUserData*(this: UserData) =
        discard
        discard

proc newUserData*(): UserData =
    result = UserData()
    initUserData(result)

