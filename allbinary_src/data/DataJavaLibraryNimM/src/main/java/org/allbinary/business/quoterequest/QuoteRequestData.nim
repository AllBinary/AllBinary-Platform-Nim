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
# package org.allbinary.business.quoterequest

{.warning[UnusedImport]: off.}
import allbinary_java

type
    QuoteRequestData* = ref object of JObject
        ID*: string
        PROJECT_INFO*: string
        CUSTOMER_COMMENTS*: string
        BUDGET*: string
        TIMEFRAME*: string
        COMMENTS*: string

proc newQuoteRequestData*(): QuoteRequestData
proc initQuoteRequestData*(this: QuoteRequestData)
proc getInstance*(t: typedesc[QuoteRequestData]): QuoteRequestData {.discardable.}


var QuoteRequestData_instanceValue: QuoteRequestData
var QuoteRequestData_instanceSet = false
var QuoteRequestData_instanceFailed = false
proc instance*(t: typedesc[QuoteRequestData]): QuoteRequestData =
    if not QuoteRequestData_instanceSet:
        QuoteRequestData_instanceSet = true
        try:
            QuoteRequestData_instanceValue = newQuoteRequestData()
        except JException:
            QuoteRequestData_instanceFailed = true
            raise
    elif QuoteRequestData_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class QuoteRequestData")
    QuoteRequestData_instanceValue


# Java field initializers run after the base initializer
proc initFieldsQuoteRequestData(this: QuoteRequestData) =
    this.ID = "QUOTEREQUEST_ID"
    this.PROJECT_INFO = "QUOTEREQUEST_PROJECT_INFO"
    this.CUSTOMER_COMMENTS = "QUOTEREQUEST_CUSTOMER_COMMENTS"
    this.BUDGET = "QUOTEREQUEST_BUDGET"
    this.TIMEFRAME = "QUOTEREQUEST_TIMEFRAME"
    this.COMMENTS = "QUOTEREQUEST_COMMENTS"
    discard

proc getInstance*(t: typedesc[QuoteRequestData]): QuoteRequestData {.discardable.} =
        return QuoteRequestData.instance

proc initQuoteRequestData*(this: QuoteRequestData) =
        this.initFieldsQuoteRequestData()
        discard

proc newQuoteRequestData*(): QuoteRequestData =
    result = jnewNamed(QuoteRequestData(), "org.allbinary.business.quoterequest.QuoteRequestData")
    initQuoteRequestData(result)

when defined(jStaticCheck):
    proc jStaticCheckQuoteRequestData() {.used.} =
        discard QuoteRequestData.getInstance()
        discard QuoteRequestData.instance


when defined(jClinits):
    proc jclinitQuoteRequestData*() =
        discard QuoteRequestData.instance


