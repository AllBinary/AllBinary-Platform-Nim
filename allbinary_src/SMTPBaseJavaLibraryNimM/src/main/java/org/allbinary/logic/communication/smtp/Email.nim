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
# package org.allbinary.logic.communication.smtp

{.warning[UnusedImport]: off.}
import allbinary_java
import java/io/ByteArrayOutputStream as ByteArrayOutputStreamModule
export ByteArrayOutputStreamModule
import java/io/PrintStream as PrintStreamModule
export PrintStreamModule
import java/util/HashMap as HashMapModule
export HashMapModule
import java/util/Properties as PropertiesModule
export PropertiesModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/communication/smtp/EmailInterface as EmailInterfaceModule
export EmailInterfaceModule

type
    Email* = ref object of EmailInterface
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        msg*: MimeMessage
        properties*: Properties
        bs*: ByteArrayOutputStream
        isDebug*: bool

proc newEmail*(`from`: string, to: string, subject: string, server: string, textBody: string, htmlAttachment: string, contentBase: string): Email
proc newEmail*(`from`: string, to: string, subject: string, server: string, textBody: string, htmlAttachment: string, contentBase: string, isDebug: bool): Email
proc initEmail*(this: Email, `from`: string, to: string, subject: string, server: string, textBody: string, htmlAttachment: string, contentBase: string)
proc initEmail*(this: Email, `from`: string, to: string, subject: string, server: string, textBody: string, htmlAttachment: string, contentBase: string, isDebug: bool)
method init*(this: Email, `from`: string, to: string, subject: string, server: string, textBody: string, htmlAttachment: string, contentBase: string) {.base.}
method init*(this: Email, server: string, authenticator: Authenticator, addresses_from: JArray[InternetAddress], addresses_to: JArray[InternetAddress], addresses_cc: JArray[InternetAddress], addresses_bcc: JArray[InternetAddress], subject: string, mimeBodyParts: JArray[MimeBodyPart]) {.base.}
method getMimeMessage*(this: Email): MimeMessage {.discardable.}
method getDebugInfo*(this: Email): string {.discardable.}
method log*(this: Email): string {.discardable.}
method toHashMap*(this: Email): HashMap {.base, discardable.}
method toXmlNode*(this: Email, document: Document): Node {.discardable.}
method toXmlDoc*(this: Email): Document {.base, discardable.}

var Email_DEBUGValue: string
var Email_DEBUGSet = false
var Email_DEBUGFailed = false
proc DEBUG*(t: typedesc[Email]): string =
    if not Email_DEBUGSet:
        Email_DEBUGSet = true
        try:
            Email_DEBUGValue = "mail.debug"
        except JException:
            Email_DEBUGFailed = true
            raise
    elif Email_DEBUGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class Email")
    Email_DEBUGValue

var Email_SMTP_HOSTValue: string
var Email_SMTP_HOSTSet = false
var Email_SMTP_HOSTFailed = false
proc SMTP_HOSTPrivate*(t: typedesc[Email]): string =
    if not Email_SMTP_HOSTSet:
        Email_SMTP_HOSTSet = true
        try:
            Email_SMTP_HOSTValue = "mail.smtp.host"
        except JException:
            Email_SMTP_HOSTFailed = true
            raise
    elif Email_SMTP_HOSTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class Email")
    Email_SMTP_HOSTValue

var Email_SMTP_PORTValue: string
var Email_SMTP_PORTSet = false
var Email_SMTP_PORTFailed = false
proc SMTP_PORTPrivate*(t: typedesc[Email]): string =
    if not Email_SMTP_PORTSet:
        Email_SMTP_PORTSet = true
        try:
            Email_SMTP_PORTValue = "mail.smtp.port"
        except JException:
            Email_SMTP_PORTFailed = true
            raise
    elif Email_SMTP_PORTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class Email")
    Email_SMTP_PORTValue

var Email_SMTP_USERValue: string
var Email_SMTP_USERSet = false
var Email_SMTP_USERFailed = false
proc SMTP_USERPrivate*(t: typedesc[Email]): string =
    if not Email_SMTP_USERSet:
        Email_SMTP_USERSet = true
        try:
            Email_SMTP_USERValue = "mail.smtp.user"
        except JException:
            Email_SMTP_USERFailed = true
            raise
    elif Email_SMTP_USERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class Email")
    Email_SMTP_USERValue

