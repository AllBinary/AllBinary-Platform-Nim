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
import org/allbinary/data/tree/dom/DomNodeInterface as DomNodeInterfaceModule
export DomNodeInterfaceModule
import org/allbinary/data/tree/dom/document/mapping/DomDocumentMappingInterface as DomDocumentMappingInterfaceModule
export DomDocumentMappingInterfaceModule

type
    EmailInterface* = ref object of DomNodeInterface

converter jAsDomDocumentMappingInterface*(value: EmailInterface): DomDocumentMappingInterface = cast[DomDocumentMappingInterface](value)
proc newEmailInterface*(): EmailInterface = EmailInterface()



method getDebugInfo*(this: EmailInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "getDebugInfo")

method getMimeMessage*(this: EmailInterface): MimeMessage {.base, discardable.} =
        raise newJException("AbstractMethodError", "getMimeMessage")

method log*(this: EmailInterface): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "log")

