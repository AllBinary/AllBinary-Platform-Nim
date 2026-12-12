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
# package admin.taghelpers

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import java/util/Calendar as CalendarModule
export CalendarModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/business/user/commerce/inventory/item/BasicItemData as BasicItemDataModule
export BasicItemDataModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import admin/taghelpers/ModifyTable as ModifyTableModule
export ModifyTableModule

type
    XmlOptionItemsRequestHelper* = ref object of ModifyTable
        logUtil*: LogUtil
        basicItemData*: BasicItemData
        request*: HttpServletRequest
        id*: string
        xmlFileStatus*: string
        optionXmlFile*: string
        timeEntered*: string
        lastModified*: string

proc newXmlOptionItemsRequestHelper*(hashMap: HashMap, pageContext: PageContext): XmlOptionItemsRequestHelper
proc initXmlOptionItemsRequestHelper*(this: XmlOptionItemsRequestHelper, hashMap: HashMap, pageContext: PageContext)
method getFormData*(this: XmlOptionItemsRequestHelper) {.base.}
method getHashMap*(this: XmlOptionItemsRequestHelper): HashMap {.base, discardable.}
method insert*(this: XmlOptionItemsRequestHelper): string {.discardable.}
method delete*(this: XmlOptionItemsRequestHelper): string {.discardable.}
method update*(this: XmlOptionItemsRequestHelper): string {.discardable.}

import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/user/commerce/inventory/item/option/XmlOptionItemData as XmlOptionItemDataModule
export XmlOptionItemDataModule
import org/allbinary/data/tables/user/commerce/inventory/item/options/XmlOptionItemsEntityFactory as XmlOptionItemsEntityFactoryModule
export XmlOptionItemsEntityFactoryModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsXmlOptionItemsRequestHelper(this: XmlOptionItemsRequestHelper) =
    this.logUtil = LogUtil.getInstance()
    this.basicItemData = BasicItemData.getInstance()
    
    this.id = ""
    this.xmlFileStatus = ""
    this.optionXmlFile = ""
    this.timeEntered = ""
    this.lastModified = ""
    discard

proc initXmlOptionItemsRequestHelper*(this: XmlOptionItemsRequestHelper, hashMap: HashMap, pageContext: PageContext) =
        initModifyTable(this)
        this.initFieldsXmlOptionItemsRequestHelper()
        this.request = HttpServletRequest(JObject(pageContext.getRequest()))
        this.getFormData()

proc newXmlOptionItemsRequestHelper*(hashMap: HashMap, pageContext: PageContext): XmlOptionItemsRequestHelper =
    result = jnewNamed(XmlOptionItemsRequestHelper(), "admin.taghelpers.XmlOptionItemsRequestHelper")
    initXmlOptionItemsRequestHelper(result, hashMap, pageContext)

method getFormData*(this: XmlOptionItemsRequestHelper) {.base.} =
        this.id = this.request.getParameter(this.basicItemData.ID)
        this.xmlFileStatus = this.request.getParameter(XmlOptionItemData.XML_FILE_STATUS)
        this.optionXmlFile = this.request.getParameter(XmlOptionItemData.OPTION_XML_FILE)
        this.timeEntered = this.request.getParameter(EntryData.getInstance().TIMECREATED)
        this.lastModified = this.request.getParameter(EntryData.getInstance().LASTMODIFIED)

method getHashMap*(this: XmlOptionItemsRequestHelper): HashMap {.base, discardable.} =
        var values: HashMap = StdUtil.getInstance().createHashMap()
        values.put(this.basicItemData.ID, this.id)
        values.put(XmlOptionItemData.XML_FILE_STATUS, this.xmlFileStatus)
        values.put(XmlOptionItemData.OPTION_XML_FILE, this.optionXmlFile)
        var calendar: Calendar = Calendar.getInstance()
        var time: string = jNewString(calendar.getTimeInMillis().toString())
        values.put(EntryData.getInstance().LASTMODIFIED, time)
        return values

method insert*(this: XmlOptionItemsRequestHelper): string {.discardable.} =
        try:
            var calendar: Calendar = Calendar.getInstance()
            var time: string = jNewString(calendar.getTimeInMillis().toString())
            var values: BasicArrayList = newBasicArrayListD()
            values.add(this.id)
            values.add(this.xmlFileStatus)
            values.add(this.optionXmlFile)
            values.add(time)
            values.add(time)
            XmlOptionItemsEntityFactory.getInstance().getXmlOptionItemsEntityInstance().insert(values)
            var success: string = jstr(jstr("Successfully inserted ") & jstr(this.id)) & jstr(" into items table")
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "insert()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = jstr(jstr("Failed to insert ") & jstr(this.id)) & jstr(" into items table")
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "inserts()", e)
            return error

method delete*(this: XmlOptionItemsRequestHelper): string {.discardable.} =
        try:
            XmlOptionItemsEntityFactory.getInstance().getXmlOptionItemsEntityInstance().delete(this.id)
            var success: string = "Successfully deleted"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(success, this, "delete()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = "Failed to delete"
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "delete()", e)
            return error

method update*(this: XmlOptionItemsRequestHelper): string {.discardable.} =
        try:
            var success: string = "Update Successful"
            var values: HashMap = this.getHashMap()
            XmlOptionItemsEntityFactory.getInstance().getXmlOptionItemsEntityInstance().update(values)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS):
                this.logUtil.putF(newStringMaker().append(this.id).append(CommonSeps.getInstance().SPACE).append(success).toString(), this, "update()")
            return success
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            var error: string = jstr("Failed to update: ") & jstr(this.id)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e)
            return error

when declared(newXmlOptionItemsRequestHelperHook2):
    newXmlOptionItemsRequestHelperHook2 = proc (hashMap: HashMap, pageContext: PageContext): ModifyTable = newXmlOptionItemsRequestHelper(hashMap, pageContext)

