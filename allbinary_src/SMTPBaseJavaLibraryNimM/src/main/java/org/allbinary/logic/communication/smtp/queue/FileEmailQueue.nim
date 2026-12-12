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
# package org.allbinary.logic.communication.smtp.queue

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/data/tree/dom/document/DomDocumentQueueInterface as DomDocumentQueueInterfaceModule
export DomDocumentQueueInterfaceModule

type
    FileEmailQueue* = ref object of JObject
        domDocumentQueueInterface*: DomDocumentQueueInterface

proc newFileEmailQueue*(): FileEmailQueue
proc initFileEmailQueue*(this: FileEmailQueue)



# Java field initializers run after the base initializer
proc initFieldsFileEmailQueue(this: FileEmailQueue) =
    
    discard

proc initFileEmailQueue*(this: FileEmailQueue) =
        this.initFieldsFileEmailQueue()
        discard

proc newFileEmailQueue*(): FileEmailQueue =
    result = jnewNamed(FileEmailQueue(), "org.allbinary.logic.communication.smtp.queue.FileEmailQueue")
    initFileEmailQueue(result)

