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
# package org.allbinary.servlet.file

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/IOException as IOExceptionModule
export IOExceptionModule
import java/io/InputStream as InputStreamModule
export InputStreamModule
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

type
    DownloadFileServlet* = ref object of HttpServlet
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        DOWNLOAD*: string
        DEFAULT_BUFFER_SIZE*: int32

proc newDownloadFileServlet*(): DownloadFileServlet
method processRequest*(this: DownloadFileServlet, request: HttpServletRequest, response: HttpServletResponse)
method doGet*(this: DownloadFileServlet, request: HttpServletRequest, response: HttpServletResponse)
method doPost*(this: DownloadFileServlet, request: HttpServletRequest, response: HttpServletResponse)
method getServletInfo*(this: DownloadFileServlet): string {.discardable.}

import admin/taghelpers/AuthenticationHelper as AuthenticationHelperModule
export AuthenticationHelperModule
import admin/taghelpers/AuthenticationHelperFactory as AuthenticationHelperFactoryModule
export AuthenticationHelperFactoryModule
import admin/taghelpers/AuthenticationHelperUtil as AuthenticationHelperUtilModule
export AuthenticationHelperUtilModule
import org/allbinary/globals/URLGLOBALS as URLGLOBALSModule
export URLGLOBALSModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/io/CloudStreamUtil as CloudStreamUtilModule
export CloudStreamUtilModule
import org/allbinary/logic/io/StreamUtil as StreamUtilModule
export StreamUtilModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/servlet/BlisketServletUtil as BlisketServletUtilModule
export BlisketServletUtilModule
import org/allbinary/string/CommonSeps as CommonSepsModule
export CommonSepsModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsDownloadFileServlet(this: DownloadFileServlet) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.DOWNLOAD = "download"
    this.DEFAULT_BUFFER_SIZE = 16384
    discard

proc initDownloadFileServlet*(this: DownloadFileServlet) =
    when declared(initHttpServlet): initHttpServlet(this)
    this.initFieldsDownloadFileServlet()

proc newDownloadFileServlet*(): DownloadFileServlet =
    result = jnewNamed(DownloadFileServlet(), "org.allbinary.servlet.file.DownloadFileServlet")
    initDownloadFileServlet(result)

method processRequest*(this: DownloadFileServlet, request: HttpServletRequest, response: HttpServletResponse) =
        var inputStream: InputStream = nil
        try:
            BlisketServletUtil.getInstance().init(request)
            var requestPath: string = request.getRequestURI()
            if (jIsNil(requestPath)):
                response.sendError(HttpServletResponse.SC_NOT_FOUND)
                return
            var beginIndex: int32 = jIndexOf(requestPath, this.DOWNLOAD)
            var filePath: string = StringUtil.getInstance().EMPTY_STRING
            if beginIndex >= 0:
                filePath = jSubstring(requestPath, beginIndex +% jLength(this.DOWNLOAD))
                discard
            else:
                response.sendError(HttpServletResponse.SC_NOT_FOUND)
            var file: AbFile = AbFile.createAbFile(jstr(URLGLOBALS.getWebappPath()) & jstr(filePath))
            if (not file.exists()):
                response.sendError(HttpServletResponse.SC_NOT_FOUND)
                return
            var hashMap: HashMap = StdUtil.getInstance().createHashMap()
            var authenticationHelper: AuthenticationHelper = AuthenticationHelper(JObject(newAuthenticationHelperFactory().getInstance(hashMap, request)))
            if authenticationHelper.isAuthenticated():
                if AuthenticationHelperUtil.getInstance().isAuthorized(authenticationHelper, filePath):
                    inputStream = CloudStreamUtil.getInstance().getFile(file)
                    var contentType: string = this.getServletContext().getMimeType(file.getName())
                    if (jIsNil(contentType)):
                        contentType = "application/octet-stream"
                    response.reset()
                    response.setBufferSize(this.DEFAULT_BUFFER_SIZE)
                    response.setContentType(contentType)
                    response.setHeader("Content-Length", jstr(file.length()))
                    var stringBuffer: StringMaker = newStringMaker()
                    stringBuffer.append("attachment; filename=\"")
                    stringBuffer.append(file.getName())
                    stringBuffer.append(CommonSeps.getInstance().QUOTE)
                    response.setHeader("Content-Disposition", stringBuffer.toString())
                    StreamUtil.getInstance().get(inputStream, response.getOutputStream(), newJArray[int8](16348, default(int8)))
                    discard
                else:
                    response.sendError(HttpServletResponse.SC_UNAUTHORIZED, "You are not Authorized")
            else:
                response.sendError(HttpServletResponse.SC_UNAUTHORIZED, "Please Login")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "processRequest()", e)
            response.sendError(HttpServletResponse.SC_NOT_FOUND)
        finally:
            StreamUtil.getInstance().close(response.getOutputStream())
            if (not StreamUtil.getInstance().close(inputStream)):
                discard

method doGet*(this: DownloadFileServlet, request: HttpServletRequest, response: HttpServletResponse) =
        this.processRequest(request, response)

method doPost*(this: DownloadFileServlet, request: HttpServletRequest, response: HttpServletResponse) =
        this.processRequest(request, response)

method getServletInfo*(this: DownloadFileServlet): string {.discardable.} =
        return "Serves Up Cloud Files"

when declared(newDownloadFileServletHook0):
    newDownloadFileServletHook0 = proc (): HttpServlet = newDownloadFileServlet()

