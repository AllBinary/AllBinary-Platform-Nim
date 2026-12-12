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
# package org.allbinary.business.init

{.warning[UnusedImport]: off.}
import allbinary_java
import org/w3c/dom/Document as DocumentModule
export DocumentModule

type
    InitInfoDocument* = ref object of JObject
        initInfoDocument*: Document

proc newInitInfoDocument*(): InitInfoDocument
proc initInitInfoDocument*(this: InitInfoDocument)



# Java field initializers run after the base initializer
proc initFieldsInitInfoDocument(this: InitInfoDocument) =
    
    discard

proc initInitInfoDocument*(this: InitInfoDocument) =
        this.initFieldsInitInfoDocument()
        discard

proc newInitInfoDocument*(): InitInfoDocument =
    result = jnewNamed(InitInfoDocument(), "org.allbinary.business.init.InitInfoDocument")
    initInitInfoDocument(result)