var Email_SMTP_RETURN_ADDRESSValue: string
var Email_SMTP_RETURN_ADDRESSSet = false
var Email_SMTP_RETURN_ADDRESSFailed = false
proc SMTP_RETURN_ADDRESSPrivate*(t: typedesc[Email]): string =
    if not Email_SMTP_RETURN_ADDRESSSet:
        Email_SMTP_RETURN_ADDRESSSet = true
        try:
            Email_SMTP_RETURN_ADDRESSValue = "mail.from"
        except JException:
            Email_SMTP_RETURN_ADDRESSFailed = true
            raise
    elif Email_SMTP_RETURN_ADDRESSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class Email")
    Email_SMTP_RETURN_ADDRESSValue

var Email_SMTP_LOCAL_HOSTValue: string
var Email_SMTP_LOCAL_HOSTSet = false
var Email_SMTP_LOCAL_HOSTFailed = false
proc SMTP_LOCAL_HOSTPrivate*(t: typedesc[Email]): string =
    if not Email_SMTP_LOCAL_HOSTSet:
        Email_SMTP_LOCAL_HOSTSet = true
        try:
            Email_SMTP_LOCAL_HOSTValue = "mail.smtp.localhost"
        except JException:
            Email_SMTP_LOCAL_HOSTFailed = true
            raise
    elif Email_SMTP_LOCAL_HOSTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class Email")
    Email_SMTP_LOCAL_HOSTValue

import org/allbinary/data/tree/dom/ModDomHelper as ModDomHelperModule
export ModDomHelperModule
import org/allbinary/logic/StdUtil as StdUtilModule
export StdUtilModule
import org/allbinary/logic/string/StringUtil as StringUtilModule
export StringUtilModule
import org/allbinary/logic/string/StringValidationUtil as StringValidationUtilModule
export StringValidationUtilModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/communication/smtp/EmailData as EmailDataModule
export EmailDataModule


# Java field initializers run after the base initializer
proc initFieldsEmail(this: Email) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    
    
    
    
    discard

proc initEmail*(this: Email, `from`: string, to: string, subject: string, server: string, textBody: string, htmlAttachment: string, contentBase: string) =
        this.initFieldsEmail()
        this.isDebug = false
        this.init(`from`, to, subject, server, textBody, htmlAttachment, contentBase)

proc newEmail*(`from`: string, to: string, subject: string, server: string, textBody: string, htmlAttachment: string, contentBase: string): Email =
    result = jnewNamed(Email(), "org.allbinary.logic.communication.smtp.Email")
    initEmail(result, `from`, to, subject, server, textBody, htmlAttachment, contentBase)

proc initEmail*(this: Email, `from`: string, to: string, subject: string, server: string, textBody: string, htmlAttachment: string, contentBase: string, isDebug: bool) =
        this.initFieldsEmail()
        this.isDebug = isDebug
        this.init(`from`, to, subject, server, textBody, htmlAttachment, contentBase)

proc newEmail*(`from`: string, to: string, subject: string, server: string, textBody: string, htmlAttachment: string, contentBase: string, isDebug: bool): Email =
    result = jnewNamed(Email(), "org.allbinary.logic.communication.smtp.Email")
    initEmail(result, `from`, to, subject, server, textBody, htmlAttachment, contentBase, isDebug)

method init*(this: Email, `from`: string, to: string, subject: string, server: string, textBody: string, htmlAttachment: string, contentBase: string) {.base.} =
        try:
            var stringValidationUtil: StringValidationUtil = StringValidationUtil.getInstance()
            var mimeBodyParts: JArray[MimeBodyPart] = newJArray[MimeBodyPart]((if (not stringValidationUtil.isEmpty(htmlAttachment)): 2 else: 1), default(MimeBodyPart))
            mimeBodyParts[0] = newMimeBodyPart()
            mimeBodyParts[0].setText(textBody)
            if (not stringValidationUtil.isEmpty(htmlAttachment)):
                var internetHeaders: InternetHeaders = newInternetHeaders()
                internetHeaders.addHeader("Content-Type", "text/html")
                if (not stringValidationUtil.isEmpty(contentBase)):
                    internetHeaders.addHeader("Content-Base", contentBase)
                mimeBodyParts[1] = newMimeBodyPart(internetHeaders, jGetBytes(htmlAttachment))
            this.init(server, Authenticator(JObject(nil)), newJArrayFromRefs[InternetAddress](newInternetAddress(`from`)), newJArrayFromRefs[InternetAddress](newInternetAddress(to)), cast[JArray[InternetAddress]](nil), cast[JArray[InternetAddress]](nil), subject, mimeBodyParts)
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR):
                let commonStrings: CommonStrings = CommonStrings.getInstance()
                this.logUtil.put(commonStrings.EXCEPTION, this, "emailConstructor", e)
            raise e

