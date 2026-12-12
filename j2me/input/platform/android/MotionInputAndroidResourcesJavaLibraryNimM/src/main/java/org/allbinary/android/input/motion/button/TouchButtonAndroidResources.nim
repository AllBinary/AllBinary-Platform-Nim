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
# package org.allbinary.android.input.motion.button

{.warning[UnusedImport]: off.}
import allbinary_java
import java/lang/Integer as IntegerModule
export IntegerModule
import org/allbinary/init/Init as InitModule
export InitModule

type
    TouchButtonAndroidResources* = ref object of Init

proc newTouchButtonAndroidResources*(): TouchButtonAndroidResources
method init*(this: TouchButtonAndroidResources)

import org/allbinary/AndroidResources as AndroidResourcesModule
export AndroidResourcesModule
import org/allbinary/data/resource/ResourceUtil as ResourceUtilModule
export ResourceUtilModule
import org/allbinary/input/motion/button/CommonButtons as CommonButtonsModule
export CommonButtonsModule
import org/allbinary/input/motion/button/TouchButtonBlankResource as TouchButtonBlankResourceModule
export TouchButtonBlankResourceModule
import org/allbinary/input/motion/button/TouchButtonDownResource as TouchButtonDownResourceModule
export TouchButtonDownResourceModule
import org/allbinary/input/motion/button/TouchButtonGenericActionResource as TouchButtonGenericActionResourceModule
export TouchButtonGenericActionResourceModule
import org/allbinary/input/motion/button/TouchButtonResource as TouchButtonResourceModule
export TouchButtonResourceModule
import org/allbinary/input/motion/button/TouchButtonStartResource as TouchButtonStartResourceModule
export TouchButtonStartResourceModule
import org/allbinary/input/motion/button/TouchButtonStrafeLeftResource as TouchButtonStrafeLeftResourceModule
export TouchButtonStrafeLeftResourceModule
import org/allbinary/input/motion/button/TouchButtonStrafeRightResource as TouchButtonStrafeRightResourceModule
export TouchButtonStrafeRightResourceModule
import org/allbinary/input/motion/button/TouchButtonTurnLeftResource as TouchButtonTurnLeftResourceModule
export TouchButtonTurnLeftResourceModule
import org/allbinary/input/motion/button/TouchButtonTurnRightResource as TouchButtonTurnRightResourceModule
export TouchButtonTurnRightResourceModule
import org/allbinary/input/motion/button/TouchButtonUpResource as TouchButtonUpResourceModule
export TouchButtonUpResourceModule
import org/allbinary/logic/system/os/OperatingSystemFactory as OperatingSystemFactoryModule
export OperatingSystemFactoryModule


proc initTouchButtonAndroidResources*(this: TouchButtonAndroidResources) =
    initInit(this)

proc newTouchButtonAndroidResources*(): TouchButtonAndroidResources =
    result = jnewNamed(TouchButtonAndroidResources(), "org.allbinary.android.input.motion.button.TouchButtonAndroidResources")
    initTouchButtonAndroidResources(result)

method init*(this: TouchButtonAndroidResources) =
        let resourceUtil: ResourceUtil = ResourceUtil.getInstance()
        let androidResources: AndroidResources = AndroidResources.getInstance()
        let RESOURCE_STRING_ARRAY: JArray[TouchButtonResource] = newJArrayFromRefs[TouchButtonResource](TouchButtonBlankResource.getInstance(), TouchButtonGenericActionResource.getInstance(), TouchButtonStartResource.getInstance(), TouchButtonUpResource.getInstance(), TouchButtonDownResource.getInstance(), TouchButtonTurnLeftResource.getInstance(), TouchButtonTurnRightResource.getInstance(), TouchButtonStrafeLeftResource.getInstance(), TouchButtonStrafeRightResource.getInstance())
        let RESOURCE_ARRAY: JArray[int32] = newJArray[int32](RESOURCE_STRING_ARRAY.length, default(int32))
        if CommonButtons.getInstance().STANDARD_BUTTON_SIZE == 128:
            RESOURCE_ARRAY[0] = androidResources.raw.touch_button_128_by_128
            RESOURCE_ARRAY[1] = androidResources.raw.touch_button_generic_action_128_by_128
            RESOURCE_ARRAY[2] = androidResources.raw.touch_button_start_128_by_128
            RESOURCE_ARRAY[3] = androidResources.raw.touch_button_up_arrow_128_by_128
            RESOURCE_ARRAY[4] = androidResources.raw.touch_button_down_arrow_128_by_128
            RESOURCE_ARRAY[5] = androidResources.raw.touch_button_turn_left_arrow_128_by_128
            RESOURCE_ARRAY[6] = androidResources.raw.touch_button_turn_right_arrow_128_by_128
            RESOURCE_ARRAY[7] = androidResources.raw.touch_button_strafe_left_arrow_128_by_128
            RESOURCE_ARRAY[8] = androidResources.raw.touch_button_strafe_right_arrow_128_by_128
            if OperatingSystemFactory.getInstance().getOperatingSystemInstance().isOverScan():
                resourceUtil.addResource(RESOURCE_STRING_ARRAY[2].HINT, jValueOfInt(androidResources.raw.ouya_o))
        else:
            RESOURCE_ARRAY[0] = androidResources.raw.touch_button_64_by_64
            RESOURCE_ARRAY[1] = androidResources.raw.touch_button_generic_action_64_by_64
            RESOURCE_ARRAY[2] = androidResources.raw.touch_button_start_64_by_64
            RESOURCE_ARRAY[3] = androidResources.raw.touch_button_up_arrow_64_by_64
            RESOURCE_ARRAY[4] = androidResources.raw.touch_button_down_arrow_64_by_64
            RESOURCE_ARRAY[5] = androidResources.raw.touch_button_turn_left_arrow_64_by_64
            RESOURCE_ARRAY[6] = androidResources.raw.touch_button_turn_right_arrow_64_by_64
            RESOURCE_ARRAY[7] = androidResources.raw.touch_button_strafe_left_arrow_64_by_64
            RESOURCE_ARRAY[8] = androidResources.raw.touch_button_strafe_right_arrow_64_by_64
        block:
            var index: int32 = 0
            while index < RESOURCE_ARRAY.length:
                defer: index = index +% 1
                resourceUtil.addResource(RESOURCE_STRING_ARRAY[index].RESOURCE, jValueOfInt(RESOURCE_ARRAY[index]))

when declared(newTouchButtonAndroidResourcesHook0):
    newTouchButtonAndroidResourcesHook0 = proc (): Init = newTouchButtonAndroidResources()

