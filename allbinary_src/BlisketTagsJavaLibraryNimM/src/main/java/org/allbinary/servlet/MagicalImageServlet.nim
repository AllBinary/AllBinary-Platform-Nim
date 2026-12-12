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
# package org.allbinary.servlet

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/ByteArrayOutputStream as ByteArrayOutputStreamModule
export ByteArrayOutputStreamModule
import java/io/IOException as IOExceptionModule
export IOExceptionModule
import java/io/InputStream as InputStreamModule
export InputStreamModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    MagicalImageServlet* = ref object of HttpServlet
        logUtil*: LogUtil
        commonStrings*: CommonStrings

proc newMagicalImageServlet*(): MagicalImageServlet
method processRequest*(this: MagicalImageServlet, request: HttpServletRequest, response: HttpServletResponse)
method doGet*(this: MagicalImageServlet, request: HttpServletRequest, response: HttpServletResponse)
method doPost*(this: MagicalImageServlet, request: HttpServletRequest, response: HttpServletResponse)
method getServletInfo*(this: MagicalImageServlet): string {.discardable.}

import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/io/CloudStreamUtil as CloudStreamUtilModule
export CloudStreamUtilModule
import org/allbinary/logic/io/StreamUtil as StreamUtilModule
export StreamUtilModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/servlet/BlisketServletUtil as BlisketServletUtilModule
export BlisketServletUtilModule


# Java field initializers run after the base initializer
proc initFieldsMagicalImageServlet(this: MagicalImageServlet) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    discard

proc initMagicalImageServlet*(this: MagicalImageServlet) =
    when declared(initHttpServlet): initHttpServlet(this)
    this.initFieldsMagicalImageServlet()

proc newMagicalImageServlet*(): MagicalImageServlet =
    result = jnewNamed(MagicalImageServlet(), "org.allbinary.servlet.MagicalImageServlet")
    initMagicalImageServlet(result)

method processRequest*(this: MagicalImageServlet, request: HttpServletRequest, response: HttpServletResponse) =
        var inputStream: InputStream = nil
        try:
            BlisketServletUtil.getInstance().init(request)
            let requestURI: string = request.getRequestURI()
            let file: AbFile = AbFile.createAbFile(jstr(URLGLOBALS.getWebappPath()) & jstr(requestURI))
            inputStream = CloudStreamUtil.getInstance().getFileAnyWhere(file)
            let outputStream: ByteArrayOutputStream = newByteArrayOutputStream(8000)
            let byteArray: JArray[int8] = StreamUtil.getInstance().getByteArray(inputStream, outputStream, newJArray[int8](16384, default(int8)))
            response.setContentType("image/jpeg;charset=utf-8")
            response.getOutputStream().write(byteArray)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "processRequest()", e)
        finally:
            StreamUtil.getInstance().close(response.getOutputStream())
            if (not StreamUtil.getInstance().close(inputStream)):
                response.sendError(HttpServletResponse.SC_NOT_FOUND)

method doGet*(this: MagicalImageServlet, request: HttpServletRequest, response: HttpServletResponse) =
        this.processRequest(request, response)

method doPost*(this: MagicalImageServlet, request: HttpServletRequest, response: HttpServletResponse) =
        this.processRequest(request, response)

method getServletInfo*(this: MagicalImageServlet): string {.discardable.} =
        return "Serves Up Image From Local or Cloud"

when declared(newMagicalImageServletHook0):
    newMagicalImageServletHook0 = proc (): HttpServlet = newMagicalImageServlet()

