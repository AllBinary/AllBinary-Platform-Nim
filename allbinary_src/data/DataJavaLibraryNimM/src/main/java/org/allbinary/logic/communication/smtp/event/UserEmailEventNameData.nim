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
proc nextId*(t: typedesc[UserEmailEventNameData]): int32 =
    if not UserEmailEventNameData_nextIdSet:
        UserEmailEventNameData_nextIdSet = true
        UserEmailEventNameData_nextIdValue = 0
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
proc userNameEvenNameHashMap*(t: typedesc[UserEmailEventNameData]): HashMap =
    if not UserEmailEventNameData_userNameEvenNameHashMapSet:
        UserEmailEventNameData_userNameEvenNameHashMapSet = true
        UserEmailEventNameData_userNameEvenNameHashMapValue = StdUtil.getInstance().createHashMap()
    UserEmailEventNameData_userNameEvenNameHashMapValue
proc `userNameEvenNameHashMap=`*(t: typedesc[UserEmailEventNameData], value: HashMap) =
    UserEmailEventNameData_userNameEvenNameHashMapSet = true
    UserEmailEventNameData_userNameEvenNameHashMapValue = value

var UserEmailEventNameData_INSTALLERValue: UserEmailEventNameData
var UserEmailEventNameData_INSTALLERSet = false
proc INSTALLER*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_INSTALLERSet:
        UserEmailEventNameData_INSTALLERSet = true
        UserEmailEventNameData_INSTALLERValue = newUserEmailEventNameData("Installer")
    UserEmailEventNameData_INSTALLERValue

var UserEmailEventNameData_EXCEPTIONValue: UserEmailEventNameData
var UserEmailEventNameData_EXCEPTIONSet = false
proc EXCEPTION*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_EXCEPTIONSet:
        UserEmailEventNameData_EXCEPTIONSet = true
        UserEmailEventNameData_EXCEPTIONValue = newUserEmailEventNameData("Exception")
    UserEmailEventNameData_EXCEPTIONValue

var UserEmailEventNameData_LOGGEDEXCEPTIONValue: UserEmailEventNameData
var UserEmailEventNameData_LOGGEDEXCEPTIONSet = false
proc LOGGEDEXCEPTION*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_LOGGEDEXCEPTIONSet:
        UserEmailEventNameData_LOGGEDEXCEPTIONSet = true
        UserEmailEventNameData_LOGGEDEXCEPTIONValue = newUserEmailEventNameData("Logged Exception")
    UserEmailEventNameData_LOGGEDEXCEPTIONValue

var UserEmailEventNameData_ERRORValue: UserEmailEventNameData
var UserEmailEventNameData_ERRORSet = false
proc ERROR*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_ERRORSet:
        UserEmailEventNameData_ERRORSet = true
        UserEmailEventNameData_ERRORValue = newUserEmailEventNameData("Error")
    UserEmailEventNameData_ERRORValue

var UserEmailEventNameData_OUTOFMEMORYValue: UserEmailEventNameData
var UserEmailEventNameData_OUTOFMEMORYSet = false
proc OUTOFMEMORY*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_OUTOFMEMORYSet:
        UserEmailEventNameData_OUTOFMEMORYSet = true
        UserEmailEventNameData_OUTOFMEMORYValue = newUserEmailEventNameData("Out Of Memory Error")
    UserEmailEventNameData_OUTOFMEMORYValue

var UserEmailEventNameData_ADMINGENERATINGSTATICPAGESValue: UserEmailEventNameData
var UserEmailEventNameData_ADMINGENERATINGSTATICPAGESSet = false
proc ADMINGENERATINGSTATICPAGES*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_ADMINGENERATINGSTATICPAGESSet:
        UserEmailEventNameData_ADMINGENERATINGSTATICPAGESSet = true
        UserEmailEventNameData_ADMINGENERATINGSTATICPAGESValue = newUserEmailEventNameData("Admin Generating Static Pages")
    UserEmailEventNameData_ADMINGENERATINGSTATICPAGESValue

var UserEmailEventNameData_STOREERROROCCURREDValue: UserEmailEventNameData
var UserEmailEventNameData_STOREERROROCCURREDSet = false
proc STOREERROROCCURRED*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_STOREERROROCCURREDSet:
        UserEmailEventNameData_STOREERROROCCURREDSet = true
        UserEmailEventNameData_STOREERROROCCURREDValue = newUserEmailEventNameData("Store Error Occurred")
    UserEmailEventNameData_STOREERROROCCURREDValue

