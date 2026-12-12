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
import admin/taghelpers/TagHelperFactoryInterface as TagHelperFactoryInterfaceModule
export TagHelperFactoryInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import tags/transform/info/TransformInfoTag as TransformInfoTagModule
export TransformInfoTagModule

type
    TransformTag* = ref object of TransformInfoTag
        logUtilOfTransformTag*: LogUtil

proc newTransformTag*(): TransformTag
proc newTransformTag*(tagHelperFactoryInterface: TagHelperFactoryInterface): TransformTag
proc initTransformTag*(this: TransformTag)
proc initTransformTag*(this: TransformTag, tagHelperFactoryInterface: TagHelperFactoryInterface)
method view*(this: TransformTag): string {.discardable.}
method doStartTag*(this: TransformTag): int32 {.discardable.}

import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import taghelpers/ViewHelperFactory as ViewHelperFactoryModule
export ViewHelperFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsTransformTag(this: TransformTag) =
    this.logUtilOfTransformTag = LogUtil.getInstance()
    discard

proc initTransformTag*(this: TransformTag) =
        initTransformInfoTag(this, newViewHelperFactory())
        this.initFieldsTransformTag()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
            this.logUtilOfTransformTag.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)

proc newTransformTag*(): TransformTag =
    result = jnewNamed(TransformTag(), "tags.TransformTag")
    initTransformTag(result)

proc initTransformTag*(this: TransformTag, tagHelperFactoryInterface: TagHelperFactoryInterface) =
        initTransformInfoTag(this, tagHelperFactoryInterface)
        this.initFieldsTransformTag()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
            this.logUtilOfTransformTag.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)

proc newTransformTag*(tagHelperFactoryInterface: TagHelperFactoryInterface): TransformTag =
    result = jnewNamed(TransformTag(), "tags.TransformTag")
    initTransformTag(result, tagHelperFactoryInterface)

method view*(this: TransformTag): string {.discardable.} =
        try:
            var jresult: string = jCastString(jClassName(this.getHelper()).getMethod("view", nil).invoke(this.getHelper(), nil))
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR):
                this.logUtilOfTransformTag.put(this.commonStrings.EXCEPTION, this, "view()", e)
            raise e

method doStartTag*(this: TransformTag): int32 {.discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                this.logUtilOfTransformTag.putF(jstr("Creating with: \n") & jstr(this.getPropertiesHashMap().toString()), this, this.tagStrings.DO_START_TAG)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("ViewTag Start For: ")
                stringBuffer.append(this.getName())
                stringBuffer.append("\nViewFile: ")
                stringBuffer.append(this.getObjectFile())
                this.logUtilOfTransformTag.putF(stringBuffer.toString(), this, this.tagStrings.DO_START_TAG)
            this.setHelper()
            this.pageContext.getOut().print(this.view())
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                this.logUtilOfTransformTag.putF("Tag End", this, this.tagStrings.DO_START_TAG)
            return TransformInfoTag.SKIP_BODY
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e)
                return TransformInfoTag.SKIP_BODY
            else:
                let e = jexception
                AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
                return TransformInfoTag.SKIP_BODY

when declared(newTransformTagHook0):
    newTransformTagHook0 = proc (): TransformInfoTag = newTransformTag()

when declared(newTransformTagHook1):
    newTransformTagHook1 = proc (tagHelperFactoryInterface: TagHelperFactoryInterface): TransformInfoTag = newTransformTag(tagHelperFactoryInterface)

