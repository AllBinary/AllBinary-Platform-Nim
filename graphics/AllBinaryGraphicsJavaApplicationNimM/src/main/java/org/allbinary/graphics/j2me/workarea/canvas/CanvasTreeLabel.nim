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
# package org.allbinary.graphics.j2me.workarea.canvas

{.warning[UnusedImport]: off.}
import allbinary_java

type
    CanvasTreeLabel* = ref object of JObject
        label*: string

proc newCanvasTreeLabel*(str: string): CanvasTreeLabel
proc initCanvasTreeLabel*(this: CanvasTreeLabel, str: string)
method toString*(this: CanvasTreeLabel): string {.discardable.}



# Java field initializers run after the base initializer
proc initFieldsCanvasTreeLabel(this: CanvasTreeLabel) =
    
    discard

proc initCanvasTreeLabel*(this: CanvasTreeLabel, str: string) =
        this.initFieldsCanvasTreeLabel()
        this.label = str

proc newCanvasTreeLabel*(str: string): CanvasTreeLabel =
    result = jnewNamed(CanvasTreeLabel(), "org.allbinary.graphics.j2me.workarea.canvas.CanvasTreeLabel")
    initCanvasTreeLabel(result, str)

method toString*(this: CanvasTreeLabel): string {.discardable.} =
        return this.label

