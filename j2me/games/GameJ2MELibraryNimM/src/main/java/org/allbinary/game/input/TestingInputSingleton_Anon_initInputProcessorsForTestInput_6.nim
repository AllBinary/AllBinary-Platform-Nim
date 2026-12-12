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
# package org.allbinary.game.input

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/input/event/GameKeyEvent as GameKeyEventModule
export GameKeyEventModule
import org/allbinary/layer/AllBinaryLayerManager as AllBinaryLayerManagerModule
export AllBinaryLayerManagerModule
import org/allbinary/game/input/TestInputInterface as TestInputInterfaceModule
export TestInputInterfaceModule
import org/allbinary/game/input/GameInputProcessor as GameInputProcessorModule
export GameInputProcessorModule

type
    TestingInputSingleton_Anon_initInputProcessorsForTestInput_6* = ref object of GameInputProcessor
        testInputInterface*: TestInputInterface

proc newTestingInputSingleton_Anon_initInputProcessorsForTestInput_6*(testInputInterface: TestInputInterface): TestingInputSingleton_Anon_initInputProcessorsForTestInput_6
proc initTestingInputSingleton_Anon_initInputProcessorsForTestInput_6*(this: TestingInputSingleton_Anon_initInputProcessorsForTestInput_6, testInputInterface: TestInputInterface)
method processEvent*(this: TestingInputSingleton_Anon_initInputProcessorsForTestInput_6, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent)



# Java field initializers run after the base initializer
proc initFieldsTestingInputSingleton_Anon_initInputProcessorsForTestInput_6(this: TestingInputSingleton_Anon_initInputProcessorsForTestInput_6) =
    
    discard

proc initTestingInputSingleton_Anon_initInputProcessorsForTestInput_6*(this: TestingInputSingleton_Anon_initInputProcessorsForTestInput_6, testInputInterface: TestInputInterface) =
        initGameInputProcessor(this)
        this.initFieldsTestingInputSingleton_Anon_initInputProcessorsForTestInput_6()
        this.testInputInterface = testInputInterface

proc newTestingInputSingleton_Anon_initInputProcessorsForTestInput_6*(testInputInterface: TestInputInterface): TestingInputSingleton_Anon_initInputProcessorsForTestInput_6 =
    result = jnewNamed(TestingInputSingleton_Anon_initInputProcessorsForTestInput_6(), "org.allbinary.game.input.TestingInputSingleton_Anon_initInputProcessorsForTestInput_6")
    initTestingInputSingleton_Anon_initInputProcessorsForTestInput_6(result, testInputInterface)

method processEvent*(this: TestingInputSingleton_Anon_initInputProcessorsForTestInput_6, allbinaryLayerManager: AllBinaryLayerManager, gameKeyEvent: GameKeyEvent) =
        this.testInputInterface.strafeRight()

when declared(newTestingInputSingleton_Anon_initInputProcessorsForTestInput_6Hook1):
    newTestingInputSingleton_Anon_initInputProcessorsForTestInput_6Hook1 = proc (testInputInterface: TestInputInterface): GameInputProcessor = newTestingInputSingleton_Anon_initInputProcessorsForTestInput_6(testInputInterface)

