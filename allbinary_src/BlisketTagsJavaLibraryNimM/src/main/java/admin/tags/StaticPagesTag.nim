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
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import admin/tags/TableTag as TableTagModule
export TableTagModule

type
    StaticPagesTag* = ref object of TableTag
        logUtilOfStaticPagesTag*: LogUtil
        xslFile*: string

proc newStaticPagesTag*(): StaticPagesTag
proc initStaticPagesTag*(this: StaticPagesTag)
method setXsl*(this: StaticPagesTag, value: string)
method generateStaticPages*(this: StaticPagesTag): string {.discardable.}
method makePublic*(this: StaticPagesTag): string {.discardable.}
method doStartTag*(this: StaticPagesTag): int32 {.discardable.}

import admin/taghelpers/StaticPagesHelperFactory as StaticPagesHelperFactoryModule
export StaticPagesHelperFactoryModule
import admin/taghelpers/StaticPagesRequestHelperFactory as StaticPagesRequestHelperFactoryModule
export StaticPagesRequestHelperFactoryModule
import org/allbinary/logic/communication/http/request/AbResponseHandler as AbResponseHandlerModule
export AbResponseHandlerModule
import org/allbinary/logic/control/search/SearchData as SearchDataModule
export SearchDataModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/logic/visual/transform/info/TransformInfoData as TransformInfoDataModule
export TransformInfoDataModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsStaticPagesTag(this: StaticPagesTag) =
    this.logUtilOfStaticPagesTag = LogUtil.getInstance()
    this.xslFile = ""
    discard

proc initStaticPagesTag*(this: StaticPagesTag) =
        initTableTag(this)
        this.initFieldsStaticPagesTag()
        this.setTagHelperFactory(newStaticPagesHelperFactory())
        this.setTagRequestHelperFactory(newStaticPagesRequestHelperFactory())

proc newStaticPagesTag*(): StaticPagesTag =
    result = jnewNamed(StaticPagesTag(), "admin.tags.StaticPagesTag")
    initStaticPagesTag(result)

method setXsl*(this: StaticPagesTag, value: string) =
        this.xslFile = value

method generateStaticPages*(this: StaticPagesTag): string {.discardable.} =
        try:
            var anyType: JObject = newStaticPagesRequestHelperFactory().getInstance(this.getPropertiesHashMap(), this.pageContext)
            var helperClass: string = jClassName(anyType)
            var `method`: Method = helperClass.getMethod("generateStaticPages", nil)
            var jresult: string = jCastString(`method`.invoke(anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                var error: string = "Failed to generate staticpages table"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtilOfStaticPagesTag.put(this.commonStrings.EXCEPTION, this, "generateStaticPages()", e)
                return error

method makePublic*(this: StaticPagesTag): string {.discardable.} =
        try:
            var anyType: JObject = newStaticPagesRequestHelperFactory().getInstance(this.getPropertiesHashMap(), this.pageContext)
            var helperClass: string = jClassName(anyType)
            var `method`: Method = helperClass.getMethod("makePublic", nil)
            var jresult: string = jCastString(`method`.invoke(anyType, nil))
            return jresult
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                raise e
            else:
                let e = jexception
                var error: string = "Failed to makePublic"
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                    this.logUtilOfStaticPagesTag.put(this.commonStrings.EXCEPTION, this, "makePublic()", e)
                return error

method doStartTag*(this: StaticPagesTag): int32 {.discardable.} =
        try:
            if this.isEnabled():
                if (not jIsNil(this.getCommand())):
                    if this.getCommand().compareTo(SearchData.GENERATESTATICPAGES) == 0:
                        this.getPropertiesHashMap().put(TransformInfoData.getInstance().TEMPLATEFILENAME, this.xslFile)
                        let output: string = this.generateStaticPages()
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT):
                            this.pageContext.getOut().print(output)
                    elif this.getCommand().compareTo(SearchData.MAKEPUBLIC) == 0:
                        let output: string = this.makePublic()
                        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT):
                            this.pageContext.getOut().print(output)
                    else:
                        return procCall(TableTag(this).doStartTag())
            return TableTag.SKIP_BODY
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e)
                return TableTag.SKIP_BODY
            else:
                let e = jexception
                AbResponseHandler.sendJspTagRedirect(this.pageContext, e)
                return TableTag.SKIP_BODY

when declared(newStaticPagesTagHook0):
    newStaticPagesTagHook0 = proc (): TableTag = newStaticPagesTag()

