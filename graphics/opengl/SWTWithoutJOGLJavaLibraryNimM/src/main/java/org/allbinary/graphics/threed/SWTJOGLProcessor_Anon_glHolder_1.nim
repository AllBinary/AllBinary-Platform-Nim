#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2022 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.graphics.threed

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/graphics/threed/GLHolder as GLHolderModule
export GLHolderModule

type
    SWTJOGLProcessor_Anon_glHolder_1* = ref object of GLHolder

proc newSWTJOGLProcessor_Anon_glHolder_1*(): SWTJOGLProcessor_Anon_glHolder_1
proc initSWTJOGLProcessor_Anon_glHolder_1*(this: SWTJOGLProcessor_Anon_glHolder_1)
method run*(this: SWTJOGLProcessor_Anon_glHolder_1, renderer: JObject)



proc initSWTJOGLProcessor_Anon_glHolder_1*(this: SWTJOGLProcessor_Anon_glHolder_1) =
        initGLHolder(this)

proc newSWTJOGLProcessor_Anon_glHolder_1*(): SWTJOGLProcessor_Anon_glHolder_1 =
    result = jnewNamed(SWTJOGLProcessor_Anon_glHolder_1(), "org.allbinary.graphics.threed.SWTJOGLProcessor_Anon_glHolder_1")
    initSWTJOGLProcessor_Anon_glHolder_1(result)

method run*(this: SWTJOGLProcessor_Anon_glHolder_1, renderer: JObject) =
        discard

when declared(newSWTJOGLProcessor_Anon_glHolder_1Hook0):
    newSWTJOGLProcessor_Anon_glHolder_1Hook0 = proc (): GLHolder = newSWTJOGLProcessor_Anon_glHolder_1()

