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
# package admin.tags

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import java/lang/reflect/Method as MethodModule
export MethodModule
import admin/taghelpers/TagHelperFactoryInterface as TagHelperFactoryInterfaceModule
export TagHelperFactoryInterfaceModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import tags/PropertiesTag as PropertiesTagModule
export PropertiesTagModule

type
    TableTag* = ref object of PropertiesTag
        logUtilOfTableTag*: LogUtil
        enabled*: string
        tagHelperFactoryInterface*: TagHelperFactoryInterface
        tagRequestHelperFactoryInterface*: TagHelperFactoryInterface
        requestObject*: JObject
        current*: int32
        total*: int32

proc newTableTag*(): TableTag
proc initTableTag*(this: TableTag)
method setIsSelected*(this: TableTag, enabled: string)
method isEnabled*(this: TableTag): bool {.discardable.}
method setTagHelperFactory*(this: TableTag, tagHelperFactoryInterface: TagHelperFactoryInterface)
method getTagHelperFactoryInterface*(this: TableTag): TagHelperFactoryInterface {.discardable.}
method setTagRequestHelperFactory*(this: TableTag, tagHelperFactoryInterface: TagHelperFactoryInterface)
method getTagRequestHelperFactoryInterface*(this: TableTag): TagHelperFactoryInterface {.discardable.}
method setCurrent*(this: TableTag, current: int32)
method getCurrent*(this: TableTag): int32 {.discardable.}
method setTotal*(this: TableTag, total: int32)
method getTotal*(this: TableTag): int32 {.discardable.}
method drop*(this: TableTag): string {.discardable.}
method create*(this: TableTag): string {.discardable.}
method restore*(this: TableTag): string {.discardable.}
method backup*(this: TableTag): string {.discardable.}
method insert*(this: TableTag): string {.discardable.}
method delete*(this: TableTag): string {.discardable.}
method update*(this: TableTag): string {.discardable.}
method doStartTag*(this: TableTag): int32 {.discardable.}

import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/communication/sql/SqlStrings as SqlStringsModule
export SqlStringsModule
import org/allbinary/logic/java/bool/BooleanUtil as BooleanUtilModule
export BooleanUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/globals/GLOBALS2 as GLOBALS2Module
export GLOBALS2Module
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsTableTag(this: TableTag) =
    this.logUtilOfTableTag = LogUtil.getInstance()
    this.enabled = ""
    
    
    
    this.current = 0
    this.total = 0
    discard

proc initTableTag*(this: TableTag) =
        initPropertiesTag(this)
        this.initFieldsTableTag()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
            this.logUtilOfTableTag.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR)

proc newTableTag*(): TableTag =
    result = jnewNamed(TableTag(), "admin.tags.TableTag")
    initTableTag(result)

method setIsSelected*(this: TableTag, enabled: string) =
        this.enabled = enabled

method isEnabled*(this: TableTag): bool {.discardable.} =
        if (not StringValidationUtil.getInstance().isEmpty(this.enabled)):
            if BooleanUtil.getInstance().getFromString(this.enabled) or jCompareTo(this.enabled, "on") == 0:
                return true
        return false

method setTagHelperFactory*(this: TableTag, tagHelperFactoryInterface: TagHelperFactoryInterface) =
        this.tagHelperFactoryInterface = tagHelperFactoryInterface

method getTagHelperFactoryInterface*(this: TableTag): TagHelperFactoryInterface {.discardable.} =
        return this.tagHelperFactoryInterface

method setTagRequestHelperFactory*(this: TableTag, tagHelperFactoryInterface: TagHelperFactoryInterface) =
        this.tagRequestHelperFactoryInterface = tagHelperFactoryInterface

method getTagRequestHelperFactoryInterface*(this: TableTag): TagHelperFactoryInterface {.discardable.} =
        return this.tagRequestHelperFactoryInterface

method setCurrent*(this: TableTag, current: int32) =
        this.current = current

