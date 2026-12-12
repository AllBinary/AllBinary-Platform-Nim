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
# package org.allbinary.logic.communication.smtp.event

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule

type
    UserEmailEventNameData* = ref object of JObject
        eventNameId*: int32
        eventHandlerName*: string

proc newUserEmailEventNameData*(eventHandlerName: string): UserEmailEventNameData
proc initUserEmailEventNameData*(this: UserEmailEventNameData, eventHandlerName: string)
method initNextId*(this: UserEmailEventNameData) {.base.}
method isEvent*(this: UserEmailEventNameData, userEmailEventNameString: string): bool {.base, discardable.}
proc getInstance*(t: typedesc[UserEmailEventNameData], userEmailEventNameString: string): UserEmailEventNameData {.discardable.}
method toString*(this: UserEmailEventNameData): string {.discardable.}

var UserEmailEventNameData_nextIdValue: int32
var UserEmailEventNameData_nextIdSet = false
var UserEmailEventNameData_nextIdFailed = false
proc nextId*(t: typedesc[UserEmailEventNameData]): int32 =
    if not UserEmailEventNameData_nextIdSet:
        UserEmailEventNameData_nextIdSet = true
        try:
            UserEmailEventNameData_nextIdValue = 0
        except JException:
            UserEmailEventNameData_nextIdFailed = true
            raise
    elif UserEmailEventNameData_nextIdFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventNameData")
    UserEmailEventNameData_nextIdValue
proc `nextId=`*(t: typedesc[UserEmailEventNameData], value: int32) =
    UserEmailEventNameData_nextIdSet = true
    UserEmailEventNameData_nextIdValue = value

import org/allbinary/business/user/commerce/inventory/order/OrderHistoryData as OrderHistoryDataModule
export OrderHistoryDataModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule

var UserEmailEventNameData_userNameEvenNameHashMapValue: HashMap
var UserEmailEventNameData_userNameEvenNameHashMapSet = false
var UserEmailEventNameData_userNameEvenNameHashMapFailed = false
proc userNameEvenNameHashMap*(t: typedesc[UserEmailEventNameData]): HashMap =
    if not UserEmailEventNameData_userNameEvenNameHashMapSet:
        UserEmailEventNameData_userNameEvenNameHashMapSet = true
        try:
            UserEmailEventNameData_userNameEvenNameHashMapValue = StdUtil.getInstance().createHashMap()
        except JException:
            UserEmailEventNameData_userNameEvenNameHashMapFailed = true
            raise
    elif UserEmailEventNameData_userNameEvenNameHashMapFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventNameData")
    UserEmailEventNameData_userNameEvenNameHashMapValue
proc `userNameEvenNameHashMap=`*(t: typedesc[UserEmailEventNameData], value: HashMap) =
    UserEmailEventNameData_userNameEvenNameHashMapSet = true
    UserEmailEventNameData_userNameEvenNameHashMapValue = value

var UserEmailEventNameData_INSTALLERValue: UserEmailEventNameData
var UserEmailEventNameData_INSTALLERSet = false
var UserEmailEventNameData_INSTALLERFailed = false
proc INSTALLER*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_INSTALLERSet:
        UserEmailEventNameData_INSTALLERSet = true
        try:
            UserEmailEventNameData_INSTALLERValue = newUserEmailEventNameData("Installer")
        except JException:
            UserEmailEventNameData_INSTALLERFailed = true
            raise
    elif UserEmailEventNameData_INSTALLERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventNameData")
    UserEmailEventNameData_INSTALLERValue

var UserEmailEventNameData_EXCEPTIONValue: UserEmailEventNameData
var UserEmailEventNameData_EXCEPTIONSet = false
var UserEmailEventNameData_EXCEPTIONFailed = false
proc EXCEPTION*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_EXCEPTIONSet:
        UserEmailEventNameData_EXCEPTIONSet = true
        try:
            UserEmailEventNameData_EXCEPTIONValue = newUserEmailEventNameData("Exception")
        except JException:
            UserEmailEventNameData_EXCEPTIONFailed = true
            raise
    elif UserEmailEventNameData_EXCEPTIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventNameData")
    UserEmailEventNameData_EXCEPTIONValue

