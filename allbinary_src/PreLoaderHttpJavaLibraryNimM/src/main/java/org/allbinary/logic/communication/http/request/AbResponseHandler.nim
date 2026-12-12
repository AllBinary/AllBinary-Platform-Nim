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
# package org.allbinary.logic.communication.http.request

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule

type
    AbResponseHandler* = ref object of JObject
        logUtil*: LogUtil

proc newAbResponseHandler*(): AbResponseHandler
proc initAbResponseHandler*(this: AbResponseHandler)
proc sendJspTagRedirect*(t: typedesc[AbResponseHandler], pageContext: PageContext, e: JException)
proc sendServletRedirect*(t: typedesc[AbResponseHandler], pageContext: PageContext, e: JException)
proc sendJspTagLicensingRedirect*(t: typedesc[AbResponseHandler], pageContext: PageContext, e: JException)
proc sendServletLicensingRedirect*(t: typedesc[AbResponseHandler], pageContext: PageContext, e: JException)
proc sendRedirect*(t: typedesc[AbResponseHandler], pageContext: PageContext, page: string)

import org/allbinary/globals/FREEBLISKET_PATH_GLOBALS as FREEBLISKET_PATH_GLOBALSModule
export FREEBLISKET_PATH_GLOBALSModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsAbResponseHandler(this: AbResponseHandler) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initAbResponseHandler*(this: AbResponseHandler) =
        this.initFieldsAbResponseHandler()
        discard

proc newAbResponseHandler*(): AbResponseHandler =
    result = jnewNamed(AbResponseHandler(), "org.allbinary.logic.communication.http.request.AbResponseHandler")
    initAbResponseHandler(result)

proc sendJspTagRedirect*(t: typedesc[AbResponseHandler], pageContext: PageContext, e: JException) =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR):
                logUtil.put("Jsp Tag Exception", "AbResponseHandler", "sendJspRedirect()", e)
            AbResponseHandler.sendRedirect(pageContext, FREEBLISKET_PATH_GLOBALS.getInstance().ERRORPAGE)
        except CatchableError as jcaught:
            let e2 = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LICENSINGERROR):
                logUtil.put("Exception in Redirect Handling", "AbResponseHandler", "sendJspRedirect", e)
            raise newJspTagException()

proc sendServletRedirect*(t: typedesc[AbResponseHandler], pageContext: PageContext, e: JException) =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR):
                logUtil.put("Jsp Tag Exception", "AbResponseHandler", "sendJspRedirect()", e)
            AbResponseHandler.sendRedirect(pageContext, FREEBLISKET_PATH_GLOBALS.getInstance().ERRORPAGE)
        except CatchableError as jcaught:
            let e2 = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LICENSINGERROR):
                logUtil.put("Exception in Redirect Handling", "AbResponseHandler", "sendJspRedirect", e)
            raise newServletException()

proc sendJspTagLicensingRedirect*(t: typedesc[AbResponseHandler], pageContext: PageContext, e: JException) =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR):
                logUtil.put("Licensing Exception", "AbResponseHandler", "sendJspTagLicensingRedirect()", e)
            AbResponseHandler.sendRedirect(pageContext, FREEBLISKET_PATH_GLOBALS.getInstance().LICENSEERRORPAGE)
        except CatchableError as jcaught:
            let e2 = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LICENSINGERROR):
                logUtil.put("Exception in Redirect Handling", "AbResponseHandler", "sendJspTagLicensingRedirect", e)
            raise newJspTagException()

proc sendServletLicensingRedirect*(t: typedesc[AbResponseHandler], pageContext: PageContext, e: JException) =
        let logUtil: LogUtil = LogUtil.getInstance()
        try:
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR):
                logUtil.put("Licensing Exception", "AbResponseHandler", "sendServletLicensingRedirect()", e)
            AbResponseHandler.sendRedirect(pageContext, FREEBLISKET_PATH_GLOBALS.getInstance().LICENSEERRORPAGE)
        except CatchableError as jcaught:
            let e2 = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LICENSINGERROR):
                logUtil.put("Exception in Redirect Handling", "AbResponseHandler", "sendServletLicensingRedirect", e)
            raise newServletException()

proc sendRedirect*(t: typedesc[AbResponseHandler], pageContext: PageContext, page: string) =
        let request: HttpServletRequest = HttpServletRequest(JObject(pageContext.getRequest()))
        let response: HttpServletResponse = HttpServletResponse(JObject(pageContext.getResponse()))
        let requestDispatcher: RequestDispatcher = request.getRequestDispatcher(page)
        if response.isCommitted():
            response.sendRedirect(page)
            discard
        else:
            try:
                requestDispatcher.forward(request, response)
            except CatchableError as jcaught:
                let e = jToException(jcaught)
                pageContext.getOut().print(jstr("Error: ") & jstr(page))

when defined(jStaticCheck):
    proc jStaticCheckAbResponseHandler() {.used.} =
        AbResponseHandler.sendJspTagRedirect(default(PageContext), default(JException))
        AbResponseHandler.sendServletRedirect(default(PageContext), default(JException))
        AbResponseHandler.sendJspTagLicensingRedirect(default(PageContext), default(JException))
        AbResponseHandler.sendServletLicensingRedirect(default(PageContext), default(JException))
        AbResponseHandler.sendRedirect(default(PageContext), default(string))


