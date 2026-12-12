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
import java/lang/reflect/Method as MethodModule
export MethodModule
import admin/taghelpers/TagHelperFactoryInterface as TagHelperFactoryInterfaceModule
export TagHelperFactoryInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import tags/HelperTag as HelperTagModule
export HelperTagModule

type
    ModifyTag* = ref object of HelperTag
        logUtilOfModifyTag*: LogUtil

proc newModifyTag*(tagHelperFactoryInterface: TagHelperFactoryInterface): ModifyTag
proc initModifyTag*(this: ModifyTag, tagHelperFactoryInterface: TagHelperFactoryInterface)
method insert*(this: ModifyTag): string {.discardable.}
method delete*(this: ModifyTag): string {.discardable.}
method update*(this: ModifyTag): string {.discardable.}
method doStartTag*(this: ModifyTag): int32 {.discardable.}

import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsModifyTag(this: ModifyTag) =
    this.logUtilOfModifyTag = LogUtil.getInstance()
    discard

proc initModifyTag*(this: ModifyTag, tagHelperFactoryInterface: TagHelperFactoryInterface) =
        initHelperTag(this, tagHelperFactoryInterface)
        this.initFieldsModifyTag()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
            this.logUtilOfModifyTag.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)

proc newModifyTag*(tagHelperFactoryInterface: TagHelperFactoryInterface): ModifyTag =
    result = jnewNamed(ModifyTag(), "tags.ModifyTag")
    initModifyTag(result, tagHelperFactoryInterface)

method insert*(this: ModifyTag): string {.discardable.} =
        try:
            var helperClass: string = jClassName(this.getHelper())
            var `method`: Method = helperClass.getMethod("insert", nil)
            var jresult: string = jCastString(`method`.invoke(this.getHelper(), nil))
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to insert"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtilOfModifyTag.put(this.commonStrings.EXCEPTION, this, "insert()", e)
            return error

method delete*(this: ModifyTag): string {.discardable.} =
        try:
            var helperClass: string = jClassName(this.getHelper())
            var `method`: Method = helperClass.getMethod(this.commonStrings.delete, nil)
            var jresult: string = jCastString(`method`.invoke(this.getHelper(), nil))
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to delete"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtilOfModifyTag.put(this.commonStrings.EXCEPTION, this, "delete()", e)
            return error

method update*(this: ModifyTag): string {.discardable.} =
        try:
            var helperClass: string = jClassName(this.getHelper())
            var `method`: Method = helperClass.getMethod("update", nil)
            var jresult: string = jCastString(`method`.invoke(this.getHelper(), nil))
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to update"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtilOfModifyTag.put(this.commonStrings.EXCEPTION, this, "update()", e)
            return error

method doStartTag*(this: ModifyTag): int32 {.discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                var request: HttpServletRequest = HttpServletRequest(JObject(this.pageContext.getRequest()))
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("Command: ")
                stringBuffer.append(this.getCommand())
                stringBuffer.append(" Request URI: ")
                stringBuffer.append(request.getRequestURI())
                this.logUtilOfModifyTag.putF(stringBuffer.toString(), this, this.tagStrings.DO_START_TAG)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                discard
            if (not jIsNil(this.getCommand())):
                this.setHelper()
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                if this.getCommand().compareTo(commonStrings.INSERT) == 0:
                    var output: string = this.insert()
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT):
                        this.pageContext.getOut().print(jstr(output) & jstr("<br />"))
                elif this.getCommand().compareTo(commonStrings.DELETE) == 0:
                    var output: string = this.delete()
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT):
                        this.pageContext.getOut().print(jstr(output) & jstr("<br />"))
                elif this.getCommand().compareTo(commonStrings.UPDATE) == 0:
                    var output: string = this.update()
                    if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT):
                        this.pageContext.getOut().print(jstr(output) & jstr("<br />"))
            return this.EVAL_BODY_INCLUDE
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e)
                return HelperTag.SKIP_BODY
            else:
                let e = jexception
                AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
                return HelperTag.SKIP_BODY

when declared(newModifyTagHook1):
    newModifyTagHook1 = proc (tagHelperFactoryInterface: TagHelperFactoryInterface): HelperTag = newModifyTag(tagHelperFactoryInterface)