var UserEmailEventNameData_LOGGEDEXCEPTIONValue: UserEmailEventNameData
var UserEmailEventNameData_LOGGEDEXCEPTIONSet = false
var UserEmailEventNameData_LOGGEDEXCEPTIONFailed = false
proc LOGGEDEXCEPTION*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_LOGGEDEXCEPTIONSet:
        UserEmailEventNameData_LOGGEDEXCEPTIONSet = true
        try:
            UserEmailEventNameData_LOGGEDEXCEPTIONValue = newUserEmailEventNameData("Logged Exception")
        except JException:
            UserEmailEventNameData_LOGGEDEXCEPTIONFailed = true
            raise
    elif UserEmailEventNameData_LOGGEDEXCEPTIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventNameData")
    UserEmailEventNameData_LOGGEDEXCEPTIONValue

var UserEmailEventNameData_ERRORValue: UserEmailEventNameData
var UserEmailEventNameData_ERRORSet = false
var UserEmailEventNameData_ERRORFailed = false
proc ERROR*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_ERRORSet:
        UserEmailEventNameData_ERRORSet = true
        try:
            UserEmailEventNameData_ERRORValue = newUserEmailEventNameData("Error")
        except JException:
            UserEmailEventNameData_ERRORFailed = true
            raise
    elif UserEmailEventNameData_ERRORFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventNameData")
    UserEmailEventNameData_ERRORValue

var UserEmailEventNameData_OUTOFMEMORYValue: UserEmailEventNameData
var UserEmailEventNameData_OUTOFMEMORYSet = false
var UserEmailEventNameData_OUTOFMEMORYFailed = false
proc OUTOFMEMORY*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_OUTOFMEMORYSet:
        UserEmailEventNameData_OUTOFMEMORYSet = true
        try:
            UserEmailEventNameData_OUTOFMEMORYValue = newUserEmailEventNameData("Out Of Memory Error")
        except JException:
            UserEmailEventNameData_OUTOFMEMORYFailed = true
            raise
    elif UserEmailEventNameData_OUTOFMEMORYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventNameData")
    UserEmailEventNameData_OUTOFMEMORYValue

var UserEmailEventNameData_ADMINGENERATINGSTATICPAGESValue: UserEmailEventNameData
var UserEmailEventNameData_ADMINGENERATINGSTATICPAGESSet = false
var UserEmailEventNameData_ADMINGENERATINGSTATICPAGESFailed = false
proc ADMINGENERATINGSTATICPAGES*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_ADMINGENERATINGSTATICPAGESSet:
        UserEmailEventNameData_ADMINGENERATINGSTATICPAGESSet = true
        try:
            UserEmailEventNameData_ADMINGENERATINGSTATICPAGESValue = newUserEmailEventNameData("Admin Generating Static Pages")
        except JException:
            UserEmailEventNameData_ADMINGENERATINGSTATICPAGESFailed = true
            raise
    elif UserEmailEventNameData_ADMINGENERATINGSTATICPAGESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventNameData")
    UserEmailEventNameData_ADMINGENERATINGSTATICPAGESValue

var UserEmailEventNameData_STOREERROROCCURREDValue: UserEmailEventNameData
var UserEmailEventNameData_STOREERROROCCURREDSet = false
var UserEmailEventNameData_STOREERROROCCURREDFailed = false
proc STOREERROROCCURRED*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_STOREERROROCCURREDSet:
        UserEmailEventNameData_STOREERROROCCURREDSet = true
        try:
            UserEmailEventNameData_STOREERROROCCURREDValue = newUserEmailEventNameData("Store Error Occurred")
        except JException:
            UserEmailEventNameData_STOREERROROCCURREDFailed = true
            raise
    elif UserEmailEventNameData_STOREERROROCCURREDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventNameData")
    UserEmailEventNameData_STOREERROROCCURREDValue

var UserEmailEventNameData_STOREOUTOFMEMORYValue: UserEmailEventNameData
var UserEmailEventNameData_STOREOUTOFMEMORYSet = false
var UserEmailEventNameData_STOREOUTOFMEMORYFailed = false
proc STOREOUTOFMEMORY*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_STOREOUTOFMEMORYSet:
        UserEmailEventNameData_STOREOUTOFMEMORYSet = true
        try:
            UserEmailEventNameData_STOREOUTOFMEMORYValue = newUserEmailEventNameData("Store Out Of Memory Error")
        except JException:
            UserEmailEventNameData_STOREOUTOFMEMORYFailed = true
            raise
    elif UserEmailEventNameData_STOREOUTOFMEMORYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventNameData")
    UserEmailEventNameData_STOREOUTOFMEMORYValue

