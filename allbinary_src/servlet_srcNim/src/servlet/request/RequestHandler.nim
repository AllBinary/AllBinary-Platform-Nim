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
# package servlet.request

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import servlet/request/HttpServlet as HttpServletModule
export HttpServletModule
import servlet/request/ServletConfig as ServletConfigModule
export ServletConfigModule
import servlet/request/HttpServletRequest as HttpServletRequestModule
export HttpServletRequestModule
import servlet/request/HttpServletResponse as HttpServletResponseModule
export HttpServletResponseModule
import java/io/IOException as IOExceptionModule
export IOExceptionModule

type
    RequestHandler* = ref object of HttpServlet
        logUtil*: LogUtil

proc newRequestHandler*(): RequestHandler
method init*(this: RequestHandler, config: ServletConfig)
method destroy*(this: RequestHandler)
method processRequest*(this: RequestHandler, request: HttpServletRequest, response: HttpServletResponse)
method doGet*(this: RequestHandler, request: HttpServletRequest, response: HttpServletResponse)
method doPost*(this: RequestHandler, request: HttpServletRequest, response: HttpServletResponse)
method getServletInfo*(this: RequestHandler): string {.discardable.}

import org/allbinary/logic/system/security/licensing/LicensingException as LicensingExceptionModule
export LicensingExceptionModule
import org/allbinary/logic/control/workflow/WorkFlowInterface as WorkFlowInterfaceModule
export WorkFlowInterfaceModule
import org/allbinary/logic/control/workflow/RequestWorkFlowFactory as RequestWorkFlowFactoryModule
export RequestWorkFlowFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import servlet/request/ServletException as ServletExceptionModule
export ServletExceptionModule
import servlet/request/PrintWriter as PrintWriterModule
export PrintWriterModule
import servlet/request/ServletRequest as ServletRequestModule
export ServletRequestModule
import servlet/request/ServletResponse as ServletResponseModule
export ServletResponseModule


# Java field initializers run after the base initializer
proc initFieldsRequestHandler(this: RequestHandler) =
    this.logUtil = LogUtil.getInstance()
    discard

proc initRequestHandler*(this: RequestHandler) =
    when declared(initHttpServlet): initHttpServlet(this)
    this.initFieldsRequestHandler()

proc newRequestHandler*(): RequestHandler =
    result = jnewNamed(RequestHandler(), "servlet.request.RequestHandler")
    initRequestHandler(result)

method init*(this: RequestHandler, config: ServletConfig) =
        jSuperStatement(procCall(HttpServlet(this).init(config)))

method destroy*(this: RequestHandler) =
        discard

method processRequest*(this: RequestHandler, request: HttpServletRequest, response: HttpServletResponse) =
        try:
            response.setContentType("text/html")
            var `out`: PrintWriter = response.getWriter()
            var workflowInterface: WorkFlowInterface = RequestWorkFlowFactory.getInstance(ServletRequest(JObject(request)), ServletResponse(JObject(response)), this.getServletConfig(), this.getServletContext())
            if (not jIsNil(workflowInterface)):
                `out`.print(workflowInterface.process())
            `out`.flush()
            `out`.close()
        except CatchableError as jcaught:
            let jexception = jToException(jcaught)
            if jCatches(jexception, "LicensingException"):
                let e = LicensingException(jexception)
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SERVLETERROR):
                    this.logUtil.put("Servlet LicensingException", this, "processRequest()", e)
                response.sendRedirect(this.abcs.globals.URLGLOBALS.LICENSEERRORPAGE)
            else:
                let e = jexception
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SERVLETERROR):
                    this.logUtil.put("Servlet Exception", this, "processRequest()", e)
                response.sendRedirect(this.abcs.globals.URLGLOBALS.ERRORPAGE)

method doGet*(this: RequestHandler, request: HttpServletRequest, response: HttpServletResponse) =
        this.processRequest(request, response)

method doPost*(this: RequestHandler, request: HttpServletRequest, response: HttpServletResponse) =
        this.processRequest(request, response)

method getServletInfo*(this: RequestHandler): string {.discardable.} =
        return "WorkFlow Request Handler"

when declared(newRequestHandlerHook0):
    newRequestHandlerHook0 = proc (): HttpServlet = newRequestHandler()

