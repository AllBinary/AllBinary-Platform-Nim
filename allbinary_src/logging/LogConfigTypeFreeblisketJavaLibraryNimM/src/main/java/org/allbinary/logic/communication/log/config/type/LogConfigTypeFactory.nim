#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config.type

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/config/type/LogConfigType as LogConfigTypeModule
export LogConfigTypeModule

type
    LogConfigTypeFactory* = ref object of JObject
        NO_DESCRIPTION*: string
        AUTHENTICATION*: LogConfigType
        AUTHENTICATIONERROR*: LogConfigType
        CATEGORY*: LogConfigType
        CATEGORYERROR*: LogConfigType
        CRYPT*: LogConfigType
        CRYPTERROR*: LogConfigType
        EMAILLOGGING*: LogConfigType
        EMAILLOGGINGERROR*: LogConfigType
        ENTITYFACTORYERROR*: LogConfigType
        NETBEANS_MODULE*: LogConfigType
        NETBEANS_MODULE_ERROR*: LogConfigType
        FACTORYERROR*: LogConfigType
        FILE*: LogConfigType
        FILEERROR*: LogConfigType
        HTTP*: LogConfigType
        HTTPERROR*: LogConfigType
        HTTPREQUEST*: LogConfigType
        HTTPREQUESTERROR*: LogConfigType
        IDLOGGING*: LogConfigType
        JSPEXTRAOUTPUT*: LogConfigType
        JSPTAGEXTRAOUTPUT*: LogConfigType
        JSPTAG*: LogConfigType
        JSPTAGERROR*: LogConfigType
        LICENSING*: LogConfigType
        LICENSINGERROR*: LogConfigType
        LOADER*: LogConfigType
        LOADERERROR*: LogConfigType
        OS*: LogConfigType
        OSERROR*: LogConfigType
        PAYMENT*: LogConfigType
        PAYMENTERROR*: LogConfigType
        PRELOADER*: LogConfigType
        PRELOADERERROR*: LogConfigType
        PRODUCTSEARCHLOGGING*: LogConfigType
        PRODUCTSEARCHLOGGINGERROR*: LogConfigType
        SERVLET*: LogConfigType
        SERVLETERROR*: LogConfigType
        SHIPPINGERROR*: LogConfigType
        SQLLOGGINGERROR*: LogConfigType
        SQLLOGGING*: LogConfigType
        SQLTAGS*: LogConfigType
        SQLTAGSERROR*: LogConfigType
        STYLE*: LogConfigType
        STYLEERROR*: LogConfigType
        TAGHELPER*: LogConfigType
        TAGHELPERERROR*: LogConfigType
        TAGHELPERFACTORY*: LogConfigType
        TAGHELPERFACTORYERROR*: LogConfigType
        TAX*: LogConfigType
        TAXERROR*: LogConfigType
        VALIDATION*: LogConfigType
        VALIDATIONERROR*: LogConfigType
        VIEW*: LogConfigType
        VIEWERROR*: LogConfigType
        VIEWFACTORYERROR*: LogConfigType
        WORKFLOW*: LogConfigType
        WORKFLOWERROR*: LogConfigType
        XMLLOGGING*: LogConfigType
        XMLLOGGINGERROR*: LogConfigType
        XSLLOGGING*: LogConfigType
        XSLLOGGINGERROR*: LogConfigType
        REPLACE*: LogConfigType
        REPLACE_INFO*: LogConfigType
        REPLACEERROR*: LogConfigType
        SQLLOGGINGPOOL*: LogConfigType
        SQLLOGGINGPOOLERROR*: LogConfigType
        STATICPAGEGENERATIONLOGGING*: LogConfigType
        STATICPAGEGENERATIONLOGGINGERROR*: LogConfigType

proc newLogConfigTypeFactory*(): LogConfigTypeFactory
proc initLogConfigTypeFactory*(this: LogConfigTypeFactory)
proc getInstance*(t: typedesc[LogConfigTypeFactory]): LogConfigTypeFactory {.discardable.}

import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

