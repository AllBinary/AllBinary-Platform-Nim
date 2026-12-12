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
import java/util/HashMap as HashMapModule
export HashMapModule
import org/allbinary/logic/communication/smtp/info/EmailInfo as EmailInfoModule
export EmailInfoModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/communication/smtp/EmailInterface as EmailInterfaceModule
export EmailInterfaceModule
import org/allbinary/logic/communication/smtp/AbEmail as AbEmailModule
export AbEmailModule
import org/allbinary/logic/communication/smtp/Email as EmailModule
export EmailModule

type
    BasicEmail* = ref object of EmailInterface
        email*: AbEmail

proc newBasicEmail*(emailInfo: EmailInfo, to: string): BasicEmail
proc initBasicEmail*(this: BasicEmail, emailInfo: EmailInfo, to: string)
method getEmail*(this: BasicEmail): Email {.base, discardable.}
method getMimeMessage*(this: BasicEmail): MimeMessage {.discardable.}
method getDebugInfo*(this: BasicEmail): string {.discardable.}
method log*(this: BasicEmail): string {.discardable.}
method toHashMap*(this: BasicEmail): HashMap {.base, discardable.}
method toXmlNode*(this: BasicEmail, document: Document): Node {.discardable.}
method toXmlDoc*(this: BasicEmail): Document {.base, discardable.}

import org/allbinary/logic/communication/smtp/info/BasicEmailInfo as BasicEmailInfoModule
export BasicEmailInfoModule


# Java field initializers run after the base initializer
proc initFieldsBasicEmail(this: BasicEmail) =
    
    discard

proc initBasicEmail*(this: BasicEmail, emailInfo: EmailInfo, to: string) =
        this.initFieldsBasicEmail()
        var basicEmailInfo: BasicEmailInfo = emailInfo.getBasicEmailInfo()
        this.email = newAbEmail(basicEmailInfo.getEmailServerConfigurationInterface().getSmtpServer(), basicEmailInfo.getEmailServerConfigurationInterface().getAccountName(), to, basicEmailInfo.getSubject(), basicEmailInfo.getTextBody(), emailInfo.getHtmlAttachment(), emailInfo.getContentBase())

proc newBasicEmail*(emailInfo: EmailInfo, to: string): BasicEmail =
    result = jnewNamed(BasicEmail(), "org.allbinary.logic.communication.smtp.BasicEmail")
    initBasicEmail(result, emailInfo, to)

method getEmail*(this: BasicEmail): Email {.base, discardable.} =
        return Email(JObject(this.email.getEmail()))

method getMimeMessage*(this: BasicEmail): MimeMessage {.discardable.} =
        return this.email.getMimeMessage()

method getDebugInfo*(this: BasicEmail): string {.discardable.} =
        return this.email.getDebugInfo()

method log*(this: BasicEmail): string {.discardable.} =
        return this.email.log()

method toHashMap*(this: BasicEmail): HashMap {.base, discardable.} =
        return this.email.toHashMap()

method toXmlNode*(this: BasicEmail, document: Document): Node {.discardable.} =
        return this.email.toXmlNode(document)

method toXmlDoc*(this: BasicEmail): Document {.base, discardable.} =
        return this.email.toXmlDoc()

