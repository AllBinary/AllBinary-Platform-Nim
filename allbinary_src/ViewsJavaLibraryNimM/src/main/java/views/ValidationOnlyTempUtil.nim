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
# package views

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/control/validate/ValidationComponentInterface as ValidationComponentInterfaceModule
export ValidationComponentInterfaceModule

#Replace when validation node is added
type
    ValidationOnlyTempUtil* = ref object of JObject
        logUtil*: LogUtil

proc newValidationOnlyTempUtil*(): ValidationOnlyTempUtil
proc initValidationOnlyTempUtil*(this: ValidationOnlyTempUtil)
proc getInstance*(t: typedesc[ValidationOnlyTempUtil]): ValidationOnlyTempUtil {.discardable.}
method view*(this: ValidationOnlyTempUtil, validationComponentInterface: ValidationComponentInterface): string {.base, discardable.}

import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule

var ValidationOnlyTempUtil_instanceValue: ValidationOnlyTempUtil
var ValidationOnlyTempUtil_instanceSet = false
var ValidationOnlyTempUtil_instanceFailed = false
proc instance*(t: typedesc[ValidationOnlyTempUtil]): ValidationOnlyTempUtil =
    if not ValidationOnlyTempUtil_instanceSet:
        ValidationOnlyTempUtil_instanceSet = true
        try:
            ValidationOnlyTempUtil_instanceValue = newValidationOnlyTempUtil()
        except JException:
            ValidationOnlyTempUtil_instanceFailed = true
            raise
    elif ValidationOnlyTempUtil_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class ValidationOnlyTempUtil")
    ValidationOnlyTempUtil_instanceValue


# Java field initializers run after the base initializer
proc initFieldsValidationOnlyTempUtil(this: ValidationOnlyTempUtil) =
    this.logUtil = LogUtil.getInstance()
    discard

proc getInstance*(t: typedesc[ValidationOnlyTempUtil]): ValidationOnlyTempUtil {.discardable.} =
        return ValidationOnlyTempUtil.instance

proc initValidationOnlyTempUtil*(this: ValidationOnlyTempUtil) =
        this.initFieldsValidationOnlyTempUtil()
        discard

proc newValidationOnlyTempUtil*(): ValidationOnlyTempUtil =
    result = jnewNamed(ValidationOnlyTempUtil(), "views.ValidationOnlyTempUtil")
    initValidationOnlyTempUtil(result)

method view*(this: ValidationOnlyTempUtil, validationComponentInterface: ValidationComponentInterface): string {.base, discardable.} =
        let commonStrings: CommonStrings = CommonStrings.getInstance()
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW):
                this.logUtil.putF(jstr("View Name: ") & jstr(validationComponentInterface.getTransformInfoInterface().getName()), this, "view()")
            return StringUtil.getInstance().EMPTY_STRING
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtil.put(commonStrings.EXCEPTION, this, "view()", e)
            raise e

when defined(jStaticCheck):
    proc jStaticCheckValidationOnlyTempUtil() {.used.} =
        discard ValidationOnlyTempUtil.getInstance()
        discard ValidationOnlyTempUtil.instance


when defined(jClinits):
    proc jclinitValidationOnlyTempUtil*() =
        discard ValidationOnlyTempUtil.instance