var UserEmailEventNameData_STOREOUTOFMEMORYValue: UserEmailEventNameData
var UserEmailEventNameData_STOREOUTOFMEMORYSet = false
proc STOREOUTOFMEMORY*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_STOREOUTOFMEMORYSet:
        UserEmailEventNameData_STOREOUTOFMEMORYSet = true
        UserEmailEventNameData_STOREOUTOFMEMORYValue = newUserEmailEventNameData("Store Out Of Memory Error")
    UserEmailEventNameData_STOREOUTOFMEMORYValue

var UserEmailEventNameData_STORECREATEDValue: UserEmailEventNameData
var UserEmailEventNameData_STORECREATEDSet = false
proc STORECREATED*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_STORECREATEDSet:
        UserEmailEventNameData_STORECREATEDSet = true
        UserEmailEventNameData_STORECREATEDValue = newUserEmailEventNameData("Store Created")
    UserEmailEventNameData_STORECREATEDValue

var UserEmailEventNameData_STOREOPENEDValue: UserEmailEventNameData
var UserEmailEventNameData_STOREOPENEDSet = false
proc STOREOPENED*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_STOREOPENEDSet:
        UserEmailEventNameData_STOREOPENEDSet = true
        UserEmailEventNameData_STOREOPENEDValue = newUserEmailEventNameData("Store Opened")
    UserEmailEventNameData_STOREOPENEDValue

var UserEmailEventNameData_STORECLOSEDValue: UserEmailEventNameData
var UserEmailEventNameData_STORECLOSEDSet = false
proc STORECLOSED*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_STORECLOSEDSet:
        UserEmailEventNameData_STORECLOSEDSet = true
        UserEmailEventNameData_STORECLOSEDValue = newUserEmailEventNameData("Store Closed")
    UserEmailEventNameData_STORECLOSEDValue

var UserEmailEventNameData_STOREGENERATINGSTATICPAGESValue: UserEmailEventNameData
var UserEmailEventNameData_STOREGENERATINGSTATICPAGESSet = false
proc STOREGENERATINGSTATICPAGES*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_STOREGENERATINGSTATICPAGESSet:
        UserEmailEventNameData_STOREGENERATINGSTATICPAGESSet = true
        UserEmailEventNameData_STOREGENERATINGSTATICPAGESValue = newUserEmailEventNameData("Store Generating Static Pages")
    UserEmailEventNameData_STOREGENERATINGSTATICPAGESValue

var UserEmailEventNameData_PRODUCTISOUTValue: UserEmailEventNameData
var UserEmailEventNameData_PRODUCTISOUTSet = false
proc PRODUCTISOUT*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_PRODUCTISOUTSet:
        UserEmailEventNameData_PRODUCTISOUTSet = true
        UserEmailEventNameData_PRODUCTISOUTValue = newUserEmailEventNameData("Product Is Out")
    UserEmailEventNameData_PRODUCTISOUTValue

var UserEmailEventNameData_PRODUCTISAVAILABLEValue: UserEmailEventNameData
var UserEmailEventNameData_PRODUCTISAVAILABLESet = false
proc PRODUCTISAVAILABLE*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_PRODUCTISAVAILABLESet:
        UserEmailEventNameData_PRODUCTISAVAILABLESet = true
        UserEmailEventNameData_PRODUCTISAVAILABLEValue = newUserEmailEventNameData("Product Is Available")
    UserEmailEventNameData_PRODUCTISAVAILABLEValue

var UserEmailEventNameData_PRODUCTISOLDValue: UserEmailEventNameData
var UserEmailEventNameData_PRODUCTISOLDSet = false
proc PRODUCTISOLD*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_PRODUCTISOLDSet:
        UserEmailEventNameData_PRODUCTISOLDSet = true
        UserEmailEventNameData_PRODUCTISOLDValue = newUserEmailEventNameData("Product Is Old")
    UserEmailEventNameData_PRODUCTISOLDValue

var UserEmailEventNameData_PRODUCTISONSALEValue: UserEmailEventNameData
var UserEmailEventNameData_PRODUCTISONSALESet = false
proc PRODUCTISONSALE*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_PRODUCTISONSALESet:
        UserEmailEventNameData_PRODUCTISONSALESet = true
        UserEmailEventNameData_PRODUCTISONSALEValue = newUserEmailEventNameData("Product Is On Sale")
    UserEmailEventNameData_PRODUCTISONSALEValue