var UserEmailEventNameData_STORECREATEDValue: UserEmailEventNameData
var UserEmailEventNameData_STORECREATEDSet = false
var UserEmailEventNameData_STORECREATEDFailed = false
proc STORECREATED*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_STORECREATEDSet:
        UserEmailEventNameData_STORECREATEDSet = true
        try:
            UserEmailEventNameData_STORECREATEDValue = newUserEmailEventNameData("Store Created")
        except JException:
            UserEmailEventNameData_STORECREATEDFailed = true
            raise
    elif UserEmailEventNameData_STORECREATEDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventNameData")
    UserEmailEventNameData_STORECREATEDValue

var UserEmailEventNameData_STOREOPENEDValue: UserEmailEventNameData
var UserEmailEventNameData_STOREOPENEDSet = false
var UserEmailEventNameData_STOREOPENEDFailed = false
proc STOREOPENED*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_STOREOPENEDSet:
        UserEmailEventNameData_STOREOPENEDSet = true
        try:
            UserEmailEventNameData_STOREOPENEDValue = newUserEmailEventNameData("Store Opened")
        except JException:
            UserEmailEventNameData_STOREOPENEDFailed = true
            raise
    elif UserEmailEventNameData_STOREOPENEDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventNameData")
    UserEmailEventNameData_STOREOPENEDValue

var UserEmailEventNameData_STORECLOSEDValue: UserEmailEventNameData
var UserEmailEventNameData_STORECLOSEDSet = false
var UserEmailEventNameData_STORECLOSEDFailed = false
proc STORECLOSED*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_STORECLOSEDSet:
        UserEmailEventNameData_STORECLOSEDSet = true
        try:
            UserEmailEventNameData_STORECLOSEDValue = newUserEmailEventNameData("Store Closed")
        except JException:
            UserEmailEventNameData_STORECLOSEDFailed = true
            raise
    elif UserEmailEventNameData_STORECLOSEDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventNameData")
    UserEmailEventNameData_STORECLOSEDValue

var UserEmailEventNameData_STOREGENERATINGSTATICPAGESValue: UserEmailEventNameData
var UserEmailEventNameData_STOREGENERATINGSTATICPAGESSet = false
var UserEmailEventNameData_STOREGENERATINGSTATICPAGESFailed = false
proc STOREGENERATINGSTATICPAGES*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_STOREGENERATINGSTATICPAGESSet:
        UserEmailEventNameData_STOREGENERATINGSTATICPAGESSet = true
        try:
            UserEmailEventNameData_STOREGENERATINGSTATICPAGESValue = newUserEmailEventNameData("Store Generating Static Pages")
        except JException:
            UserEmailEventNameData_STOREGENERATINGSTATICPAGESFailed = true
            raise
    elif UserEmailEventNameData_STOREGENERATINGSTATICPAGESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventNameData")
    UserEmailEventNameData_STOREGENERATINGSTATICPAGESValue

var UserEmailEventNameData_PRODUCTISOUTValue: UserEmailEventNameData
var UserEmailEventNameData_PRODUCTISOUTSet = false
var UserEmailEventNameData_PRODUCTISOUTFailed = false
proc PRODUCTISOUT*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_PRODUCTISOUTSet:
        UserEmailEventNameData_PRODUCTISOUTSet = true
        try:
            UserEmailEventNameData_PRODUCTISOUTValue = newUserEmailEventNameData("Product Is Out")
        except JException:
            UserEmailEventNameData_PRODUCTISOUTFailed = true
            raise
    elif UserEmailEventNameData_PRODUCTISOUTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventNameData")
    UserEmailEventNameData_PRODUCTISOUTValue

var UserEmailEventNameData_PRODUCTISAVAILABLEValue: UserEmailEventNameData
var UserEmailEventNameData_PRODUCTISAVAILABLESet = false
var UserEmailEventNameData_PRODUCTISAVAILABLEFailed = false
proc PRODUCTISAVAILABLE*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_PRODUCTISAVAILABLESet:
        UserEmailEventNameData_PRODUCTISAVAILABLESet = true
        try:
            UserEmailEventNameData_PRODUCTISAVAILABLEValue = newUserEmailEventNameData("Product Is Available")
        except JException:
            UserEmailEventNameData_PRODUCTISAVAILABLEFailed = true
            raise
    elif UserEmailEventNameData_PRODUCTISAVAILABLEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventNameData")
    UserEmailEventNameData_PRODUCTISAVAILABLEValue

