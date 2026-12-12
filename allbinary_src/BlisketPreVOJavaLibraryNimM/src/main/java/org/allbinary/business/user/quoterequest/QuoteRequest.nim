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
# package org.allbinary.business.user.quoterequest

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Long as LongModule
export LongModule
import java/lang/Boolean as BooleanModule
export BooleanModule
import java/util/Calendar as CalendarModule
export CalendarModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/util/BasicArrayList as BasicArrayListModule
export BasicArrayListModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    QuoteRequest* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        id*: string
        userName*: string
        projectInfo*: string
        userComments*: string
        budget*: string
        timeFrame*: string
        comments*: string

proc newQuoteRequest*(userName: string, request: HttpServletRequest): QuoteRequest
proc newQuoteRequest*(hashMap: HashMap): QuoteRequest
proc initQuoteRequest*(this: QuoteRequest, userName: string, request: HttpServletRequest)
proc initQuoteRequest*(this: QuoteRequest, hashMap: HashMap)
method isValid*(this: QuoteRequest): bool {.base, discardable.}
method validationInfo*(this: QuoteRequest): string {.base, discardable.}
method toVector*(this: QuoteRequest): BasicArrayList {.base, discardable.}
method toHashMap*(this: QuoteRequest): HashMap {.base, discardable.}
method setUserName*(this: QuoteRequest, value: string) {.base.}
method setProjectInfo*(this: QuoteRequest, value: string) {.base.}
method setUserComments*(this: QuoteRequest, value: string) {.base.}
method setBudget*(this: QuoteRequest, value: string) {.base.}
method setTimeFrame*(this: QuoteRequest, value: string) {.base.}
method setComments*(this: QuoteRequest, value: string) {.base.}
method getUserName*(this: QuoteRequest): string {.base, discardable.}
method getProjectInfo*(this: QuoteRequest): string {.base, discardable.}
method getUserComments*(this: QuoteRequest): string {.base, discardable.}
method getBudget*(this: QuoteRequest): string {.base, discardable.}
method getTimeFrame*(this: QuoteRequest): string {.base, discardable.}
method getComments*(this: QuoteRequest): string {.base, discardable.}

import org/allbinary/util/BasicArrayListD as BasicArrayListDModule
export BasicArrayListDModule
import org/allbinary/business/entry/EntryData as EntryDataModule
export EntryDataModule
import org/allbinary/business/quoterequest/QuoteRequestData as QuoteRequestDataModule
export QuoteRequestDataModule
import org/allbinary/business/user/UserData as UserDataModule
export UserDataModule
import org/allbinary/data/generator/QuoteRequestIdGenerator as QuoteRequestIdGeneratorModule
export QuoteRequestIdGeneratorModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/communication/sql/AbSqlData as AbSqlDataModule
export AbSqlDataModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsQuoteRequest(this: QuoteRequest) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    this.userName = ""
    this.projectInfo = ""
    this.userComments = ""
    this.budget = ""
    this.timeFrame = ""
    this.comments = ""
    discard

proc initQuoteRequest*(this: QuoteRequest, userName: string, request: HttpServletRequest) =
        this.initFieldsQuoteRequest()
        var quoteRequestData: QuoteRequestData = QuoteRequestData.getInstance()
        this.id = newQuoteRequestIdGenerator().getNext()
        this.setUserName(userName)
        this.setProjectInfo(jCastString(request.getParameter(quoteRequestData.PROJECT_INFO)))
        this.setUserComments(jCastString(request.getParameter(quoteRequestData.CUSTOMER_COMMENTS)))
        this.setBudget(jCastString(request.getParameter(quoteRequestData.BUDGET)))
        this.setTimeFrame(jCastString(request.getParameter(quoteRequestData.TIMEFRAME)))
        this.setComments(jCastString(request.getParameter(quoteRequestData.COMMENTS)))
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER):
            this.logUtil.putF(jstr("Created with: ") & jstr(this.toHashMap()), this, this.commonStrings.CONSTRUCTOR)

proc newQuoteRequest*(userName: string, request: HttpServletRequest): QuoteRequest =
    result = jnewNamed(QuoteRequest(), "org.allbinary.business.user.quoterequest.QuoteRequest")
    initQuoteRequest(result, userName, request)

proc initQuoteRequest*(this: QuoteRequest, hashMap: HashMap) =
        this.initFieldsQuoteRequest()
        var quoteRequestData: QuoteRequestData = QuoteRequestData.getInstance()
        this.id = jCastString(hashMap.get(quoteRequestData.ID))
        this.setUserName(jCastString(hashMap.get(UserData.USERNAME)))
        this.setProjectInfo(jCastString(hashMap.get(quoteRequestData.PROJECT_INFO)))
        this.setUserComments(jCastString(hashMap.get(quoteRequestData.CUSTOMER_COMMENTS)))
        this.setBudget(jCastString(hashMap.get(quoteRequestData.BUDGET)))
        this.setTimeFrame(jCastString(hashMap.get(quoteRequestData.TIMEFRAME)))
        this.setComments(jCastString(hashMap.get(quoteRequestData.COMMENTS)))
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER):
            this.logUtil.putF(jstr("Created with: ") & jstr(this.toHashMap()), this, this.commonStrings.CONSTRUCTOR)

proc newQuoteRequest*(hashMap: HashMap): QuoteRequest =
    result = jnewNamed(QuoteRequest(), "org.allbinary.business.user.quoterequest.QuoteRequest")
    initQuoteRequest(result, hashMap)