method getCurrent*(this: TableTag): int32 {.discardable.} =
        return this.current

method setTotal*(this: TableTag, total: int32) =
        this.total = total

method getTotal*(this: TableTag): int32 {.discardable.} =
        return this.total

method drop*(this: TableTag): string {.discardable.} =
        try:
            let anyType: JObject = this.getTagHelperFactoryInterface().getInstance(this.getPropertiesHashMap(), this.pageContext)
            var addressHelperClass: string = jClassName(anyType)
            var `method`: Method = addressHelperClass.getMethod("drop", nil)
            var jresult: string = jCastString(`method`.invoke(anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to drop table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtilOfTableTag.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e)
            return error

method create*(this: TableTag): string {.discardable.} =
        try:
            let anyType: JObject = this.getTagHelperFactoryInterface().getInstance(this.getPropertiesHashMap(), this.pageContext)
            var addressHelperClass: string = jClassName(anyType)
            var `method`: Method = addressHelperClass.getMethod("create", nil)
            var jresult: string = jCastString(`method`.invoke(anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to create table"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtilOfTableTag.put(this.commonStrings.EXCEPTION, this, "create()", e)
            return error

method restore*(this: TableTag): string {.discardable.} =
        try:
            let anyType: JObject = this.getTagHelperFactoryInterface().getInstance(this.getPropertiesHashMap(), this.pageContext)
            var addressHelperClass: string = jClassName(anyType)
            var `method`: Method = addressHelperClass.getMethod("restore", nil)
            var jresult: string = jCastString(`method`.invoke(anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to restore backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtilOfTableTag.put(this.commonStrings.EXCEPTION, this, "restore()", e)
            return error

method backup*(this: TableTag): string {.discardable.} =
        try:
            let anyType: JObject = this.getTagHelperFactoryInterface().getInstance(this.getPropertiesHashMap(), this.pageContext)
            var addressHelperClass: string = jClassName(anyType)
            var `method`: Method = addressHelperClass.getMethod("backup", nil)
            var jresult: string = jCastString(`method`.invoke(anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to make backup"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtilOfTableTag.put(this.commonStrings.EXCEPTION, this, "backup()", e)
            return error

method insert*(this: TableTag): string {.discardable.} =
        try:
            var helperClass: string = jClassName(this.requestObject)
            var `method`: Method = helperClass.getMethod("insert", nil)
            var jresult: string = jCastString(`method`.invoke(this.requestObject, nil))
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to insert"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtilOfTableTag.put(this.commonStrings.EXCEPTION, this, "insert()", e)
            return error

method delete*(this: TableTag): string {.discardable.} =
        try:
            var helperClass: string = jClassName(this.requestObject)
            var `method`: Method = helperClass.getMethod(this.commonStrings.delete, nil)
            var jresult: string = jCastString(`method`.invoke(this.requestObject, nil))
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to delete"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtilOfTableTag.put(this.commonStrings.EXCEPTION, this, "delete()", e)
            return error

method update*(this: TableTag): string {.discardable.} =
        try:
            var helperClass: string = jClassName(this.requestObject)
            var `method`: Method = helperClass.getMethod("update", nil)
            var jresult: string = jCastString(`method`.invoke(this.requestObject, nil))
            return jresult
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to update"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtilOfTableTag.put(this.commonStrings.EXCEPTION, this, "update()", e)
            return error

method doStartTag*(this: TableTag): int32 {.discardable.} =
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                var request: HttpServletRequest = HttpServletRequest(JObject(this.pageContext.getRequest()))
                var stringBuffer: StringMaker = newStringMaker()
                stringBuffer.append("TableTag Helper: ")
                stringBuffer.append(jClassName(this.getTagHelperFactoryInterface()))
                stringBuffer.append(" Request URI: ")
                stringBuffer.append(request.getRequestURI())
                this.logUtilOfTableTag.putF(stringBuffer.toString(), this, this.tagStrings.DO_START_TAG)
            if (not jIsNil(this.getTagRequestHelperFactoryInterface())):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                    this.logUtilOfTableTag.putF(jstr("TableTag RequestHelper: ") & jstr(jClassName(this.getTagRequestHelperFactoryInterface())), this, this.tagStrings.DO_START_TAG)
            else:
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                    this.logUtilOfTableTag.putF("TableTag RequestHelper: null", this, this.tagStrings.DO_START_TAG)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG):
                this.logUtilOfTableTag.putF(jstr("TableTag this.getCommand(): ") & jstr(this.getCommand()), this, this.tagStrings.DO_START_TAG)
            if this.isEnabled():
                if (not jIsNil(this.getCommand())):
                    if this.getCommand().compareTo(this.commonStrings.INSERT) == 0 or this.getCommand().compareTo(SqlStrings.getInstance().INSERT_INTO) == 0 or this.getCommand().compareTo(this.commonStrings.DELETE) == 0 or this.getCommand().compareTo(this.commonStrings.UPDATE) == 0 or this.getCommand().compareTo(SqlStrings.getInstance().UPDATE) == 0:
                        this.requestObject = this.getTagRequestHelperFactoryInterface().getInstance(this.getPropertiesHashMap(), this.pageContext)
                    if this.getCommand().compareTo(this.commonStrings.INSERT) == 0 or this.getCommand().compareTo(SqlStrings.getInstance().INSERT_INTO) == 0:
                        this.insert()
                        discard
                    elif this.getCommand().compareTo(this.commonStrings.DELETE) == 0:
                        this.delete()
                        discard
                    elif this.getCommand().compareTo(this.commonStrings.UPDATE) == 0 or this.getCommand().compareTo(SqlStrings.getInstance().UPDATE) == 0:
                        this.update()
                    if this.getCommand().compareTo(GLOBALS2.BACKUP) == 0:
                        var output: string = this.backup()
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT):
                            this.pageContext.getOut().print(jstr(output) & jstr("<br />"))
                        return PropertiesTag.SKIP_BODY
                    elif this.getCommand().compareTo(GLOBALS2.RESTORE) == 0:
                        this.getPropertiesHashMap().put("current", this.getCurrent())
                        this.getPropertiesHashMap().put("total", this.getTotal())
                        var output: string = this.restore()
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT):
                            this.pageContext.getOut().print(jstr(output) & jstr("<br />"))
                        return PropertiesTag.SKIP_BODY
                    elif this.getCommand().compareTo(this.commonStrings.DROP) == 0:
                        var output: string = this.drop()
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT):
                            this.pageContext.getOut().print(jstr(output) & jstr("<br />"))
                        return PropertiesTag.SKIP_BODY
                    elif this.getCommand().compareTo(this.commonStrings.CREATE) == 0:
                        var output: string = this.create()
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT):
                            this.pageContext.getOut().print(jstr(output) & jstr("<br />"))
                        return PropertiesTag.SKIP_BODY
                    elif this.getCommand().compareTo(this.commonStrings.INSERT) == 0:
                        var output: string = this.insert()
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT):
                            this.pageContext.getOut().print(jstr(output) & jstr("<br />"))
                    elif this.getCommand().compareTo(this.commonStrings.DELETE) == 0:
                        var output: string = this.delete()
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT):
                            this.pageContext.getOut().print(jstr(output) & jstr("<br />"))
                    elif this.getCommand().compareTo(this.commonStrings.UPDATE) == 0:
                        var output: string = this.update()
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT):
                            this.pageContext.getOut().print(jstr(output) & jstr("<br />"))
            return PropertiesTag.EVAL_BODY_INCLUDE
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e)
                return PropertiesTag.SKIP_BODY
            else:
                let e = jexception
                AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
                return PropertiesTag.SKIP_BODY

when declared(newTableTagHook0):
    newTableTagHook0 = proc (): PropertiesTag = newTableTag()