var UserEmailEventNameData_PRODUCTISOLDValue: UserEmailEventNameData
var UserEmailEventNameData_PRODUCTISOLDSet = false
var UserEmailEventNameData_PRODUCTISOLDFailed = false
proc PRODUCTISOLD*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_PRODUCTISOLDSet:
        UserEmailEventNameData_PRODUCTISOLDSet = true
        try:
            UserEmailEventNameData_PRODUCTISOLDValue = newUserEmailEventNameData("Product Is Old")
        except JException:
            UserEmailEventNameData_PRODUCTISOLDFailed = true
            raise
    elif UserEmailEventNameData_PRODUCTISOLDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventNameData")
    UserEmailEventNameData_PRODUCTISOLDValue

var UserEmailEventNameData_PRODUCTISONSALEValue: UserEmailEventNameData
var UserEmailEventNameData_PRODUCTISONSALESet = false
var UserEmailEventNameData_PRODUCTISONSALEFailed = false
proc PRODUCTISONSALE*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_PRODUCTISONSALESet:
        UserEmailEventNameData_PRODUCTISONSALESet = true
        try:
            UserEmailEventNameData_PRODUCTISONSALEValue = newUserEmailEventNameData("Product Is On Sale")
        except JException:
            UserEmailEventNameData_PRODUCTISONSALEFailed = true
            raise
    elif UserEmailEventNameData_PRODUCTISONSALEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventNameData")
    UserEmailEventNameData_PRODUCTISONSALEValue

var UserEmailEventNameData_PRODUCTSALEISOVERValue: UserEmailEventNameData
var UserEmailEventNameData_PRODUCTSALEISOVERSet = false
var UserEmailEventNameData_PRODUCTSALEISOVERFailed = false
proc PRODUCTSALEISOVER*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_PRODUCTSALEISOVERSet:
        UserEmailEventNameData_PRODUCTSALEISOVERSet = true
        try:
            UserEmailEventNameData_PRODUCTSALEISOVERValue = newUserEmailEventNameData("Product Sale Is Over")
        except JException:
            UserEmailEventNameData_PRODUCTSALEISOVERFailed = true
            raise
    elif UserEmailEventNameData_PRODUCTSALEISOVERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventNameData")
    UserEmailEventNameData_PRODUCTSALEISOVERValue

var UserEmailEventNameData_ORDERPREPROCESSINGValue: UserEmailEventNameData
var UserEmailEventNameData_ORDERPREPROCESSINGSet = false
var UserEmailEventNameData_ORDERPREPROCESSINGFailed = false
proc ORDERPREPROCESSING*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_ORDERPREPROCESSINGSet:
        UserEmailEventNameData_ORDERPREPROCESSINGSet = true
        try:
            UserEmailEventNameData_ORDERPREPROCESSINGValue = newUserEmailEventNameData(OrderHistoryData.PREPROCESSING)
        except JException:
            UserEmailEventNameData_ORDERPREPROCESSINGFailed = true
            raise
    elif UserEmailEventNameData_ORDERPREPROCESSINGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventNameData")
    UserEmailEventNameData_ORDERPREPROCESSINGValue

var UserEmailEventNameData_ORDERPROCESSINGValue: UserEmailEventNameData
var UserEmailEventNameData_ORDERPROCESSINGSet = false
var UserEmailEventNameData_ORDERPROCESSINGFailed = false
proc ORDERPROCESSING*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_ORDERPROCESSINGSet:
        UserEmailEventNameData_ORDERPROCESSINGSet = true
        try:
            UserEmailEventNameData_ORDERPROCESSINGValue = newUserEmailEventNameData(OrderHistoryData.PROCESSING)
        except JException:
            UserEmailEventNameData_ORDERPROCESSINGFailed = true
            raise
    elif UserEmailEventNameData_ORDERPROCESSINGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventNameData")
    UserEmailEventNameData_ORDERPROCESSINGValue

var UserEmailEventNameData_ORDERCANCELLEDValue: UserEmailEventNameData
var UserEmailEventNameData_ORDERCANCELLEDSet = false
var UserEmailEventNameData_ORDERCANCELLEDFailed = false
proc ORDERCANCELLED*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_ORDERCANCELLEDSet:
        UserEmailEventNameData_ORDERCANCELLEDSet = true
        try:
            UserEmailEventNameData_ORDERCANCELLEDValue = newUserEmailEventNameData(OrderHistoryData.CANCELLED)
        except JException:
            UserEmailEventNameData_ORDERCANCELLEDFailed = true
            raise
    elif UserEmailEventNameData_ORDERCANCELLEDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventNameData")
    UserEmailEventNameData_ORDERCANCELLEDValue

