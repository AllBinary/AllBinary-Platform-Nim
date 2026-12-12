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
    XmlValidationTransformTag* = ref object of TransformTag
        logUtilOfXmlValidationTransformTag*: LogUtil

proc newXmlValidationTransformTag*(): XmlValidationTransformTag
proc initXmlValidationTransformTag*(this: XmlValidationTransformTag)
method isValid*(this: XmlValidationTransformTag): bool {.discardable.}
method doStartTag*(this: XmlValidationTransformTag): int32 {.discardable.}

import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsXmlValidationTransformTag(this: XmlValidationTransformTag) =
    this.logUtilOfXmlValidationTransformTag = LogUtil.getInstance()
    discard

proc initXmlValidationTransformTag*(this: XmlValidationTransformTag) =
        initTransformTag(this)
        this.initFieldsXmlValidationTransformTag()
        discard

proc newXmlValidationTransformTag*(): XmlValidationTransformTag =
    result = jnewNamed(XmlValidationTransformTag(), "tags.XmlValidationTransformTag")
    initXmlValidationTransformTag(result)

method isValid*(this: XmlValidationTransformTag): bool {.discardable.} =
        try:
            var helperClass: string = jClassName(this.getHelper())
            var `method`: Method = helperClass.getMethod(this.commonStrings.IS_VALID, nil)
            var jresult: bool = jUnboxBoolean(`method`.invoke(this.getHelper(), nil))
            return jresult.booleanValue()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtilOfXmlValidationTransformTag.put(this.commonStrings.EXCEPTION, this, this.commonStrings.IS_VALID, e)
            raise e

method doStartTag*(this: XmlValidationTransformTag): int32 {.discardable.} =
        try:
            this.setHelper()
            if this.isValid():
                jSuperStatement(procCall(TransformTag(this).doStartTag()))
                return this.EVAL_BODY_INCLUDE
            else:
                jSuperStatement(procCall(TransformTag(this).doStartTag()))
                return this.SKIP_BODY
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

when declared(newXmlValidationTransformTagHook0):
    newXmlValidationTransformTagHook0 = proc (): TransformTag = newXmlValidationTransformTag()

