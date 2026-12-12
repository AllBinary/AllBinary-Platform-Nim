#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2025 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/khronos/opengles/GL10 as GL10Module
export GL10Module
import org/allbinary/graphics/opengles/OpenGLProcessor as OpenGLProcessorModule
export OpenGLProcessorModule
import org/allbinary/graphics/opengles/shader/Shader as ShaderModule
export ShaderModule
import org/allbinary/graphics/opengles/shader/CompositeShaderUpdater as CompositeShaderUpdaterModule
export CompositeShaderUpdaterModule
import org/allbinary/graphics/opengles/shader/ShaderInitializer as ShaderInitializerModule
export ShaderInitializerModule
import org/allbinary/graphics/opengles/shader/ModelViewProjection as ModelViewProjectionModule
export ModelViewProjectionModule
import org/allbinary/graphics/opengles/shader/NullShaderComposite as NullShaderCompositeModule
export NullShaderCompositeModule

type
    NullShaderComposite_Anon_instance_1* = ref object of NullShaderComposite

proc newNullShaderComposite_Anon_instance_1*(jarg0: string, jarg1: JArray[Shader], jarg2: CompositeShaderUpdater, jarg3: ShaderInitializer, jarg4: ModelViewProjection, jarg5: OpenGLProcessor, jarg6: OpenGLProcessor, jarg7: OpenGLProcessor): NullShaderComposite_Anon_instance_1
proc initNullShaderComposite_Anon_instance_1*(this: NullShaderComposite_Anon_instance_1, jarg0: string, jarg1: JArray[Shader], jarg2: CompositeShaderUpdater, jarg3: ShaderInitializer, jarg4: ModelViewProjection, jarg5: OpenGLProcessor, jarg6: OpenGLProcessor, jarg7: OpenGLProcessor)
method init*(this: NullShaderComposite_Anon_instance_1, gl: GL10)

import org/allbinary/graphics/opengles/shader/NullShaderComposite as NullShaderCompositeOuterModule


proc initNullShaderComposite_Anon_instance_1*(this: NullShaderComposite_Anon_instance_1, jarg0: string, jarg1: JArray[Shader], jarg2: CompositeShaderUpdater, jarg3: ShaderInitializer, jarg4: ModelViewProjection, jarg5: OpenGLProcessor, jarg6: OpenGLProcessor, jarg7: OpenGLProcessor) =
        initNullShaderComposite(this, jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7)

proc newNullShaderComposite_Anon_instance_1*(jarg0: string, jarg1: JArray[Shader], jarg2: CompositeShaderUpdater, jarg3: ShaderInitializer, jarg4: ModelViewProjection, jarg5: OpenGLProcessor, jarg6: OpenGLProcessor, jarg7: OpenGLProcessor): NullShaderComposite_Anon_instance_1 =
    result = jnewNamed(NullShaderComposite_Anon_instance_1(), "org.allbinary.graphics.opengles.shader.NullShaderComposite_Anon_instance_1")
    initNullShaderComposite_Anon_instance_1(result, jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7)

method init*(this: NullShaderComposite_Anon_instance_1, gl: GL10) =
        discard

when declared(newNullShaderComposite_Anon_instance_1Hook8):
    newNullShaderComposite_Anon_instance_1Hook8 = proc (jarg0: string, jarg1: JArray[Shader], jarg2: CompositeShaderUpdater, jarg3: ShaderInitializer, jarg4: ModelViewProjection, jarg5: OpenGLProcessor, jarg6: OpenGLProcessor, jarg7: OpenGLProcessor): NullShaderComposite = newNullShaderComposite_Anon_instance_1(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7)