var UserEmailEventNameData_ORDERPARTIALLYSHIPPEDValue: UserEmailEventNameData
var UserEmailEventNameData_ORDERPARTIALLYSHIPPEDSet = false
var UserEmailEventNameData_ORDERPARTIALLYSHIPPEDFailed = false
proc ORDERPARTIALLYSHIPPED*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_ORDERPARTIALLYSHIPPEDSet:
        UserEmailEventNameData_ORDERPARTIALLYSHIPPEDSet = true
        try:
            UserEmailEventNameData_ORDERPARTIALLYSHIPPEDValue = newUserEmailEventNameData(OrderHistoryData.PARTIALLYSHIPPED)
        except JException:
            UserEmailEventNameData_ORDERPARTIALLYSHIPPEDFailed = true
            raise
    elif UserEmailEventNameData_ORDERPARTIALLYSHIPPEDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventNameData")
    UserEmailEventNameData_ORDERPARTIALLYSHIPPEDValue

var UserEmailEventNameData_ORDERSHIPPEDValue: UserEmailEventNameData
var UserEmailEventNameData_ORDERSHIPPEDSet = false
var UserEmailEventNameData_ORDERSHIPPEDFailed = false
proc ORDERSHIPPED*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_ORDERSHIPPEDSet:
        UserEmailEventNameData_ORDERSHIPPEDSet = true
        try:
            UserEmailEventNameData_ORDERSHIPPEDValue = newUserEmailEventNameData(OrderHistoryData.SHIPPED)
        except JException:
            UserEmailEventNameData_ORDERSHIPPEDFailed = true
            raise
    elif UserEmailEventNameData_ORDERSHIPPEDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventNameData")
    UserEmailEventNameData_ORDERSHIPPEDValue

var UserEmailEventNameData_QUOTEREQUESTValue: UserEmailEventNameData
var UserEmailEventNameData_QUOTEREQUESTSet = false
var UserEmailEventNameData_QUOTEREQUESTFailed = false
proc QUOTEREQUEST*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_QUOTEREQUESTSet:
        UserEmailEventNameData_QUOTEREQUESTSet = true
        try:
            UserEmailEventNameData_QUOTEREQUESTValue = newUserEmailEventNameData("Quote Request")
        except JException:
            UserEmailEventNameData_QUOTEREQUESTFailed = true
            raise
    elif UserEmailEventNameData_QUOTEREQUESTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventNameData")
    UserEmailEventNameData_QUOTEREQUESTValue

var UserEmailEventNameData_NEWPASSWORDValue: UserEmailEventNameData
var UserEmailEventNameData_NEWPASSWORDSet = false
var UserEmailEventNameData_NEWPASSWORDFailed = false
proc NEWPASSWORD*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_NEWPASSWORDSet:
        UserEmailEventNameData_NEWPASSWORDSet = true
        try:
            UserEmailEventNameData_NEWPASSWORDValue = newUserEmailEventNameData("New Password")
        except JException:
            UserEmailEventNameData_NEWPASSWORDFailed = true
            raise
    elif UserEmailEventNameData_NEWPASSWORDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class UserEmailEventNameData")
    UserEmailEventNameData_NEWPASSWORDValue


# Java field initializers run after the base initializer
proc initFieldsUserEmailEventNameData(this: UserEmailEventNameData) =
    this.eventNameId = 0
    
    discard

proc initUserEmailEventNameData*(this: UserEmailEventNameData, eventHandlerName: string) =
        this.initFieldsUserEmailEventNameData()
        this.eventHandlerName = eventHandlerName
        this.initNextId()
        UserEmailEventNameData.userNameEvenNameHashMap.put(this.eventHandlerName, this)

proc newUserEmailEventNameData*(eventHandlerName: string): UserEmailEventNameData =
    result = jnewNamed(UserEmailEventNameData(), "org.allbinary.logic.communication.smtp.event.UserEmailEventNameData")
    initUserEmailEventNameData(result, eventHandlerName)

