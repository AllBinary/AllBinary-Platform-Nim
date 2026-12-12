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
# package org.allbinary.logic.control.workflow

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/control/workflow/WorkFlowInterface as WorkFlowInterfaceModule
export WorkFlowInterfaceModule

type
    RequestWorkFlowFactory* = ref object of JObject

proc newRequestWorkFlowFactory*(): RequestWorkFlowFactory
proc initRequestWorkFlowFactory*(this: RequestWorkFlowFactory)
proc getInstance*(t: typedesc[RequestWorkFlowFactory], request: ServletRequest, response: ServletResponse, servletConfig: ServletConfig, servletContext: ServletContext): WorkFlowInterface {.discardable.}
proc getInstance*(t: typedesc[RequestWorkFlowFactory], hashMap: HashMap, pageContext: PageContext): WorkFlowInterface {.discardable.}

import org/allbinary/data/tables/workflow/WorkFlowEntityFactory as WorkFlowEntityFactoryModule
export WorkFlowEntityFactoryModule
import org/allbinary/logic/communication/http/request/session/WeblisketSession as WeblisketSessionModule
export WeblisketSessionModule
import org/allbinary/logic/io/path/AbPathData as AbPathDataModule
export AbPathDataModule
import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/logic/control/workflow/WorkFlowData as WorkFlowDataModule
export WorkFlowDataModule


proc initRequestWorkFlowFactory*(this: RequestWorkFlowFactory) =
        discard
        discard

proc newRequestWorkFlowFactory*(): RequestWorkFlowFactory =
    result = jnewNamed(RequestWorkFlowFactory(), "org.allbinary.logic.control.workflow.RequestWorkFlowFactory")
    initRequestWorkFlowFactory(result)

proc getInstance*(t: typedesc[RequestWorkFlowFactory], request: ServletRequest, response: ServletResponse, servletConfig: ServletConfig, servletContext: ServletContext): WorkFlowInterface {.discardable.} =
        var httpRequest: HttpServletRequest = HttpServletRequest(JObject(request))
        var requestCommand: string = httpRequest.getPathInfo()
        var index: int32 = jIndexOf(requestCommand, AbPathData.getInstance().SEPARATOR)
        var storeName: string = jSubstring(requestCommand, 0, index)
        var requestName: string = jSubstring(requestCommand, index, jLength(requestCommand))
        return WorkFlowEntityFactory.getInstance().create2().get(requestName, storeName)

proc getInstance*(t: typedesc[RequestWorkFlowFactory], hashMap: HashMap, pageContext: PageContext): WorkFlowInterface {.discardable.} =
        var workFlowName: string = jCastString(pageContext.getRequest().getParameter(WorkFlowData.getInstance().NAME))
        var weblisketSession: WeblisketSession = newWeblisketSession(hashMap, pageContext)
        var storeName: string = weblisketSession.getStoreName()
        return WorkFlowEntityFactory.getInstance().create2().get(workFlowName, storeName)

when defined(jStaticCheck):
    proc jStaticCheckRequestWorkFlowFactory() {.used.} =
        discard RequestWorkFlowFactory.getInstance(default(ServletRequest), default(ServletResponse), default(ServletConfig), default(ServletContext))
        discard RequestWorkFlowFactory.getInstance(default(HashMap), default(PageContext))