method isValid*(this: QuoteRequest): bool {.base, discardable.} =
        try:
            var valid: bool = true
            if (jIsNil(this.userName)) or jLength(this.userName) < 4 or jLength(this.userName) > 250:
                valid = false
            if (jIsNil(this.projectInfo)) or jLength(this.projectInfo) < 0 or jLength(this.projectInfo) > AbSqlData.MAXBLOB:
                valid = false
            if (jIsNil(this.userComments)) or jLength(this.userComments) < 0 or jLength(this.userComments) > AbSqlData.MAXBLOB:
                valid = false
            if (jIsNil(this.budget)) or jLength(this.budget) < 0 or jLength(this.budget) > AbSqlData.MAXBLOB:
                valid = false
            if (jIsNil(this.timeFrame)) or jLength(this.timeFrame) < 0 or jLength(this.timeFrame) > AbSqlData.MAXBLOB:
                valid = false
            if (jIsNil(this.comments)) or jLength(this.comments) < 0 or jLength(this.comments) > AbSqlData.MAXBLOB:
                valid = false
            return valid
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to validate form", this, this.commonStrings.IS_VALID, e)
            return false

method validationInfo*(this: QuoteRequest): string {.base, discardable.} =
        try:
            var stringBuffer: StringMaker = newStringMaker()
            if (jIsNil(this.userName)) or jLength(this.userName) < 4 or jLength(this.userName) > 250:
                stringBuffer.append("Please enter a User Name with more than 4 characters.<br>")
            if (jIsNil(this.projectInfo)) or jLength(this.projectInfo) < 0 or jLength(this.projectInfo) > AbSqlData.MAXBLOB:
                stringBuffer.append(jstr(jstr("Please enter Project Info with less than ") & jstr(AbSqlData.MAXBLOB)) & jstr(" characters.<br>"))
            if (jIsNil(this.userComments)) or jLength(this.userComments) < 0 or jLength(this.userComments) > AbSqlData.MAXBLOB:
                stringBuffer.append(jstr(jstr("Please enter User Comments with less than ") & jstr(AbSqlData.MAXBLOB)) & jstr(" characters.<br>"))
            if (jIsNil(this.budget)) or jLength(this.budget) < 0 or jLength(this.budget) > AbSqlData.MAXBLOB:
                stringBuffer.append(jstr(jstr("Please enter Budget with less than ") & jstr(AbSqlData.MAXBLOB)) & jstr(" characters.<br>"))
            if (jIsNil(this.timeFrame)) or jLength(this.timeFrame) < 0 or jLength(this.timeFrame) > AbSqlData.MAXBLOB:
                stringBuffer.append(jstr(jstr("Please enter time frame with less than ") & jstr(AbSqlData.MAXBLOB)) & jstr(" characters.<br>"))
            if (jIsNil(this.comments)) or jLength(this.comments) < 0 or jLength(this.comments) > AbSqlData.MAXBLOB:
                stringBuffer.append(jstr(jstr("Please enter comments with less than ") & jstr(AbSqlData.MAXBLOB)) & jstr(" characters.<br>"))
            return stringBuffer.toString()
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR):
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e)
            return "Error Validating Form"

method toVector*(this: QuoteRequest): BasicArrayList {.base, discardable.} =
        var values: BasicArrayList = newBasicArrayListD()
        values.add(this.id)
        values.add(this.userName)
        values.add(this.projectInfo)
        values.add(this.userComments)
        values.add(this.budget)
        values.add(this.timeFrame)
        values.add(this.comments)
        var calendar: Calendar = Calendar.getInstance()
        var time: string = jNewString(calendar.getTimeInMillis().toString())
        values.add(time)
        values.add(time)
        return values

method toHashMap*(this: QuoteRequest): HashMap {.base, discardable.} =
        var quoteRequestData: QuoteRequestData = QuoteRequestData.getInstance()
        var values: HashMap = StdUtil.getInstance().createHashMap()
        values.put(UserData.USERNAME, this.userName)
        values.put(quoteRequestData.PROJECT_INFO, this.projectInfo)
        values.put(quoteRequestData.CUSTOMER_COMMENTS, this.userComments)
        values.put(quoteRequestData.BUDGET, this.budget)
        values.put(quoteRequestData.TIMEFRAME, this.timeFrame)
        values.put(quoteRequestData.COMMENTS, this.comments)
        var calendar: Calendar = Calendar.getInstance()
        var time: string = jNewString(calendar.getTimeInMillis().toString())
        values.put(EntryData.getInstance().LASTMODIFIED, time)
        return values

method setUserName*(this: QuoteRequest, value: string) {.base.} =
        this.userName = value

method setProjectInfo*(this: QuoteRequest, value: string) {.base.} =
        this.projectInfo = value

method setUserComments*(this: QuoteRequest, value: string) {.base.} =
        this.userComments = value

method setBudget*(this: QuoteRequest, value: string) {.base.} =
        this.budget = value

method setTimeFrame*(this: QuoteRequest, value: string) {.base.} =
        this.timeFrame = value

method setComments*(this: QuoteRequest, value: string) {.base.} =
        this.comments = value
        let stringUtil: StringUtil = StringUtil.getInstance()
        if (jIsNil(this.comments)):
            this.comments = stringUtil.EMPTY_STRING

method getUserName*(this: QuoteRequest): string {.base, discardable.} =
        return this.userName

method getProjectInfo*(this: QuoteRequest): string {.base, discardable.} =
        return this.projectInfo

method getUserComments*(this: QuoteRequest): string {.base, discardable.} =
        return this.userComments

method getBudget*(this: QuoteRequest): string {.base, discardable.} =
        return this.budget

method getTimeFrame*(this: QuoteRequest): string {.base, discardable.} =
        return this.timeFrame

method getComments*(this: QuoteRequest): string {.base, discardable.} =
        return this.comments