method initNextId*(this: UserEmailEventNameData) {.base.} =
        this.eventNameId = UserEmailEventNameData.nextId
        UserEmailEventNameData.nextId = UserEmailEventNameData.nextId +% 1

method isEvent*(this: UserEmailEventNameData, userEmailEventNameString: string): bool {.base, discardable.} =
        return UserEmailEventNameData.userNameEvenNameHashMap.containsKey(userEmailEventNameString)

proc getInstance*(t: typedesc[UserEmailEventNameData], userEmailEventNameString: string): UserEmailEventNameData {.discardable.} =
        var userEmailEventNameData: UserEmailEventNameData = UserEmailEventNameData(JObject(UserEmailEventNameData.userNameEvenNameHashMap.get(userEmailEventNameString)))
        if (jIsNil(userEmailEventNameData)):
            raise newJException("Exception", "")
        else:
            return userEmailEventNameData

method toString*(this: UserEmailEventNameData): string {.discardable.} =
        return this.eventHandlerName

when defined(jStaticCheck):
    proc jStaticCheckUserEmailEventNameData() {.used.} =
        discard UserEmailEventNameData.getInstance(default(string))
        discard UserEmailEventNameData.userNameEvenNameHashMap
        discard UserEmailEventNameData.INSTALLER
        discard UserEmailEventNameData.EXCEPTION
        discard UserEmailEventNameData.LOGGEDEXCEPTION
        discard UserEmailEventNameData.ERROR
        discard UserEmailEventNameData.OUTOFMEMORY
        discard UserEmailEventNameData.ADMINGENERATINGSTATICPAGES
        discard UserEmailEventNameData.STOREERROROCCURRED
        discard UserEmailEventNameData.STOREOUTOFMEMORY
        discard UserEmailEventNameData.STORECREATED
        discard UserEmailEventNameData.STOREOPENED
        discard UserEmailEventNameData.STORECLOSED
        discard UserEmailEventNameData.STOREGENERATINGSTATICPAGES
        discard UserEmailEventNameData.PRODUCTISOUT
        discard UserEmailEventNameData.PRODUCTISAVAILABLE
        discard UserEmailEventNameData.PRODUCTISOLD
        discard UserEmailEventNameData.PRODUCTISONSALE
        discard UserEmailEventNameData.PRODUCTSALEISOVER
        discard UserEmailEventNameData.ORDERPREPROCESSING
        discard UserEmailEventNameData.ORDERPROCESSING
        discard UserEmailEventNameData.ORDERCANCELLED
        discard UserEmailEventNameData.ORDERPARTIALLYSHIPPED
        discard UserEmailEventNameData.ORDERSHIPPED
        discard UserEmailEventNameData.QUOTEREQUEST
        discard UserEmailEventNameData.NEWPASSWORD


when defined(jClinits):
    proc jclinitUserEmailEventNameData*() =
        discard UserEmailEventNameData.userNameEvenNameHashMap
        discard UserEmailEventNameData.INSTALLER
        discard UserEmailEventNameData.EXCEPTION
        discard UserEmailEventNameData.LOGGEDEXCEPTION
        discard UserEmailEventNameData.ERROR
        discard UserEmailEventNameData.OUTOFMEMORY
        discard UserEmailEventNameData.ADMINGENERATINGSTATICPAGES
        discard UserEmailEventNameData.STOREERROROCCURRED
        discard UserEmailEventNameData.STOREOUTOFMEMORY
        discard UserEmailEventNameData.STORECREATED
        discard UserEmailEventNameData.STOREOPENED
        discard UserEmailEventNameData.STORECLOSED
        discard UserEmailEventNameData.STOREGENERATINGSTATICPAGES
        discard UserEmailEventNameData.PRODUCTISOUT
        discard UserEmailEventNameData.PRODUCTISAVAILABLE
        discard UserEmailEventNameData.PRODUCTISOLD
        discard UserEmailEventNameData.PRODUCTISONSALE
        discard UserEmailEventNameData.PRODUCTSALEISOVER
        discard UserEmailEventNameData.ORDERPREPROCESSING
        discard UserEmailEventNameData.ORDERPROCESSING
        discard UserEmailEventNameData.ORDERCANCELLED
        discard UserEmailEventNameData.ORDERPARTIALLYSHIPPED
        discard UserEmailEventNameData.ORDERSHIPPED
        discard UserEmailEventNameData.QUOTEREQUEST
        discard UserEmailEventNameData.NEWPASSWORD


