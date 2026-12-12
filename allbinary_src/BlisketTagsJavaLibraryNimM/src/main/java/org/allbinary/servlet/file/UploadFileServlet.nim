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
    UploadFileServlet* = ref object of HttpServlet
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        requestHashMap*: HashMap
        fileName*: string

proc newUploadFileServlet*(): UploadFileServlet
method processRequest*(this: UploadFileServlet, request: HttpServletRequest, response: HttpServletResponse)
method saveFile*(this: UploadFileServlet, filePath: string)
method doGet*(this: UploadFileServlet, request: HttpServletRequest, response: HttpServletResponse)
method doPost*(this: UploadFileServlet, request: HttpServletRequest, response: HttpServletResponse)
method getServletInfo*(this: UploadFileServlet): string {.discardable.}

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
import org/allbinary/logic/communication/http/file/upload/FileUploadData as FileUploadDataModule
export FileUploadDataModule
import org/allbinary/logic/communication/http/file/upload/HttpFileUploadUtil as HttpFileUploadUtilModule
export HttpFileUploadUtilModule
import org/allbinary/logic/communication/http/request/HttpRequestUtil as HttpRequestUtilModule
export HttpRequestUtilModule
import org/allbinary/logic/communication/http/request/MultipartRequestParams as MultipartRequestParamsModule
export MultipartRequestParamsModule
import org/allbinary/logic/io/AbFileOutputStream as AbFileOutputStreamModule
export AbFileOutputStreamModule
import org/allbinary/logic/io/StreamUtil as StreamUtilModule
export StreamUtilModule
import org/allbinary/logic/io/file/AbFile as AbFileModule
export AbFileModule
import org/allbinary/logic/string/StringMaker as StringMakerModule
export StringMakerModule
import org/allbinary/servlet/BlisketServletUtil as BlisketServletUtilModule
export BlisketServletUtilModule
import org/apache/commons/fileupload/FileItem as FileItemModule
export FileItemModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsUploadFileServlet(this: UploadFileServlet) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    this.fileName = ""
    discard

proc initUploadFileServlet*(this: UploadFileServlet) =
    when declared(initHttpServlet): initHttpServlet(this)
    this.initFieldsUploadFileServlet()

proc newUploadFileServlet*(): UploadFileServlet =
    result = jnewNamed(UploadFileServlet(), "org.allbinary.servlet.file.UploadFileServlet")
    initUploadFileServlet(result)

method processRequest*(this: UploadFileServlet, request: HttpServletRequest, response: HttpServletResponse) =
        var isError: bool = false
        var inputStream: InputStream = nil
        try:
            BlisketServletUtil.getInstance().init(request)
            this.requestHashMap = newMultipartRequestParams(request).toHashMap()
            var filePath: string = jCastString(this.requestHashMap.get(FileUploadData.getInstance().UPLOAD_TO_FILE_PATH))
            if (jIsNil(filePath)):
                isError = true
                response.sendError(HttpServletResponse.SC_NOT_FOUND)
                return
            var hashMap: HashMap = StdUtil.getInstance().createHashMap()
            var authenticationHelper: AuthenticationHelper = AuthenticationHelper(JObject(newAuthenticationHelperFactory().getInstance(hashMap, request)))
            if authenticationHelper.isAuthenticated():
                if AuthenticationHelperUtil.getInstance().isAuthorized(authenticationHelper, filePath):
                    this.saveFile(filePath)
                    response.setContentType("text/plain")
                    response.getOutputStream().write(jGetBytes("OK!"))
                    discard
                else:
                    isError = true
                    response.sendError(HttpServletResponse.SC_UNAUTHORIZED, "You are not Authorized")
            else:
                isError = true
                response.sendError(HttpServletResponse.SC_UNAUTHORIZED, "Please Login")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "processRequest()", e)
            isError = true
            response.sendError(HttpServletResponse.SC_NOT_FOUND)
        finally:
            if (not isError):
                StreamUtil.getInstance().close(response.getOutputStream())
            if (not StreamUtil.getInstance().close(inputStream)):
                discard

method saveFile*(this: UploadFileServlet, filePath: string) =
        var filePath = filePath
        var fileOutputStream: AbFileOutputStream = nil
        try:
            var fileItem: FileItem = FileItem(JObject(this.requestHashMap.get(FileUploadData.getInstance().FILE_DATA)))
            if (not jIsNil(fileItem)) and fileItem.getSize() > 1:
                this.fileName = HttpRequestUtil.getInstance().generateFileName(fileItem.getName())
                if jEndsWith(filePath, "/") or jEndsWith(filePath, "\\"):
                    filePath = jstr(filePath) & jstr(this.fileName)
                let file: AbFile = AbFile.createAbFile(jstr(URLGLOBALS.getWebappPath()) & jstr(filePath))
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST):
                    let stringBuffer: StringMaker = newStringMaker()
                    stringBuffer.append("Uploaded File: ")
                    stringBuffer.append(this.fileName)
                    stringBuffer.append(" New File: ")
                    stringBuffer.append(file.getPath())
                    this.logUtil.putF(stringBuffer.toString(), this, "saveFile()")
                HttpFileUploadUtil.log(fileItem)
                let byteArray: JArray[int8] = fileItem.get()
                if file.isFile():
                    file.delete()
                    file.createNewFile()
                fileOutputStream = AbFileOutputStream.createFromAbFile(file)
                fileOutputStream.write(byteArray)
        finally:
            if (not jIsNil(fileOutputStream)):
                fileOutputStream.close()

method doGet*(this: UploadFileServlet, request: HttpServletRequest, response: HttpServletResponse) =
        this.processRequest(request, response)

method doPost*(this: UploadFileServlet, request: HttpServletRequest, response: HttpServletResponse) =
        this.processRequest(request, response)

method getServletInfo*(this: UploadFileServlet): string {.discardable.} =
        return "Upload Cloud Files"

when declared(newUploadFileServletHook0):
    newUploadFileServletHook0 = proc (): HttpServlet = newUploadFileServlet()

