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
# package tags

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/lang/reflect/Method as MethodModule
export MethodModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import tags/TransformTag as TransformTagModule
export TransformTagModule

type
    ValidationTransformTag* = ref object of TransformTag
        logUtilOfValidationTransformTag*: LogUtil
        xslFile*: string
        logic*: bool

proc newValidationTransformTag*(): ValidationTransformTag
proc initValidationTransformTag*(this: ValidationTransformTag)
method setXsl*(this: ValidationTransformTag, value: string)
method setLogic*(this: ValidationTransformTag, logic: bool)
method isValid*(this: ValidationTransformTag): bool {.discardable.}
method validationInfo*(this: ValidationTransformTag): string {.discardable.}
method doStartTag*(this: ValidationTransformTag): int32 {.discardable.}
method doEndTag*(this: ValidationTransformTag): int32 {.discardable.}

import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import taghelpers/ValidatedViewHelperFactory as ValidatedViewHelperFactoryModule
export ValidatedViewHelperFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsValidationTransformTag(this: ValidationTransformTag) =
    this.logUtilOfValidationTransformTag = LogUtil.getInstance()
    this.xslFile = ""
    
    discard

proc initValidationTransformTag*(this: ValidationTransformTag) =
        initTransformTag(this, newValidatedViewHelperFactory())
        this.initFieldsValidationTransformTag()
        this.logic = true

proc newValidationTransformTag*(): ValidationTransformTag =
    result = jnewNamed(ValidationTransformTag(), "tags.ValidationTransformTag")
    initValidationTransformTag(result)

method setXsl*(this: ValidationTransformTag, value: string) =
        this.xslFile = value
        this.setTemplateFile(this.xslFile)

method setLogic*(this: ValidationTransformTag, logic: bool) =
        this.logic = logic

method isValid*(this: ValidationTransformTag): bool {.discardable.} =
        try:
            var helperClass: string = jClassName(this.getHelper())
            var `method`: Method = helperClass.getMethod(this.commonStrings.IS_VALID, nil)
            var jresult: bool = jUnboxBoolean(`method`.invoke(this.getHelper(), nil))
            return jresult.booleanValue()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtilOfValidationTransformTag.put(this.commonStrings.EXCEPTION, this, this.commonStrings.IS_VALID, e)
            raise e

method validationInfo*(this: ValidationTransformTag): string {.discardable.} =
        try:
            var addressHelperClass: string = jClassName(this.getHelper())
            var `method`: Method = addressHelperClass.getMethod("validationInfo", nil)
            var jresult: string = jCastString(`method`.invoke(this.getHelper(), nil))
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtilOfValidationTransformTag.put(this.commonStrings.EXCEPTION, this, "validationInfo()", e)
            raise e

method doStartTag*(this: ValidationTransformTag): int32 {.discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                var stringBuffer: StringMaker = newStringMaker()
                var request: HttpServletRequest = HttpServletRequest(JObject(this.pageContext.getRequest()))
                stringBuffer.append("ValidationViewTag Start For: ")
                stringBuffer.append(this.getName())
                stringBuffer.append("\nView FIle: ")
                stringBuffer.append(this.getObjectFile())
                stringBuffer.append("\nRequest URI: ")
                stringBuffer.append(request.getRequestURI())
                this.logUtilOfValidationTransformTag.putF(stringBuffer.toString(), this, this.tagStrings.DO_START_TAG)
            this.setHelper()
            if this.isValid():
                jSuperStatement(procCall(TransformTag(this).doStartTag()))
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                    var stringBuffer: StringMaker = newStringMaker()
                    stringBuffer.append("View File: ")
                    stringBuffer.append(this.getObjectFile())
                    stringBuffer.append("\nLogic includes body if true=")
                    stringBuffer.appendboolean(this.logic)
                    this.logUtilOfValidationTransformTag.putF(stringBuffer.toString(), this, this.tagStrings.DO_START_TAG)
                if this.logic:
                    return TransformTag.EVAL_BODY_INCLUDE
                else:
                    return TransformTag.SKIP_BODY
            else:
                this.pageContext.getOut().print(this.validationInfo())
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                    var stringBuffer: StringMaker = newStringMaker()
                    stringBuffer.append("View File: ")
                    stringBuffer.append(this.getObjectFile())
                    stringBuffer.append("\nisValid()=false")
                    stringBuffer.append("\nLogic skips body if true=")
                    stringBuffer.appendboolean(this.logic)
                    this.logUtilOfValidationTransformTag.putF(stringBuffer.toString(), this, this.tagStrings.DO_START_TAG)
                if this.logic:
                    return TransformTag.SKIP_BODY
                else:
                    return TransformTag.EVAL_BODY_INCLUDE
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e)
                return TransformTag.SKIP_BODY
            else:
                let e = jexception
                AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
                return TransformTag.SKIP_BODY

method doEndTag*(this: ValidationTransformTag): int32 {.discardable.} =
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
            this.logUtilOfValidationTransformTag.putF("Tag Ended", this, "doEndTag")
        this.logic = true
        return procCall(TransformTag(this).doEndTag())

when declared(newValidationTransformTagHook0):
    newValidationTransformTagHook0 = proc (): TransformTag = newValidationTransformTag()

