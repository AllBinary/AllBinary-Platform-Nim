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
import java/lang/reflect/Method as MethodModule
export MethodModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import tags/CustomTagSupport as CustomTagSupportModule
export CustomTagSupportModule

type
    BasicTextEmailTag* = ref object of CustomTagSupport
        logUtil*: LogUtil
        subject*: string
        body*: string

proc newBasicTextEmailTag*(): BasicTextEmailTag
proc initBasicTextEmailTag*(this: BasicTextEmailTag)
method setSubject*(this: BasicTextEmailTag, value: string)
method setBody*(this: BasicTextEmailTag, value: string)
method send*(this: BasicTextEmailTag): string {.discardable.}
method doStartTag*(this: BasicTextEmailTag): int32 {.discardable.}

import admin/taghelpers/BasicTextEmailHelperFactory as BasicTextEmailHelperFactoryModule
export BasicTextEmailHelperFactoryModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsBasicTextEmailTag(this: BasicTextEmailTag) =
    this.logUtil = LogUtil.getInstance()
    this.subject = ""
    this.body = ""
    discard

proc initBasicTextEmailTag*(this: BasicTextEmailTag) =
        initCustomTagSupport(this)
        this.initFieldsBasicTextEmailTag()
        discard

proc newBasicTextEmailTag*(): BasicTextEmailTag =
    result = jnewNamed(BasicTextEmailTag(), "admin.tags.BasicTextEmailTag")
    initBasicTextEmailTag(result)

method setSubject*(this: BasicTextEmailTag, value: string) =
        this.subject = value

method setBody*(this: BasicTextEmailTag, value: string) =
        this.body = value

method send*(this: BasicTextEmailTag): string {.discardable.} =
        try:
            var propertiesHashMap: HashMap = StdUtil.getInstance().createHashMap()
            propertiesHashMap.put("Subject", this.subject)
            propertiesHashMap.put("Body", this.body)
            var anyType: JObject = newBasicTextEmailHelperFactory().getInstance(propertiesHashMap, this.pageContext)
            var `method`: Method = jClassName(anyType).getMethod("send", nil)
            `method`.invoke(anyType, nil)
            return "Email Sent"
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to Send Email."
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "send()", e)
            return error

method doStartTag*(this: BasicTextEmailTag): int32 {.discardable.} =
        try:
            this.pageContext.getOut().print(this.send())
            return CustomTagSupport.SKIP_BODY
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
            return CustomTagSupport.SKIP_BODY

when declared(newBasicTextEmailTagHook0):
    newBasicTextEmailTagHook0 = proc (): CustomTagSupport = newBasicTextEmailTag()