var UserEmailEventNameData_PRODUCTSALEISOVERValue: UserEmailEventNameData
var UserEmailEventNameData_PRODUCTSALEISOVERSet = false
proc PRODUCTSALEISOVER*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_PRODUCTSALEISOVERSet:
        UserEmailEventNameData_PRODUCTSALEISOVERSet = true
        UserEmailEventNameData_PRODUCTSALEISOVERValue = newUserEmailEventNameData("Product Sale Is Over")
    UserEmailEventNameData_PRODUCTSALEISOVERValue

var UserEmailEventNameData_ORDERPREPROCESSINGValue: UserEmailEventNameData
var UserEmailEventNameData_ORDERPREPROCESSINGSet = false
proc ORDERPREPROCESSING*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_ORDERPREPROCESSINGSet:
        UserEmailEventNameData_ORDERPREPROCESSINGSet = true
        UserEmailEventNameData_ORDERPREPROCESSINGValue = newUserEmailEventNameData(OrderHistoryData.PREPROCESSING)
    UserEmailEventNameData_ORDERPREPROCESSINGValue

var UserEmailEventNameData_ORDERPROCESSINGValue: UserEmailEventNameData
var UserEmailEventNameData_ORDERPROCESSINGSet = false
proc ORDERPROCESSING*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_ORDERPROCESSINGSet:
        UserEmailEventNameData_ORDERPROCESSINGSet = true
        UserEmailEventNameData_ORDERPROCESSINGValue = newUserEmailEventNameData(OrderHistoryData.PROCESSING)
    UserEmailEventNameData_ORDERPROCESSINGValue

var UserEmailEventNameData_ORDERCANCELLEDValue: UserEmailEventNameData
var UserEmailEventNameData_ORDERCANCELLEDSet = false
proc ORDERCANCELLED*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_ORDERCANCELLEDSet:
        UserEmailEventNameData_ORDERCANCELLEDSet = true
        UserEmailEventNameData_ORDERCANCELLEDValue = newUserEmailEventNameData(OrderHistoryData.CANCELLED)
    UserEmailEventNameData_ORDERCANCELLEDValue

var UserEmailEventNameData_ORDERPARTIALLYSHIPPEDValue: UserEmailEventNameData
var UserEmailEventNameData_ORDERPARTIALLYSHIPPEDSet = false
proc ORDERPARTIALLYSHIPPED*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_ORDERPARTIALLYSHIPPEDSet:
        UserEmailEventNameData_ORDERPARTIALLYSHIPPEDSet = true
        UserEmailEventNameData_ORDERPARTIALLYSHIPPEDValue = newUserEmailEventNameData(OrderHistoryData.PARTIALLYSHIPPED)
    UserEmailEventNameData_ORDERPARTIALLYSHIPPEDValue

var UserEmailEventNameData_ORDERSHIPPEDValue: UserEmailEventNameData
var UserEmailEventNameData_ORDERSHIPPEDSet = false
proc ORDERSHIPPED*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_ORDERSHIPPEDSet:
        UserEmailEventNameData_ORDERSHIPPEDSet = true
        UserEmailEventNameData_ORDERSHIPPEDValue = newUserEmailEventNameData(OrderHistoryData.SHIPPED)
    UserEmailEventNameData_ORDERSHIPPEDValue

var UserEmailEventNameData_QUOTEREQUESTValue: UserEmailEventNameData
var UserEmailEventNameData_QUOTEREQUESTSet = false
proc QUOTEREQUEST*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_QUOTEREQUESTSet:
        UserEmailEventNameData_QUOTEREQUESTSet = true
        UserEmailEventNameData_QUOTEREQUESTValue = newUserEmailEventNameData("Quote Request")
    UserEmailEventNameData_QUOTEREQUESTValue

var UserEmailEventNameData_NEWPASSWORDValue: UserEmailEventNameData
var UserEmailEventNameData_NEWPASSWORDSet = false
proc NEWPASSWORD*(t: typedesc[UserEmailEventNameData]): UserEmailEventNameData =
    if not UserEmailEventNameData_NEWPASSWORDSet:
        UserEmailEventNameData_NEWPASSWORDSet = true
        UserEmailEventNameData_NEWPASSWORDValue = newUserEmailEventNameData("New Password")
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
    result = UserEmailEventNameData()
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