var LogConfigTypeFactory_instanceValue: LogConfigTypeFactory
var LogConfigTypeFactory_instanceSet = false
var LogConfigTypeFactory_instanceFailed = false
proc instance*(t: typedesc[LogConfigTypeFactory]): LogConfigTypeFactory =
    if not LogConfigTypeFactory_instanceSet:
        LogConfigTypeFactory_instanceSet = true
        try:
            LogConfigTypeFactory_instanceValue = newLogConfigTypeFactory()
        except JException:
            LogConfigTypeFactory_instanceFailed = true
            raise
    elif LogConfigTypeFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class LogConfigTypeFactory")
    LogConfigTypeFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsLogConfigTypeFactory(this: LogConfigTypeFactory) =
    this.NO_DESCRIPTION = "No Description"
    this.AUTHENTICATION = newLogConfigType("Authentication", this.NO_DESCRIPTION)
    this.AUTHENTICATIONERROR = newLogConfigType("Authentication Error", this.NO_DESCRIPTION)
    this.CATEGORY = newLogConfigType("Category", this.NO_DESCRIPTION)
    this.CATEGORYERROR = newLogConfigType("Category Error", this.NO_DESCRIPTION)
    this.CRYPT = newLogConfigType("Crypt", this.NO_DESCRIPTION)
    this.CRYPTERROR = newLogConfigType("Crypt Error", this.NO_DESCRIPTION)
    this.EMAILLOGGING = newLogConfigType("Email", this.NO_DESCRIPTION)
    this.EMAILLOGGINGERROR = newLogConfigType("Email Error", this.NO_DESCRIPTION)
    this.ENTITYFACTORYERROR = newLogConfigType("Entity Factory Error", this.NO_DESCRIPTION)
    this.NETBEANS_MODULE = newLogConfigType("NetBeans Module", this.NO_DESCRIPTION)
    this.NETBEANS_MODULE_ERROR = newLogConfigType("NetBeans Module Error", this.NO_DESCRIPTION)
    this.FACTORYERROR = newLogConfigType("General Factory Error", this.NO_DESCRIPTION)
    this.FILE = newLogConfigType("File", this.NO_DESCRIPTION)
    this.FILEERROR = newLogConfigType("File Error", this.NO_DESCRIPTION)
    this.HTTP = newLogConfigType("HTTP", this.NO_DESCRIPTION)
    this.HTTPERROR = newLogConfigType("HTTP Error", this.NO_DESCRIPTION)
    this.HTTPREQUEST = newLogConfigType("Http Request", this.NO_DESCRIPTION)
    this.HTTPREQUESTERROR = newLogConfigType("Http Request Error", this.NO_DESCRIPTION)
    this.IDLOGGING = newLogConfigType("ID Logging", this.NO_DESCRIPTION)
    this.JSPEXTRAOUTPUT = newLogConfigType("JSP Extra Output", this.NO_DESCRIPTION)
    this.JSPTAGEXTRAOUTPUT = newLogConfigType("JSP Tag Extra Output", this.NO_DESCRIPTION)
    this.JSPTAG = newLogConfigType("JSP Tag", this.NO_DESCRIPTION)
    this.JSPTAGERROR = newLogConfigType("JSP Tag Error", this.NO_DESCRIPTION)
    this.LICENSING = newLogConfigType("Licensing", this.NO_DESCRIPTION)
    this.LICENSINGERROR = newLogConfigType("Licensing Error", this.NO_DESCRIPTION)
    this.LOADER = newLogConfigType("Loader", this.NO_DESCRIPTION)
    this.LOADERERROR = newLogConfigType("Loader Error", this.NO_DESCRIPTION)
    this.OS = newLogConfigType("OS", this.NO_DESCRIPTION)
    this.OSERROR = newLogConfigType("OS Error", this.NO_DESCRIPTION)
    this.PAYMENT = newLogConfigType("Payment", this.NO_DESCRIPTION)
    this.PAYMENTERROR = newLogConfigType("Payment Error", this.NO_DESCRIPTION)
    this.PRELOADER = newLogConfigType("PreLoader", this.NO_DESCRIPTION)
    this.PRELOADERERROR = newLogConfigType("PreLoader Error", this.NO_DESCRIPTION)
    this.PRODUCTSEARCHLOGGING = newLogConfigType("Product Search Logging", this.NO_DESCRIPTION)
    this.PRODUCTSEARCHLOGGINGERROR = newLogConfigType("Product Search Logging Error", this.NO_DESCRIPTION)
    this.SERVLET = newLogConfigType("Servlet", this.NO_DESCRIPTION)
    this.SERVLETERROR = newLogConfigType("Servlet Error", this.NO_DESCRIPTION)
    this.SHIPPINGERROR = newLogConfigType("Shipping Error", this.NO_DESCRIPTION)
    this.SQLLOGGINGERROR = newLogConfigType("SQL Error", this.NO_DESCRIPTION)
    this.SQLLOGGING = newLogConfigType("SQL Logging", this.NO_DESCRIPTION)
    this.SQLTAGS = newLogConfigType("SQL Tag Logging", this.NO_DESCRIPTION)
    this.SQLTAGSERROR = newLogConfigType("SQL Tag Error", this.NO_DESCRIPTION)
    this.STYLE = newLogConfigType("Style", this.NO_DESCRIPTION)
    this.STYLEERROR = newLogConfigType("Style Error", this.NO_DESCRIPTION)
    this.TAGHELPER = newLogConfigType("Tag Helper", this.NO_DESCRIPTION)
    this.TAGHELPERERROR = newLogConfigType("Tag Helper Error", this.NO_DESCRIPTION)
    this.TAGHELPERFACTORY = newLogConfigType("Tag Helper Factory", this.NO_DESCRIPTION)
    this.TAGHELPERFACTORYERROR = newLogConfigType("Tag Helper Factory Error", this.NO_DESCRIPTION)
    this.TAX = newLogConfigType("Tax", this.NO_DESCRIPTION)
    this.TAXERROR = newLogConfigType("Tax Error", this.NO_DESCRIPTION)
    this.VALIDATION = newLogConfigType("Validation", this.NO_DESCRIPTION)
    this.VALIDATIONERROR = newLogConfigType("Validation Error", this.NO_DESCRIPTION)
    this.VIEW = newLogConfigType("View", this.NO_DESCRIPTION)
    this.VIEWERROR = newLogConfigType("View Error", this.NO_DESCRIPTION)
    this.VIEWFACTORYERROR = newLogConfigType("View Factory Error", this.NO_DESCRIPTION)
    this.WORKFLOW = newLogConfigType("Workflow", this.NO_DESCRIPTION)
    this.WORKFLOWERROR = newLogConfigType("Workflow Error", this.NO_DESCRIPTION)
    this.XMLLOGGING = newLogConfigType("XML Logging", this.NO_DESCRIPTION)
    this.XMLLOGGINGERROR = newLogConfigType("XML Logging Error", this.NO_DESCRIPTION)
    this.XSLLOGGING = newLogConfigType("XSL Logging", this.NO_DESCRIPTION)
    this.XSLLOGGINGERROR = newLogConfigType("XSL Logging Error", this.NO_DESCRIPTION)
    this.REPLACE = newLogConfigType("Replace", this.NO_DESCRIPTION)
    this.REPLACE_INFO = newLogConfigType("Replace Info", this.NO_DESCRIPTION)
    this.REPLACEERROR = newLogConfigType("Replace Error", this.NO_DESCRIPTION)
    this.SQLLOGGINGPOOL = newLogConfigType("SQL Pool", this.NO_DESCRIPTION)
    this.SQLLOGGINGPOOLERROR = newLogConfigType("SQL Pool Error", this.NO_DESCRIPTION)
    this.STATICPAGEGENERATIONLOGGING = newLogConfigType("Static Page Generation Logging", this.NO_DESCRIPTION)
    this.STATICPAGEGENERATIONLOGGINGERROR = newLogConfigType("Static Page Generation Logging Error", this.NO_DESCRIPTION)
    discard

proc getInstance*(t: typedesc[LogConfigTypeFactory]): LogConfigTypeFactory {.discardable.} =
        return LogConfigTypeFactory.instance

proc initLogConfigTypeFactory*(this: LogConfigTypeFactory) =
        this.initFieldsLogConfigTypeFactory()
        PreLogUtil.put("FreeBlisket", this, CommonStrings.getInstance().CONSTRUCTOR)

proc newLogConfigTypeFactory*(): LogConfigTypeFactory =
    result = jnewNamed(LogConfigTypeFactory(), "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory")
    initLogConfigTypeFactory(result)

when defined(jStaticCheck):
    proc jStaticCheckLogConfigTypeFactory() {.used.} =
        discard LogConfigTypeFactory.getInstance()
        discard LogConfigTypeFactory.instance


when defined(jClinits):
    proc jclinitLogConfigTypeFactory*() =
        discard LogConfigTypeFactory.instance


