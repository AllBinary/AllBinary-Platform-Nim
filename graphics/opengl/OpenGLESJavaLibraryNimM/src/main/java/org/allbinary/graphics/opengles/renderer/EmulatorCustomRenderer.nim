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
# package org.allbinary.graphics.opengles.renderer

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Thread as ThreadModule
export ThreadModule
import javax/microedition/khronos/egl/EGLConfig as EGLConfigModule
export EGLConfigModule
import javax/microedition/khronos/opengles/GL10 as GL10Module
export GL10Module
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/graphics/opengles/renderer/RendererStrings as RendererStringsModule
export RendererStringsModule

type
    EmulatorCustomRenderer* = ref object of JObject
        logUtil*: LogUtil
        commonStrings*: CommonStrings
        renderStrings*: RendererStrings

proc newEmulatorCustomRenderer*(): EmulatorCustomRenderer
method onSurfaceCreated*(this: EmulatorCustomRenderer, gl: GL10, eglConfig: EGLConfig) {.base.}

import org/allbinary/emulator/InitEmulatorFactory as InitEmulatorFactoryModule
export InitEmulatorFactoryModule
import org/allbinary/logic/communication/log/PreLogUtil as PreLogUtilModule
export PreLogUtilModule


# Java field initializers run after the base initializer
proc initFieldsEmulatorCustomRenderer(this: EmulatorCustomRenderer) =
    this.logUtil = LogUtil.getInstance()
    this.commonStrings = CommonStrings.getInstance()
    this.renderStrings = RendererStrings.getInstance()
    discard

proc initEmulatorCustomRenderer*(this: EmulatorCustomRenderer) =
    this.initFieldsEmulatorCustomRenderer()

proc newEmulatorCustomRenderer*(): EmulatorCustomRenderer =
    result = jnewNamed(EmulatorCustomRenderer(), "org.allbinary.graphics.opengles.renderer.EmulatorCustomRenderer")
    initEmulatorCustomRenderer(result)

method onSurfaceCreated*(this: EmulatorCustomRenderer, gl: GL10, eglConfig: EGLConfig) {.base.} =
        this.logUtil.putF(this.commonStrings.START, this, this.renderStrings.ON_SURFACE_CREATED)
        let initEmulatorFactory: InitEmulatorFactory = InitEmulatorFactory.getInstance()
        if (not initEmulatorFactory.isInitEmulator()):
            try:
                let WAIT_FOR_EMULATOR: string = "Waiting on Emulator Initialization"
                while (not initEmulatorFactory.isInitEmulator()):
                    PreLogUtil.put(WAIT_FOR_EMULATOR, this, this.renderStrings.ON_SURFACE_CREATED)
                    JThread.sleep(180)
            except CatchableError as jcaught:
                let e = jToException(jcaught)
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.renderStrings.ON_SURFACE_CREATED, e)