method init*(this: Email, server: string, authenticator: Authenticator, addresses_from: JArray[InternetAddress], addresses_to: JArray[InternetAddress], addresses_cc: JArray[InternetAddress], addresses_bcc: JArray[InternetAddress], subject: string, mimeBodyParts: JArray[MimeBodyPart]) {.base.} =
        this.properties = newProperties()
        this.properties.put(Email.SMTP_HOSTPrivate, server)
        try:
            var hostName: string = StringUtil.getInstance().EMPTY_STRING
            if StringValidationUtil.getInstance().isEmpty(hostName):
                if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR):
                    this.logUtil.putF("Unable to get HostName so using fake", this, "init()")
                this.properties.put(Email.SMTP_LOCAL_HOSTPrivate, "FakeHostName")
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR):
                this.logUtil.put("Continuing on Exception: Unable to get HostName", this, "init()", e)
            this.properties.put(Email.SMTP_LOCAL_HOSTPrivate, "FakeHostName")
        if this.isDebug:
            this.properties.put(Email.DEBUG, "true")
        var session: Session = Session.getInstance(this.properties, authenticator)
        if this.isDebug:
            session.setDebug(true)
            this.bs = newByteArrayOutputStream()
            var printStream: PrintStream = newPrintStream(this.bs)
            session.setDebugOut(printStream)
        this.msg = newMimeMessage(session)
        this.msg.addFrom(addresses_from)
        this.msg.setRecipients(Message.RecipientType.TO, addresses_to)
        this.msg.setRecipients(Message.RecipientType.CC, addresses_cc)
        this.msg.setRecipients(Message.RecipientType.BCC, addresses_bcc)
        this.msg.setSubject(subject)
        var mimeMultipart: MimeMultipart = newMimeMultipart()
        block:
            var i: int32 = 0
            while i < mimeBodyParts.length:
                defer: i = i +% 1
                mimeMultipart.addBodyPart(mimeBodyParts[i])
        this.msg.setContent(mimeMultipart)

method getMimeMessage*(this: Email): MimeMessage {.discardable.} =
        return this.msg

method getDebugInfo*(this: Email): string {.discardable.} =
        if this.isDebug:
            return jstr("More Logging Before This To Standard Out: ") & jstr(jNewString(this.bs.toString()))
        else:
            return "Debugging Is Off"

method log*(this: Email): string {.discardable.} =
        return jstr("\nHashMap: ") & jstr(this.toHashMap().toString())

method toHashMap*(this: Email): HashMap {.base, discardable.} =
        try:
            var hashMap: HashMap = StdUtil.getInstance().createHashMap()
            hashMap.put(EmailData.SERVER, jCastString(this.properties.get(Email.SMTP_HOSTPrivate)))
            var addresses: JArray[Address] = this.msg.getFrom()
            if (not jIsNil(addresses)):
                block:
                    var index: int32 = 0
                    while index < addresses.length:
                        defer: index = index +% 1
                        hashMap.put(EmailData.FROM, addresses[index].toString())
            addresses = this.msg.getRecipients(Message.RecipientType.TO)
            if (not jIsNil(addresses)):
                block:
                    var index: int32 = 0
                    while index < addresses.length:
                        defer: index = index +% 1
                        hashMap.put(EmailData.TO, addresses[index].toString())
            addresses = this.msg.getRecipients(Message.RecipientType.CC)
            if (not jIsNil(addresses)):
                block:
                    var index: int32 = 0
                    while index < addresses.length:
                        defer: index = index +% 1
                        hashMap.put(EmailData.CC, addresses[index].toString())
            addresses = this.msg.getRecipients(Message.RecipientType.BCC)
            if (not jIsNil(addresses)):
                block:
                    var index: int32 = 0
                    while index < addresses.length:
                        defer: index = index +% 1
                        hashMap.put(EmailData.BCC, addresses[index].toString())
            hashMap.put(EmailData.SUBJECT, this.msg.getSubject())
            var mimeMultipart: MimeMultipart = MimeMultipart(JObject(this.msg.getContent()))
            if (not jIsNil(mimeMultipart)):
                block:
                    var index: int32 = 0
                    while index < mimeMultipart.getCount():
                        defer: index = index +% 1
                        var content: string = jCastString(mimeMultipart.getBodyPart(index).getContent())
                        hashMap.put(EmailData.CONTENT, content)
            return hashMap
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR):
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "toHashMap()", e)
            raise e

method toXmlNode*(this: Email, document: Document): Node {.discardable.} =
        let node: Node = ModDomHelper.createNameValueNodes(document, EmailData.NAME, this.toHashMap())
        return node

method toXmlDoc*(this: Email): Document {.base, discardable.} =
        raise newJException("Exception", CommonStrings.getInstance().NOT_IMPLEMENTED)

