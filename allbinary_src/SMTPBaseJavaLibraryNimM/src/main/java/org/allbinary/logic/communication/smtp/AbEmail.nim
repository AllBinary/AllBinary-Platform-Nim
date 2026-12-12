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
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/communication/smtp/EmailInterface as EmailInterfaceModule
export EmailInterfaceModule
import org/allbinary/logic/communication/smtp/Email as EmailModule
export EmailModule

type
    AbEmail* = ref object of EmailInterface
        email*: Email

proc newAbEmail*(server: string, `from`: string, to: string, subject: string, textBody: string, htmlAttachment: string, contentBase: string): AbEmail
proc initAbEmail*(this: AbEmail, server: string, `from`: string, to: string, subject: string, textBody: string, htmlAttachment: string, contentBase: string)
method getMimeMessage*(this: AbEmail): MimeMessage {.discardable.}
method getDebugInfo*(this: AbEmail): string {.discardable.}
method log*(this: AbEmail): string {.discardable.}
method toHashMap*(this: AbEmail): HashMap {.base, discardable.}
method toXmlNode*(this: AbEmail, document: Document): Node {.discardable.}
method getEmail*(this: AbEmail): Email {.base, discardable.}
method toXmlDoc*(this: AbEmail): Document {.base, discardable.}

import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule


# Java field initializers run after the base initializer
proc initFieldsAbEmail(this: AbEmail) =
    
    discard

proc initAbEmail*(this: AbEmail, server: string, `from`: string, to: string, subject: string, textBody: string, htmlAttachment: string, contentBase: string) =
        this.initFieldsAbEmail()
        if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR):
            this.email = newEmail(`from`, to, subject, server, textBody, htmlAttachment, contentBase, true)
            discard
        else:
            this.email = newEmail(`from`, to, subject, server, textBody, htmlAttachment, contentBase)

proc newAbEmail*(server: string, `from`: string, to: string, subject: string, textBody: string, htmlAttachment: string, contentBase: string): AbEmail =
    result = jnewNamed(AbEmail(), "org.allbinary.logic.communication.smtp.AbEmail")
    initAbEmail(result, server, `from`, to, subject, textBody, htmlAttachment, contentBase)

method getMimeMessage*(this: AbEmail): MimeMessage {.discardable.} =
        return this.email.getMimeMessage()

method getDebugInfo*(this: AbEmail): string {.discardable.} =
        return this.email.getDebugInfo()

method log*(this: AbEmail): string {.discardable.} =
        return this.email.log()

method toHashMap*(this: AbEmail): HashMap {.base, discardable.} =
        return this.email.toHashMap()

method toXmlNode*(this: AbEmail, document: Document): Node {.discardable.} =
        return this.email.toXmlNode(document)

method getEmail*(this: AbEmail): Email {.base, discardable.} =
        return Email(JObject(this.email))

method toXmlDoc*(this: AbEmail): Document {.base, discardable.} =
        return this.email.toXmlDoc()

