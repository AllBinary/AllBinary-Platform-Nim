# Generated Code Do Not Modify
# package javax.microedition.khronos.opengles

{.warning[UnusedImport]: off.}
import allbinary_java
import java/nio/Buffer as BufferModule
export BufferModule
import java/nio/FloatBuffer as FloatBufferModule
export FloatBufferModule
import java/nio/IntBuffer as IntBufferModule
export IntBufferModule
import javax/microedition/khronos/opengles/GL10 as GL10Module
export GL10Module

type
    GL11* = ref object of GL10

proc newGL11*(): GL11 = GL11()

var GL11_GL_ACTIVE_TEXTUREValue: int32
var GL11_GL_ACTIVE_TEXTURESet = false
var GL11_GL_ACTIVE_TEXTUREFailed = false
proc GL_ACTIVE_TEXTURE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_ACTIVE_TEXTURESet:
        GL11_GL_ACTIVE_TEXTURESet = true
        try:
            GL11_GL_ACTIVE_TEXTUREValue = 34016
        except JException:
            GL11_GL_ACTIVE_TEXTUREFailed = true
            raise
    elif GL11_GL_ACTIVE_TEXTUREFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_ACTIVE_TEXTUREValue

var GL11_GL_ADD_SIGNEDValue: int32
var GL11_GL_ADD_SIGNEDSet = false
var GL11_GL_ADD_SIGNEDFailed = false
proc GL_ADD_SIGNED*(t: typedesc[GL11]): int32 =
    if not GL11_GL_ADD_SIGNEDSet:
        GL11_GL_ADD_SIGNEDSet = true
        try:
            GL11_GL_ADD_SIGNEDValue = 34164
        except JException:
            GL11_GL_ADD_SIGNEDFailed = true
            raise
    elif GL11_GL_ADD_SIGNEDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_ADD_SIGNEDValue

var GL11_GL_ALPHA_SCALEValue: int32
var GL11_GL_ALPHA_SCALESet = false
var GL11_GL_ALPHA_SCALEFailed = false
proc GL_ALPHA_SCALE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_ALPHA_SCALESet:
        GL11_GL_ALPHA_SCALESet = true
        try:
            GL11_GL_ALPHA_SCALEValue = 3356
        except JException:
            GL11_GL_ALPHA_SCALEFailed = true
            raise
    elif GL11_GL_ALPHA_SCALEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_ALPHA_SCALEValue

var GL11_GL_ALPHA_TEST_FUNCValue: int32
var GL11_GL_ALPHA_TEST_FUNCSet = false
var GL11_GL_ALPHA_TEST_FUNCFailed = false
proc GL_ALPHA_TEST_FUNC*(t: typedesc[GL11]): int32 =
    if not GL11_GL_ALPHA_TEST_FUNCSet:
        GL11_GL_ALPHA_TEST_FUNCSet = true
        try:
            GL11_GL_ALPHA_TEST_FUNCValue = 3009
        except JException:
            GL11_GL_ALPHA_TEST_FUNCFailed = true
            raise
    elif GL11_GL_ALPHA_TEST_FUNCFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_ALPHA_TEST_FUNCValue

var GL11_GL_ALPHA_TEST_REFValue: int32
var GL11_GL_ALPHA_TEST_REFSet = false
var GL11_GL_ALPHA_TEST_REFFailed = false
proc GL_ALPHA_TEST_REF*(t: typedesc[GL11]): int32 =
    if not GL11_GL_ALPHA_TEST_REFSet:
        GL11_GL_ALPHA_TEST_REFSet = true
        try:
            GL11_GL_ALPHA_TEST_REFValue = 3010
        except JException:
            GL11_GL_ALPHA_TEST_REFFailed = true
            raise
    elif GL11_GL_ALPHA_TEST_REFFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_ALPHA_TEST_REFValue

var GL11_GL_ARRAY_BUFFERValue: int32
var GL11_GL_ARRAY_BUFFERSet = false
var GL11_GL_ARRAY_BUFFERFailed = false
proc GL_ARRAY_BUFFER*(t: typedesc[GL11]): int32 =
    if not GL11_GL_ARRAY_BUFFERSet:
        GL11_GL_ARRAY_BUFFERSet = true
        try:
            GL11_GL_ARRAY_BUFFERValue = 34962
        except JException:
            GL11_GL_ARRAY_BUFFERFailed = true
            raise
    elif GL11_GL_ARRAY_BUFFERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_ARRAY_BUFFERValue

var GL11_GL_ARRAY_BUFFER_BINDINGValue: int32
var GL11_GL_ARRAY_BUFFER_BINDINGSet = false
var GL11_GL_ARRAY_BUFFER_BINDINGFailed = false
proc GL_ARRAY_BUFFER_BINDING*(t: typedesc[GL11]): int32 =
    if not GL11_GL_ARRAY_BUFFER_BINDINGSet:
        GL11_GL_ARRAY_BUFFER_BINDINGSet = true
        try:
            GL11_GL_ARRAY_BUFFER_BINDINGValue = 34964
        except JException:
            GL11_GL_ARRAY_BUFFER_BINDINGFailed = true
            raise
    elif GL11_GL_ARRAY_BUFFER_BINDINGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_ARRAY_BUFFER_BINDINGValue

var GL11_GL_BLEND_DSTValue: int32
var GL11_GL_BLEND_DSTSet = false
var GL11_GL_BLEND_DSTFailed = false
proc GL_BLEND_DST*(t: typedesc[GL11]): int32 =
    if not GL11_GL_BLEND_DSTSet:
        GL11_GL_BLEND_DSTSet = true
        try:
            GL11_GL_BLEND_DSTValue = 3040
        except JException:
            GL11_GL_BLEND_DSTFailed = true
            raise
    elif GL11_GL_BLEND_DSTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_BLEND_DSTValue

var GL11_GL_BLEND_SRCValue: int32
var GL11_GL_BLEND_SRCSet = false
var GL11_GL_BLEND_SRCFailed = false
proc GL_BLEND_SRC*(t: typedesc[GL11]): int32 =
    if not GL11_GL_BLEND_SRCSet:
        GL11_GL_BLEND_SRCSet = true
        try:
            GL11_GL_BLEND_SRCValue = 3041
        except JException:
            GL11_GL_BLEND_SRCFailed = true
            raise
    elif GL11_GL_BLEND_SRCFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_BLEND_SRCValue

var GL11_GL_BUFFER_ACCESSValue: int32
var GL11_GL_BUFFER_ACCESSSet = false
var GL11_GL_BUFFER_ACCESSFailed = false
proc GL_BUFFER_ACCESS*(t: typedesc[GL11]): int32 =
    if not GL11_GL_BUFFER_ACCESSSet:
        GL11_GL_BUFFER_ACCESSSet = true
        try:
            GL11_GL_BUFFER_ACCESSValue = 35003
        except JException:
            GL11_GL_BUFFER_ACCESSFailed = true
            raise
    elif GL11_GL_BUFFER_ACCESSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_BUFFER_ACCESSValue

var GL11_GL_BUFFER_SIZEValue: int32
var GL11_GL_BUFFER_SIZESet = false
var GL11_GL_BUFFER_SIZEFailed = false
proc GL_BUFFER_SIZE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_BUFFER_SIZESet:
        GL11_GL_BUFFER_SIZESet = true
        try:
            GL11_GL_BUFFER_SIZEValue = 34660
        except JException:
            GL11_GL_BUFFER_SIZEFailed = true
            raise
    elif GL11_GL_BUFFER_SIZEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_BUFFER_SIZEValue

var GL11_GL_BUFFER_USAGEValue: int32
var GL11_GL_BUFFER_USAGESet = false
var GL11_GL_BUFFER_USAGEFailed = false
proc GL_BUFFER_USAGE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_BUFFER_USAGESet:
        GL11_GL_BUFFER_USAGESet = true
        try:
            GL11_GL_BUFFER_USAGEValue = 34661
        except JException:
            GL11_GL_BUFFER_USAGEFailed = true
            raise
    elif GL11_GL_BUFFER_USAGEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_BUFFER_USAGEValue

var GL11_GL_CLIENT_ACTIVE_TEXTUREValue: int32
var GL11_GL_CLIENT_ACTIVE_TEXTURESet = false
var GL11_GL_CLIENT_ACTIVE_TEXTUREFailed = false
proc GL_CLIENT_ACTIVE_TEXTURE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_CLIENT_ACTIVE_TEXTURESet:
        GL11_GL_CLIENT_ACTIVE_TEXTURESet = true
        try:
            GL11_GL_CLIENT_ACTIVE_TEXTUREValue = 34017
        except JException:
            GL11_GL_CLIENT_ACTIVE_TEXTUREFailed = true
            raise
    elif GL11_GL_CLIENT_ACTIVE_TEXTUREFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_CLIENT_ACTIVE_TEXTUREValue

var GL11_GL_CLIP_PLANE0Value: int32
var GL11_GL_CLIP_PLANE0Set = false
var GL11_GL_CLIP_PLANE0Failed = false
proc GL_CLIP_PLANE0*(t: typedesc[GL11]): int32 =
    if not GL11_GL_CLIP_PLANE0Set:
        GL11_GL_CLIP_PLANE0Set = true
        try:
            GL11_GL_CLIP_PLANE0Value = 12288
        except JException:
            GL11_GL_CLIP_PLANE0Failed = true
            raise
    elif GL11_GL_CLIP_PLANE0Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_CLIP_PLANE0Value

var GL11_GL_CLIP_PLANE1Value: int32
var GL11_GL_CLIP_PLANE1Set = false
var GL11_GL_CLIP_PLANE1Failed = false
proc GL_CLIP_PLANE1*(t: typedesc[GL11]): int32 =
    if not GL11_GL_CLIP_PLANE1Set:
        GL11_GL_CLIP_PLANE1Set = true
        try:
            GL11_GL_CLIP_PLANE1Value = 12289
        except JException:
            GL11_GL_CLIP_PLANE1Failed = true
            raise
    elif GL11_GL_CLIP_PLANE1Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_CLIP_PLANE1Value

var GL11_GL_CLIP_PLANE2Value: int32
var GL11_GL_CLIP_PLANE2Set = false
var GL11_GL_CLIP_PLANE2Failed = false
proc GL_CLIP_PLANE2*(t: typedesc[GL11]): int32 =
    if not GL11_GL_CLIP_PLANE2Set:
        GL11_GL_CLIP_PLANE2Set = true
        try:
            GL11_GL_CLIP_PLANE2Value = 12290
        except JException:
            GL11_GL_CLIP_PLANE2Failed = true
            raise
    elif GL11_GL_CLIP_PLANE2Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_CLIP_PLANE2Value

var GL11_GL_CLIP_PLANE3Value: int32
var GL11_GL_CLIP_PLANE3Set = false
var GL11_GL_CLIP_PLANE3Failed = false
proc GL_CLIP_PLANE3*(t: typedesc[GL11]): int32 =
    if not GL11_GL_CLIP_PLANE3Set:
        GL11_GL_CLIP_PLANE3Set = true
        try:
            GL11_GL_CLIP_PLANE3Value = 12291
        except JException:
            GL11_GL_CLIP_PLANE3Failed = true
            raise
    elif GL11_GL_CLIP_PLANE3Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_CLIP_PLANE3Value

var GL11_GL_CLIP_PLANE4Value: int32
var GL11_GL_CLIP_PLANE4Set = false
var GL11_GL_CLIP_PLANE4Failed = false
proc GL_CLIP_PLANE4*(t: typedesc[GL11]): int32 =
    if not GL11_GL_CLIP_PLANE4Set:
        GL11_GL_CLIP_PLANE4Set = true
        try:
            GL11_GL_CLIP_PLANE4Value = 12292
        except JException:
            GL11_GL_CLIP_PLANE4Failed = true
            raise
    elif GL11_GL_CLIP_PLANE4Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_CLIP_PLANE4Value

var GL11_GL_CLIP_PLANE5Value: int32
var GL11_GL_CLIP_PLANE5Set = false
var GL11_GL_CLIP_PLANE5Failed = false
proc GL_CLIP_PLANE5*(t: typedesc[GL11]): int32 =
    if not GL11_GL_CLIP_PLANE5Set:
        GL11_GL_CLIP_PLANE5Set = true
        try:
            GL11_GL_CLIP_PLANE5Value = 12293
        except JException:
            GL11_GL_CLIP_PLANE5Failed = true
            raise
    elif GL11_GL_CLIP_PLANE5Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_CLIP_PLANE5Value

var GL11_GL_COLOR_ARRAY_BUFFER_BINDINGValue: int32
var GL11_GL_COLOR_ARRAY_BUFFER_BINDINGSet = false
var GL11_GL_COLOR_ARRAY_BUFFER_BINDINGFailed = false
proc GL_COLOR_ARRAY_BUFFER_BINDING*(t: typedesc[GL11]): int32 =
    if not GL11_GL_COLOR_ARRAY_BUFFER_BINDINGSet:
        GL11_GL_COLOR_ARRAY_BUFFER_BINDINGSet = true
        try:
            GL11_GL_COLOR_ARRAY_BUFFER_BINDINGValue = 34968
        except JException:
            GL11_GL_COLOR_ARRAY_BUFFER_BINDINGFailed = true
            raise
    elif GL11_GL_COLOR_ARRAY_BUFFER_BINDINGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_COLOR_ARRAY_BUFFER_BINDINGValue

var GL11_GL_COLOR_ARRAY_POINTERValue: int32
var GL11_GL_COLOR_ARRAY_POINTERSet = false
var GL11_GL_COLOR_ARRAY_POINTERFailed = false
proc GL_COLOR_ARRAY_POINTER*(t: typedesc[GL11]): int32 =
    if not GL11_GL_COLOR_ARRAY_POINTERSet:
        GL11_GL_COLOR_ARRAY_POINTERSet = true
        try:
            GL11_GL_COLOR_ARRAY_POINTERValue = 32912
        except JException:
            GL11_GL_COLOR_ARRAY_POINTERFailed = true
            raise
    elif GL11_GL_COLOR_ARRAY_POINTERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_COLOR_ARRAY_POINTERValue

var GL11_GL_COLOR_ARRAY_SIZEValue: int32
var GL11_GL_COLOR_ARRAY_SIZESet = false
var GL11_GL_COLOR_ARRAY_SIZEFailed = false
proc GL_COLOR_ARRAY_SIZE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_COLOR_ARRAY_SIZESet:
        GL11_GL_COLOR_ARRAY_SIZESet = true
        try:
            GL11_GL_COLOR_ARRAY_SIZEValue = 32897
        except JException:
            GL11_GL_COLOR_ARRAY_SIZEFailed = true
            raise
    elif GL11_GL_COLOR_ARRAY_SIZEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_COLOR_ARRAY_SIZEValue

var GL11_GL_COLOR_ARRAY_STRIDEValue: int32
var GL11_GL_COLOR_ARRAY_STRIDESet = false
var GL11_GL_COLOR_ARRAY_STRIDEFailed = false
proc GL_COLOR_ARRAY_STRIDE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_COLOR_ARRAY_STRIDESet:
        GL11_GL_COLOR_ARRAY_STRIDESet = true
        try:
            GL11_GL_COLOR_ARRAY_STRIDEValue = 32899
        except JException:
            GL11_GL_COLOR_ARRAY_STRIDEFailed = true
            raise
    elif GL11_GL_COLOR_ARRAY_STRIDEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_COLOR_ARRAY_STRIDEValue

var GL11_GL_COLOR_ARRAY_TYPEValue: int32
var GL11_GL_COLOR_ARRAY_TYPESet = false
var GL11_GL_COLOR_ARRAY_TYPEFailed = false
proc GL_COLOR_ARRAY_TYPE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_COLOR_ARRAY_TYPESet:
        GL11_GL_COLOR_ARRAY_TYPESet = true
        try:
            GL11_GL_COLOR_ARRAY_TYPEValue = 32898
        except JException:
            GL11_GL_COLOR_ARRAY_TYPEFailed = true
            raise
    elif GL11_GL_COLOR_ARRAY_TYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_COLOR_ARRAY_TYPEValue

var GL11_GL_COLOR_CLEAR_VALUEValue: int32
var GL11_GL_COLOR_CLEAR_VALUESet = false
var GL11_GL_COLOR_CLEAR_VALUEFailed = false
proc GL_COLOR_CLEAR_VALUE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_COLOR_CLEAR_VALUESet:
        GL11_GL_COLOR_CLEAR_VALUESet = true
        try:
            GL11_GL_COLOR_CLEAR_VALUEValue = 3106
        except JException:
            GL11_GL_COLOR_CLEAR_VALUEFailed = true
            raise
    elif GL11_GL_COLOR_CLEAR_VALUEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_COLOR_CLEAR_VALUEValue

var GL11_GL_COLOR_WRITEMASKValue: int32
var GL11_GL_COLOR_WRITEMASKSet = false
var GL11_GL_COLOR_WRITEMASKFailed = false
proc GL_COLOR_WRITEMASK*(t: typedesc[GL11]): int32 =
    if not GL11_GL_COLOR_WRITEMASKSet:
        GL11_GL_COLOR_WRITEMASKSet = true
        try:
            GL11_GL_COLOR_WRITEMASKValue = 3107
        except JException:
            GL11_GL_COLOR_WRITEMASKFailed = true
            raise
    elif GL11_GL_COLOR_WRITEMASKFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_COLOR_WRITEMASKValue

var GL11_GL_COMBINEValue: int32
var GL11_GL_COMBINESet = false
var GL11_GL_COMBINEFailed = false
proc GL_COMBINE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_COMBINESet:
        GL11_GL_COMBINESet = true
        try:
            GL11_GL_COMBINEValue = 34160
        except JException:
            GL11_GL_COMBINEFailed = true
            raise
    elif GL11_GL_COMBINEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_COMBINEValue

var GL11_GL_COMBINE_ALPHAValue: int32
var GL11_GL_COMBINE_ALPHASet = false
var GL11_GL_COMBINE_ALPHAFailed = false
proc GL_COMBINE_ALPHA*(t: typedesc[GL11]): int32 =
    if not GL11_GL_COMBINE_ALPHASet:
        GL11_GL_COMBINE_ALPHASet = true
        try:
            GL11_GL_COMBINE_ALPHAValue = 34162
        except JException:
            GL11_GL_COMBINE_ALPHAFailed = true
            raise
    elif GL11_GL_COMBINE_ALPHAFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_COMBINE_ALPHAValue

var GL11_GL_COMBINE_RGBValue: int32
var GL11_GL_COMBINE_RGBSet = false
var GL11_GL_COMBINE_RGBFailed = false
proc GL_COMBINE_RGB*(t: typedesc[GL11]): int32 =
    if not GL11_GL_COMBINE_RGBSet:
        GL11_GL_COMBINE_RGBSet = true
        try:
            GL11_GL_COMBINE_RGBValue = 34161
        except JException:
            GL11_GL_COMBINE_RGBFailed = true
            raise
    elif GL11_GL_COMBINE_RGBFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_COMBINE_RGBValue

var GL11_GL_CONSTANTValue: int32
var GL11_GL_CONSTANTSet = false
var GL11_GL_CONSTANTFailed = false
proc GL_CONSTANT*(t: typedesc[GL11]): int32 =
    if not GL11_GL_CONSTANTSet:
        GL11_GL_CONSTANTSet = true
        try:
            GL11_GL_CONSTANTValue = 34166
        except JException:
            GL11_GL_CONSTANTFailed = true
            raise
    elif GL11_GL_CONSTANTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_CONSTANTValue

var GL11_GL_COORD_REPLACE_OESValue: int32
var GL11_GL_COORD_REPLACE_OESSet = false
var GL11_GL_COORD_REPLACE_OESFailed = false
proc GL_COORD_REPLACE_OES*(t: typedesc[GL11]): int32 =
    if not GL11_GL_COORD_REPLACE_OESSet:
        GL11_GL_COORD_REPLACE_OESSet = true
        try:
            GL11_GL_COORD_REPLACE_OESValue = 34914
        except JException:
            GL11_GL_COORD_REPLACE_OESFailed = true
            raise
    elif GL11_GL_COORD_REPLACE_OESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_COORD_REPLACE_OESValue

var GL11_GL_CULL_FACE_MODEValue: int32
var GL11_GL_CULL_FACE_MODESet = false
var GL11_GL_CULL_FACE_MODEFailed = false
proc GL_CULL_FACE_MODE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_CULL_FACE_MODESet:
        GL11_GL_CULL_FACE_MODESet = true
        try:
            GL11_GL_CULL_FACE_MODEValue = 2885
        except JException:
            GL11_GL_CULL_FACE_MODEFailed = true
            raise
    elif GL11_GL_CULL_FACE_MODEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_CULL_FACE_MODEValue

var GL11_GL_CURRENT_COLORValue: int32
var GL11_GL_CURRENT_COLORSet = false
var GL11_GL_CURRENT_COLORFailed = false
proc GL_CURRENT_COLOR*(t: typedesc[GL11]): int32 =
    if not GL11_GL_CURRENT_COLORSet:
        GL11_GL_CURRENT_COLORSet = true
        try:
            GL11_GL_CURRENT_COLORValue = 2816
        except JException:
            GL11_GL_CURRENT_COLORFailed = true
            raise
    elif GL11_GL_CURRENT_COLORFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_CURRENT_COLORValue

var GL11_GL_CURRENT_NORMALValue: int32
var GL11_GL_CURRENT_NORMALSet = false
var GL11_GL_CURRENT_NORMALFailed = false
proc GL_CURRENT_NORMAL*(t: typedesc[GL11]): int32 =
    if not GL11_GL_CURRENT_NORMALSet:
        GL11_GL_CURRENT_NORMALSet = true
        try:
            GL11_GL_CURRENT_NORMALValue = 2818
        except JException:
            GL11_GL_CURRENT_NORMALFailed = true
            raise
    elif GL11_GL_CURRENT_NORMALFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_CURRENT_NORMALValue

var GL11_GL_CURRENT_TEXTURE_COORDSValue: int32
var GL11_GL_CURRENT_TEXTURE_COORDSSet = false
var GL11_GL_CURRENT_TEXTURE_COORDSFailed = false
proc GL_CURRENT_TEXTURE_COORDS*(t: typedesc[GL11]): int32 =
    if not GL11_GL_CURRENT_TEXTURE_COORDSSet:
        GL11_GL_CURRENT_TEXTURE_COORDSSet = true
        try:
            GL11_GL_CURRENT_TEXTURE_COORDSValue = 2819
        except JException:
            GL11_GL_CURRENT_TEXTURE_COORDSFailed = true
            raise
    elif GL11_GL_CURRENT_TEXTURE_COORDSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_CURRENT_TEXTURE_COORDSValue

var GL11_GL_DEPTH_CLEAR_VALUEValue: int32
var GL11_GL_DEPTH_CLEAR_VALUESet = false
var GL11_GL_DEPTH_CLEAR_VALUEFailed = false
proc GL_DEPTH_CLEAR_VALUE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_DEPTH_CLEAR_VALUESet:
        GL11_GL_DEPTH_CLEAR_VALUESet = true
        try:
            GL11_GL_DEPTH_CLEAR_VALUEValue = 2931
        except JException:
            GL11_GL_DEPTH_CLEAR_VALUEFailed = true
            raise
    elif GL11_GL_DEPTH_CLEAR_VALUEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_DEPTH_CLEAR_VALUEValue

var GL11_GL_DEPTH_FUNCValue: int32
var GL11_GL_DEPTH_FUNCSet = false
var GL11_GL_DEPTH_FUNCFailed = false
proc GL_DEPTH_FUNC*(t: typedesc[GL11]): int32 =
    if not GL11_GL_DEPTH_FUNCSet:
        GL11_GL_DEPTH_FUNCSet = true
        try:
            GL11_GL_DEPTH_FUNCValue = 2932
        except JException:
            GL11_GL_DEPTH_FUNCFailed = true
            raise
    elif GL11_GL_DEPTH_FUNCFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_DEPTH_FUNCValue

var GL11_GL_DEPTH_RANGEValue: int32
var GL11_GL_DEPTH_RANGESet = false
var GL11_GL_DEPTH_RANGEFailed = false
proc GL_DEPTH_RANGE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_DEPTH_RANGESet:
        GL11_GL_DEPTH_RANGESet = true
        try:
            GL11_GL_DEPTH_RANGEValue = 2928
        except JException:
            GL11_GL_DEPTH_RANGEFailed = true
            raise
    elif GL11_GL_DEPTH_RANGEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_DEPTH_RANGEValue

var GL11_GL_DEPTH_WRITEMASKValue: int32
var GL11_GL_DEPTH_WRITEMASKSet = false
var GL11_GL_DEPTH_WRITEMASKFailed = false
proc GL_DEPTH_WRITEMASK*(t: typedesc[GL11]): int32 =
    if not GL11_GL_DEPTH_WRITEMASKSet:
        GL11_GL_DEPTH_WRITEMASKSet = true
        try:
            GL11_GL_DEPTH_WRITEMASKValue = 2930
        except JException:
            GL11_GL_DEPTH_WRITEMASKFailed = true
            raise
    elif GL11_GL_DEPTH_WRITEMASKFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_DEPTH_WRITEMASKValue

var GL11_GL_DOT3_RGBValue: int32
var GL11_GL_DOT3_RGBSet = false
var GL11_GL_DOT3_RGBFailed = false
proc GL_DOT3_RGB*(t: typedesc[GL11]): int32 =
    if not GL11_GL_DOT3_RGBSet:
        GL11_GL_DOT3_RGBSet = true
        try:
            GL11_GL_DOT3_RGBValue = 34478
        except JException:
            GL11_GL_DOT3_RGBFailed = true
            raise
    elif GL11_GL_DOT3_RGBFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_DOT3_RGBValue

var GL11_GL_DOT3_RGBAValue: int32
var GL11_GL_DOT3_RGBASet = false
var GL11_GL_DOT3_RGBAFailed = false
proc GL_DOT3_RGBA*(t: typedesc[GL11]): int32 =
    if not GL11_GL_DOT3_RGBASet:
        GL11_GL_DOT3_RGBASet = true
        try:
            GL11_GL_DOT3_RGBAValue = 34479
        except JException:
            GL11_GL_DOT3_RGBAFailed = true
            raise
    elif GL11_GL_DOT3_RGBAFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_DOT3_RGBAValue

var GL11_GL_DYNAMIC_DRAWValue: int32
var GL11_GL_DYNAMIC_DRAWSet = false
var GL11_GL_DYNAMIC_DRAWFailed = false
proc GL_DYNAMIC_DRAW*(t: typedesc[GL11]): int32 =
    if not GL11_GL_DYNAMIC_DRAWSet:
        GL11_GL_DYNAMIC_DRAWSet = true
        try:
            GL11_GL_DYNAMIC_DRAWValue = 35048
        except JException:
            GL11_GL_DYNAMIC_DRAWFailed = true
            raise
    elif GL11_GL_DYNAMIC_DRAWFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_DYNAMIC_DRAWValue

var GL11_GL_ELEMENT_ARRAY_BUFFERValue: int32
var GL11_GL_ELEMENT_ARRAY_BUFFERSet = false
var GL11_GL_ELEMENT_ARRAY_BUFFERFailed = false
proc GL_ELEMENT_ARRAY_BUFFER*(t: typedesc[GL11]): int32 =
    if not GL11_GL_ELEMENT_ARRAY_BUFFERSet:
        GL11_GL_ELEMENT_ARRAY_BUFFERSet = true
        try:
            GL11_GL_ELEMENT_ARRAY_BUFFERValue = 34963
        except JException:
            GL11_GL_ELEMENT_ARRAY_BUFFERFailed = true
            raise
    elif GL11_GL_ELEMENT_ARRAY_BUFFERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_ELEMENT_ARRAY_BUFFERValue

var GL11_GL_ELEMENT_ARRAY_BUFFER_BINDINGValue: int32
var GL11_GL_ELEMENT_ARRAY_BUFFER_BINDINGSet = false
var GL11_GL_ELEMENT_ARRAY_BUFFER_BINDINGFailed = false
proc GL_ELEMENT_ARRAY_BUFFER_BINDING*(t: typedesc[GL11]): int32 =
    if not GL11_GL_ELEMENT_ARRAY_BUFFER_BINDINGSet:
        GL11_GL_ELEMENT_ARRAY_BUFFER_BINDINGSet = true
        try:
            GL11_GL_ELEMENT_ARRAY_BUFFER_BINDINGValue = 34965
        except JException:
            GL11_GL_ELEMENT_ARRAY_BUFFER_BINDINGFailed = true
            raise
    elif GL11_GL_ELEMENT_ARRAY_BUFFER_BINDINGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_ELEMENT_ARRAY_BUFFER_BINDINGValue

var GL11_GL_FRONT_FACEValue: int32
var GL11_GL_FRONT_FACESet = false
var GL11_GL_FRONT_FACEFailed = false
proc GL_FRONT_FACE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_FRONT_FACESet:
        GL11_GL_FRONT_FACESet = true
        try:
            GL11_GL_FRONT_FACEValue = 2886
        except JException:
            GL11_GL_FRONT_FACEFailed = true
            raise
    elif GL11_GL_FRONT_FACEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_FRONT_FACEValue

var GL11_GL_GENERATE_MIPMAPValue: int32
var GL11_GL_GENERATE_MIPMAPSet = false
var GL11_GL_GENERATE_MIPMAPFailed = false
proc GL_GENERATE_MIPMAP*(t: typedesc[GL11]): int32 =
    if not GL11_GL_GENERATE_MIPMAPSet:
        GL11_GL_GENERATE_MIPMAPSet = true
        try:
            GL11_GL_GENERATE_MIPMAPValue = 33169
        except JException:
            GL11_GL_GENERATE_MIPMAPFailed = true
            raise
    elif GL11_GL_GENERATE_MIPMAPFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_GENERATE_MIPMAPValue

var GL11_GL_GENERATE_MIPMAP_HINTValue: int32
var GL11_GL_GENERATE_MIPMAP_HINTSet = false
var GL11_GL_GENERATE_MIPMAP_HINTFailed = false
proc GL_GENERATE_MIPMAP_HINT*(t: typedesc[GL11]): int32 =
    if not GL11_GL_GENERATE_MIPMAP_HINTSet:
        GL11_GL_GENERATE_MIPMAP_HINTSet = true
        try:
            GL11_GL_GENERATE_MIPMAP_HINTValue = 33170
        except JException:
            GL11_GL_GENERATE_MIPMAP_HINTFailed = true
            raise
    elif GL11_GL_GENERATE_MIPMAP_HINTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_GENERATE_MIPMAP_HINTValue

var GL11_GL_INTERPOLATEValue: int32
var GL11_GL_INTERPOLATESet = false
var GL11_GL_INTERPOLATEFailed = false
proc GL_INTERPOLATE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_INTERPOLATESet:
        GL11_GL_INTERPOLATESet = true
        try:
            GL11_GL_INTERPOLATEValue = 34165
        except JException:
            GL11_GL_INTERPOLATEFailed = true
            raise
    elif GL11_GL_INTERPOLATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_INTERPOLATEValue

var GL11_GL_LINE_WIDTHValue: int32
var GL11_GL_LINE_WIDTHSet = false
var GL11_GL_LINE_WIDTHFailed = false
proc GL_LINE_WIDTH*(t: typedesc[GL11]): int32 =
    if not GL11_GL_LINE_WIDTHSet:
        GL11_GL_LINE_WIDTHSet = true
        try:
            GL11_GL_LINE_WIDTHValue = 2849
        except JException:
            GL11_GL_LINE_WIDTHFailed = true
            raise
    elif GL11_GL_LINE_WIDTHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_LINE_WIDTHValue

var GL11_GL_LOGIC_OP_MODEValue: int32
var GL11_GL_LOGIC_OP_MODESet = false
var GL11_GL_LOGIC_OP_MODEFailed = false
proc GL_LOGIC_OP_MODE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_LOGIC_OP_MODESet:
        GL11_GL_LOGIC_OP_MODESet = true
        try:
            GL11_GL_LOGIC_OP_MODEValue = 3056
        except JException:
            GL11_GL_LOGIC_OP_MODEFailed = true
            raise
    elif GL11_GL_LOGIC_OP_MODEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_LOGIC_OP_MODEValue

var GL11_GL_MATRIX_MODEValue: int32
var GL11_GL_MATRIX_MODESet = false
var GL11_GL_MATRIX_MODEFailed = false
proc GL_MATRIX_MODE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_MATRIX_MODESet:
        GL11_GL_MATRIX_MODESet = true
        try:
            GL11_GL_MATRIX_MODEValue = 2976
        except JException:
            GL11_GL_MATRIX_MODEFailed = true
            raise
    elif GL11_GL_MATRIX_MODEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_MATRIX_MODEValue

var GL11_GL_MAX_CLIP_PLANESValue: int32
var GL11_GL_MAX_CLIP_PLANESSet = false
var GL11_GL_MAX_CLIP_PLANESFailed = false
proc GL_MAX_CLIP_PLANES*(t: typedesc[GL11]): int32 =
    if not GL11_GL_MAX_CLIP_PLANESSet:
        GL11_GL_MAX_CLIP_PLANESSet = true
        try:
            GL11_GL_MAX_CLIP_PLANESValue = 3378
        except JException:
            GL11_GL_MAX_CLIP_PLANESFailed = true
            raise
    elif GL11_GL_MAX_CLIP_PLANESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_MAX_CLIP_PLANESValue

var GL11_GL_MODELVIEW_MATRIXValue: int32
var GL11_GL_MODELVIEW_MATRIXSet = false
var GL11_GL_MODELVIEW_MATRIXFailed = false
proc GL_MODELVIEW_MATRIX*(t: typedesc[GL11]): int32 =
    if not GL11_GL_MODELVIEW_MATRIXSet:
        GL11_GL_MODELVIEW_MATRIXSet = true
        try:
            GL11_GL_MODELVIEW_MATRIXValue = 2982
        except JException:
            GL11_GL_MODELVIEW_MATRIXFailed = true
            raise
    elif GL11_GL_MODELVIEW_MATRIXFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_MODELVIEW_MATRIXValue

var GL11_GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OESValue: int32
var GL11_GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OESSet = false
var GL11_GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OESFailed = false
proc GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OES*(t: typedesc[GL11]): int32 =
    if not GL11_GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OESSet:
        GL11_GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OESSet = true
        try:
            GL11_GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OESValue = 35213
        except JException:
            GL11_GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OESFailed = true
            raise
    elif GL11_GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_MODELVIEW_MATRIX_FLOAT_AS_INT_BITS_OESValue

var GL11_GL_MODELVIEW_STACK_DEPTHValue: int32
var GL11_GL_MODELVIEW_STACK_DEPTHSet = false
var GL11_GL_MODELVIEW_STACK_DEPTHFailed = false
proc GL_MODELVIEW_STACK_DEPTH*(t: typedesc[GL11]): int32 =
    if not GL11_GL_MODELVIEW_STACK_DEPTHSet:
        GL11_GL_MODELVIEW_STACK_DEPTHSet = true
        try:
            GL11_GL_MODELVIEW_STACK_DEPTHValue = 2979
        except JException:
            GL11_GL_MODELVIEW_STACK_DEPTHFailed = true
            raise
    elif GL11_GL_MODELVIEW_STACK_DEPTHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_MODELVIEW_STACK_DEPTHValue

var GL11_GL_NORMAL_ARRAY_BUFFER_BINDINGValue: int32
var GL11_GL_NORMAL_ARRAY_BUFFER_BINDINGSet = false
var GL11_GL_NORMAL_ARRAY_BUFFER_BINDINGFailed = false
proc GL_NORMAL_ARRAY_BUFFER_BINDING*(t: typedesc[GL11]): int32 =
    if not GL11_GL_NORMAL_ARRAY_BUFFER_BINDINGSet:
        GL11_GL_NORMAL_ARRAY_BUFFER_BINDINGSet = true
        try:
            GL11_GL_NORMAL_ARRAY_BUFFER_BINDINGValue = 34967
        except JException:
            GL11_GL_NORMAL_ARRAY_BUFFER_BINDINGFailed = true
            raise
    elif GL11_GL_NORMAL_ARRAY_BUFFER_BINDINGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_NORMAL_ARRAY_BUFFER_BINDINGValue

var GL11_GL_NORMAL_ARRAY_POINTERValue: int32
var GL11_GL_NORMAL_ARRAY_POINTERSet = false
var GL11_GL_NORMAL_ARRAY_POINTERFailed = false
proc GL_NORMAL_ARRAY_POINTER*(t: typedesc[GL11]): int32 =
    if not GL11_GL_NORMAL_ARRAY_POINTERSet:
        GL11_GL_NORMAL_ARRAY_POINTERSet = true
        try:
            GL11_GL_NORMAL_ARRAY_POINTERValue = 32911
        except JException:
            GL11_GL_NORMAL_ARRAY_POINTERFailed = true
            raise
    elif GL11_GL_NORMAL_ARRAY_POINTERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_NORMAL_ARRAY_POINTERValue

var GL11_GL_NORMAL_ARRAY_STRIDEValue: int32
var GL11_GL_NORMAL_ARRAY_STRIDESet = false
var GL11_GL_NORMAL_ARRAY_STRIDEFailed = false
proc GL_NORMAL_ARRAY_STRIDE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_NORMAL_ARRAY_STRIDESet:
        GL11_GL_NORMAL_ARRAY_STRIDESet = true
        try:
            GL11_GL_NORMAL_ARRAY_STRIDEValue = 32895
        except JException:
            GL11_GL_NORMAL_ARRAY_STRIDEFailed = true
            raise
    elif GL11_GL_NORMAL_ARRAY_STRIDEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_NORMAL_ARRAY_STRIDEValue

var GL11_GL_NORMAL_ARRAY_TYPEValue: int32
var GL11_GL_NORMAL_ARRAY_TYPESet = false
var GL11_GL_NORMAL_ARRAY_TYPEFailed = false
proc GL_NORMAL_ARRAY_TYPE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_NORMAL_ARRAY_TYPESet:
        GL11_GL_NORMAL_ARRAY_TYPESet = true
        try:
            GL11_GL_NORMAL_ARRAY_TYPEValue = 32894
        except JException:
            GL11_GL_NORMAL_ARRAY_TYPEFailed = true
            raise
    elif GL11_GL_NORMAL_ARRAY_TYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_NORMAL_ARRAY_TYPEValue

var GL11_GL_OPERAND0_ALPHAValue: int32
var GL11_GL_OPERAND0_ALPHASet = false
var GL11_GL_OPERAND0_ALPHAFailed = false
proc GL_OPERAND0_ALPHA*(t: typedesc[GL11]): int32 =
    if not GL11_GL_OPERAND0_ALPHASet:
        GL11_GL_OPERAND0_ALPHASet = true
        try:
            GL11_GL_OPERAND0_ALPHAValue = 34200
        except JException:
            GL11_GL_OPERAND0_ALPHAFailed = true
            raise
    elif GL11_GL_OPERAND0_ALPHAFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_OPERAND0_ALPHAValue

var GL11_GL_OPERAND0_RGBValue: int32
var GL11_GL_OPERAND0_RGBSet = false
var GL11_GL_OPERAND0_RGBFailed = false
proc GL_OPERAND0_RGB*(t: typedesc[GL11]): int32 =
    if not GL11_GL_OPERAND0_RGBSet:
        GL11_GL_OPERAND0_RGBSet = true
        try:
            GL11_GL_OPERAND0_RGBValue = 34192
        except JException:
            GL11_GL_OPERAND0_RGBFailed = true
            raise
    elif GL11_GL_OPERAND0_RGBFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_OPERAND0_RGBValue

var GL11_GL_OPERAND1_ALPHAValue: int32
var GL11_GL_OPERAND1_ALPHASet = false
var GL11_GL_OPERAND1_ALPHAFailed = false
proc GL_OPERAND1_ALPHA*(t: typedesc[GL11]): int32 =
    if not GL11_GL_OPERAND1_ALPHASet:
        GL11_GL_OPERAND1_ALPHASet = true
        try:
            GL11_GL_OPERAND1_ALPHAValue = 34201
        except JException:
            GL11_GL_OPERAND1_ALPHAFailed = true
            raise
    elif GL11_GL_OPERAND1_ALPHAFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_OPERAND1_ALPHAValue

var GL11_GL_OPERAND1_RGBValue: int32
var GL11_GL_OPERAND1_RGBSet = false
var GL11_GL_OPERAND1_RGBFailed = false
proc GL_OPERAND1_RGB*(t: typedesc[GL11]): int32 =
    if not GL11_GL_OPERAND1_RGBSet:
        GL11_GL_OPERAND1_RGBSet = true
        try:
            GL11_GL_OPERAND1_RGBValue = 34193
        except JException:
            GL11_GL_OPERAND1_RGBFailed = true
            raise
    elif GL11_GL_OPERAND1_RGBFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_OPERAND1_RGBValue

var GL11_GL_OPERAND2_ALPHAValue: int32
var GL11_GL_OPERAND2_ALPHASet = false
var GL11_GL_OPERAND2_ALPHAFailed = false
proc GL_OPERAND2_ALPHA*(t: typedesc[GL11]): int32 =
    if not GL11_GL_OPERAND2_ALPHASet:
        GL11_GL_OPERAND2_ALPHASet = true
        try:
            GL11_GL_OPERAND2_ALPHAValue = 34202
        except JException:
            GL11_GL_OPERAND2_ALPHAFailed = true
            raise
    elif GL11_GL_OPERAND2_ALPHAFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_OPERAND2_ALPHAValue

var GL11_GL_OPERAND2_RGBValue: int32
var GL11_GL_OPERAND2_RGBSet = false
var GL11_GL_OPERAND2_RGBFailed = false
proc GL_OPERAND2_RGB*(t: typedesc[GL11]): int32 =
    if not GL11_GL_OPERAND2_RGBSet:
        GL11_GL_OPERAND2_RGBSet = true
        try:
            GL11_GL_OPERAND2_RGBValue = 34194
        except JException:
            GL11_GL_OPERAND2_RGBFailed = true
            raise
    elif GL11_GL_OPERAND2_RGBFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_OPERAND2_RGBValue

var GL11_GL_POINT_DISTANCE_ATTENUATIONValue: int32
var GL11_GL_POINT_DISTANCE_ATTENUATIONSet = false
var GL11_GL_POINT_DISTANCE_ATTENUATIONFailed = false
proc GL_POINT_DISTANCE_ATTENUATION*(t: typedesc[GL11]): int32 =
    if not GL11_GL_POINT_DISTANCE_ATTENUATIONSet:
        GL11_GL_POINT_DISTANCE_ATTENUATIONSet = true
        try:
            GL11_GL_POINT_DISTANCE_ATTENUATIONValue = 33065
        except JException:
            GL11_GL_POINT_DISTANCE_ATTENUATIONFailed = true
            raise
    elif GL11_GL_POINT_DISTANCE_ATTENUATIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_POINT_DISTANCE_ATTENUATIONValue

var GL11_GL_POINT_FADE_THRESHOLD_SIZEValue: int32
var GL11_GL_POINT_FADE_THRESHOLD_SIZESet = false
var GL11_GL_POINT_FADE_THRESHOLD_SIZEFailed = false
proc GL_POINT_FADE_THRESHOLD_SIZE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_POINT_FADE_THRESHOLD_SIZESet:
        GL11_GL_POINT_FADE_THRESHOLD_SIZESet = true
        try:
            GL11_GL_POINT_FADE_THRESHOLD_SIZEValue = 33064
        except JException:
            GL11_GL_POINT_FADE_THRESHOLD_SIZEFailed = true
            raise
    elif GL11_GL_POINT_FADE_THRESHOLD_SIZEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_POINT_FADE_THRESHOLD_SIZEValue

var GL11_GL_POINT_SIZEValue: int32
var GL11_GL_POINT_SIZESet = false
var GL11_GL_POINT_SIZEFailed = false
proc GL_POINT_SIZE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_POINT_SIZESet:
        GL11_GL_POINT_SIZESet = true
        try:
            GL11_GL_POINT_SIZEValue = 2833
        except JException:
            GL11_GL_POINT_SIZEFailed = true
            raise
    elif GL11_GL_POINT_SIZEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_POINT_SIZEValue

var GL11_GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OESValue: int32
var GL11_GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OESSet = false
var GL11_GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OESFailed = false
proc GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OES*(t: typedesc[GL11]): int32 =
    if not GL11_GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OESSet:
        GL11_GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OESSet = true
        try:
            GL11_GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OESValue = 35743
        except JException:
            GL11_GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OESFailed = true
            raise
    elif GL11_GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_POINT_SIZE_ARRAY_BUFFER_BINDING_OESValue

var GL11_GL_POINT_SIZE_ARRAY_OESValue: int32
var GL11_GL_POINT_SIZE_ARRAY_OESSet = false
var GL11_GL_POINT_SIZE_ARRAY_OESFailed = false
proc GL_POINT_SIZE_ARRAY_OES*(t: typedesc[GL11]): int32 =
    if not GL11_GL_POINT_SIZE_ARRAY_OESSet:
        GL11_GL_POINT_SIZE_ARRAY_OESSet = true
        try:
            GL11_GL_POINT_SIZE_ARRAY_OESValue = 35740
        except JException:
            GL11_GL_POINT_SIZE_ARRAY_OESFailed = true
            raise
    elif GL11_GL_POINT_SIZE_ARRAY_OESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_POINT_SIZE_ARRAY_OESValue

var GL11_GL_POINT_SIZE_ARRAY_POINTER_OESValue: int32
var GL11_GL_POINT_SIZE_ARRAY_POINTER_OESSet = false
var GL11_GL_POINT_SIZE_ARRAY_POINTER_OESFailed = false
proc GL_POINT_SIZE_ARRAY_POINTER_OES*(t: typedesc[GL11]): int32 =
    if not GL11_GL_POINT_SIZE_ARRAY_POINTER_OESSet:
        GL11_GL_POINT_SIZE_ARRAY_POINTER_OESSet = true
        try:
            GL11_GL_POINT_SIZE_ARRAY_POINTER_OESValue = 35212
        except JException:
            GL11_GL_POINT_SIZE_ARRAY_POINTER_OESFailed = true
            raise
    elif GL11_GL_POINT_SIZE_ARRAY_POINTER_OESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_POINT_SIZE_ARRAY_POINTER_OESValue

var GL11_GL_POINT_SIZE_ARRAY_STRIDE_OESValue: int32
var GL11_GL_POINT_SIZE_ARRAY_STRIDE_OESSet = false
var GL11_GL_POINT_SIZE_ARRAY_STRIDE_OESFailed = false
proc GL_POINT_SIZE_ARRAY_STRIDE_OES*(t: typedesc[GL11]): int32 =
    if not GL11_GL_POINT_SIZE_ARRAY_STRIDE_OESSet:
        GL11_GL_POINT_SIZE_ARRAY_STRIDE_OESSet = true
        try:
            GL11_GL_POINT_SIZE_ARRAY_STRIDE_OESValue = 35211
        except JException:
            GL11_GL_POINT_SIZE_ARRAY_STRIDE_OESFailed = true
            raise
    elif GL11_GL_POINT_SIZE_ARRAY_STRIDE_OESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_POINT_SIZE_ARRAY_STRIDE_OESValue

var GL11_GL_POINT_SIZE_ARRAY_TYPE_OESValue: int32
var GL11_GL_POINT_SIZE_ARRAY_TYPE_OESSet = false
var GL11_GL_POINT_SIZE_ARRAY_TYPE_OESFailed = false
proc GL_POINT_SIZE_ARRAY_TYPE_OES*(t: typedesc[GL11]): int32 =
    if not GL11_GL_POINT_SIZE_ARRAY_TYPE_OESSet:
        GL11_GL_POINT_SIZE_ARRAY_TYPE_OESSet = true
        try:
            GL11_GL_POINT_SIZE_ARRAY_TYPE_OESValue = 35210
        except JException:
            GL11_GL_POINT_SIZE_ARRAY_TYPE_OESFailed = true
            raise
    elif GL11_GL_POINT_SIZE_ARRAY_TYPE_OESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_POINT_SIZE_ARRAY_TYPE_OESValue

var GL11_GL_POINT_SIZE_MAXValue: int32
var GL11_GL_POINT_SIZE_MAXSet = false
var GL11_GL_POINT_SIZE_MAXFailed = false
proc GL_POINT_SIZE_MAX*(t: typedesc[GL11]): int32 =
    if not GL11_GL_POINT_SIZE_MAXSet:
        GL11_GL_POINT_SIZE_MAXSet = true
        try:
            GL11_GL_POINT_SIZE_MAXValue = 33063
        except JException:
            GL11_GL_POINT_SIZE_MAXFailed = true
            raise
    elif GL11_GL_POINT_SIZE_MAXFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_POINT_SIZE_MAXValue

var GL11_GL_POINT_SIZE_MINValue: int32
var GL11_GL_POINT_SIZE_MINSet = false
var GL11_GL_POINT_SIZE_MINFailed = false
proc GL_POINT_SIZE_MIN*(t: typedesc[GL11]): int32 =
    if not GL11_GL_POINT_SIZE_MINSet:
        GL11_GL_POINT_SIZE_MINSet = true
        try:
            GL11_GL_POINT_SIZE_MINValue = 33062
        except JException:
            GL11_GL_POINT_SIZE_MINFailed = true
            raise
    elif GL11_GL_POINT_SIZE_MINFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_POINT_SIZE_MINValue

var GL11_GL_POINT_SPRITE_OESValue: int32
var GL11_GL_POINT_SPRITE_OESSet = false
var GL11_GL_POINT_SPRITE_OESFailed = false
proc GL_POINT_SPRITE_OES*(t: typedesc[GL11]): int32 =
    if not GL11_GL_POINT_SPRITE_OESSet:
        GL11_GL_POINT_SPRITE_OESSet = true
        try:
            GL11_GL_POINT_SPRITE_OESValue = 34913
        except JException:
            GL11_GL_POINT_SPRITE_OESFailed = true
            raise
    elif GL11_GL_POINT_SPRITE_OESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_POINT_SPRITE_OESValue

var GL11_GL_POLYGON_OFFSET_FACTORValue: int32
var GL11_GL_POLYGON_OFFSET_FACTORSet = false
var GL11_GL_POLYGON_OFFSET_FACTORFailed = false
proc GL_POLYGON_OFFSET_FACTOR*(t: typedesc[GL11]): int32 =
    if not GL11_GL_POLYGON_OFFSET_FACTORSet:
        GL11_GL_POLYGON_OFFSET_FACTORSet = true
        try:
            GL11_GL_POLYGON_OFFSET_FACTORValue = 32824
        except JException:
            GL11_GL_POLYGON_OFFSET_FACTORFailed = true
            raise
    elif GL11_GL_POLYGON_OFFSET_FACTORFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_POLYGON_OFFSET_FACTORValue

var GL11_GL_POLYGON_OFFSET_UNITSValue: int32
var GL11_GL_POLYGON_OFFSET_UNITSSet = false
var GL11_GL_POLYGON_OFFSET_UNITSFailed = false
proc GL_POLYGON_OFFSET_UNITS*(t: typedesc[GL11]): int32 =
    if not GL11_GL_POLYGON_OFFSET_UNITSSet:
        GL11_GL_POLYGON_OFFSET_UNITSSet = true
        try:
            GL11_GL_POLYGON_OFFSET_UNITSValue = 10752
        except JException:
            GL11_GL_POLYGON_OFFSET_UNITSFailed = true
            raise
    elif GL11_GL_POLYGON_OFFSET_UNITSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_POLYGON_OFFSET_UNITSValue

var GL11_GL_PREVIOUSValue: int32
var GL11_GL_PREVIOUSSet = false
var GL11_GL_PREVIOUSFailed = false
proc GL_PREVIOUS*(t: typedesc[GL11]): int32 =
    if not GL11_GL_PREVIOUSSet:
        GL11_GL_PREVIOUSSet = true
        try:
            GL11_GL_PREVIOUSValue = 34168
        except JException:
            GL11_GL_PREVIOUSFailed = true
            raise
    elif GL11_GL_PREVIOUSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_PREVIOUSValue

var GL11_GL_PRIMARY_COLORValue: int32
var GL11_GL_PRIMARY_COLORSet = false
var GL11_GL_PRIMARY_COLORFailed = false
proc GL_PRIMARY_COLOR*(t: typedesc[GL11]): int32 =
    if not GL11_GL_PRIMARY_COLORSet:
        GL11_GL_PRIMARY_COLORSet = true
        try:
            GL11_GL_PRIMARY_COLORValue = 34167
        except JException:
            GL11_GL_PRIMARY_COLORFailed = true
            raise
    elif GL11_GL_PRIMARY_COLORFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_PRIMARY_COLORValue

var GL11_GL_PROJECTION_MATRIXValue: int32
var GL11_GL_PROJECTION_MATRIXSet = false
var GL11_GL_PROJECTION_MATRIXFailed = false
proc GL_PROJECTION_MATRIX*(t: typedesc[GL11]): int32 =
    if not GL11_GL_PROJECTION_MATRIXSet:
        GL11_GL_PROJECTION_MATRIXSet = true
        try:
            GL11_GL_PROJECTION_MATRIXValue = 2983
        except JException:
            GL11_GL_PROJECTION_MATRIXFailed = true
            raise
    elif GL11_GL_PROJECTION_MATRIXFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_PROJECTION_MATRIXValue

var GL11_GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OESValue: int32
var GL11_GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OESSet = false
var GL11_GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OESFailed = false
proc GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OES*(t: typedesc[GL11]): int32 =
    if not GL11_GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OESSet:
        GL11_GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OESSet = true
        try:
            GL11_GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OESValue = 35214
        except JException:
            GL11_GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OESFailed = true
            raise
    elif GL11_GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_PROJECTION_MATRIX_FLOAT_AS_INT_BITS_OESValue

var GL11_GL_PROJECTION_STACK_DEPTHValue: int32
var GL11_GL_PROJECTION_STACK_DEPTHSet = false
var GL11_GL_PROJECTION_STACK_DEPTHFailed = false
proc GL_PROJECTION_STACK_DEPTH*(t: typedesc[GL11]): int32 =
    if not GL11_GL_PROJECTION_STACK_DEPTHSet:
        GL11_GL_PROJECTION_STACK_DEPTHSet = true
        try:
            GL11_GL_PROJECTION_STACK_DEPTHValue = 2980
        except JException:
            GL11_GL_PROJECTION_STACK_DEPTHFailed = true
            raise
    elif GL11_GL_PROJECTION_STACK_DEPTHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_PROJECTION_STACK_DEPTHValue

var GL11_GL_RGB_SCALEValue: int32
var GL11_GL_RGB_SCALESet = false
var GL11_GL_RGB_SCALEFailed = false
proc GL_RGB_SCALE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_RGB_SCALESet:
        GL11_GL_RGB_SCALESet = true
        try:
            GL11_GL_RGB_SCALEValue = 34163
        except JException:
            GL11_GL_RGB_SCALEFailed = true
            raise
    elif GL11_GL_RGB_SCALEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_RGB_SCALEValue

var GL11_GL_SAMPLE_BUFFERSValue: int32
var GL11_GL_SAMPLE_BUFFERSSet = false
var GL11_GL_SAMPLE_BUFFERSFailed = false
proc GL_SAMPLE_BUFFERS*(t: typedesc[GL11]): int32 =
    if not GL11_GL_SAMPLE_BUFFERSSet:
        GL11_GL_SAMPLE_BUFFERSSet = true
        try:
            GL11_GL_SAMPLE_BUFFERSValue = 32936
        except JException:
            GL11_GL_SAMPLE_BUFFERSFailed = true
            raise
    elif GL11_GL_SAMPLE_BUFFERSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_SAMPLE_BUFFERSValue

var GL11_GL_SAMPLE_COVERAGE_INVERTValue: int32
var GL11_GL_SAMPLE_COVERAGE_INVERTSet = false
var GL11_GL_SAMPLE_COVERAGE_INVERTFailed = false
proc GL_SAMPLE_COVERAGE_INVERT*(t: typedesc[GL11]): int32 =
    if not GL11_GL_SAMPLE_COVERAGE_INVERTSet:
        GL11_GL_SAMPLE_COVERAGE_INVERTSet = true
        try:
            GL11_GL_SAMPLE_COVERAGE_INVERTValue = 32939
        except JException:
            GL11_GL_SAMPLE_COVERAGE_INVERTFailed = true
            raise
    elif GL11_GL_SAMPLE_COVERAGE_INVERTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_SAMPLE_COVERAGE_INVERTValue

var GL11_GL_SAMPLE_COVERAGE_VALUEValue: int32
var GL11_GL_SAMPLE_COVERAGE_VALUESet = false
var GL11_GL_SAMPLE_COVERAGE_VALUEFailed = false
proc GL_SAMPLE_COVERAGE_VALUE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_SAMPLE_COVERAGE_VALUESet:
        GL11_GL_SAMPLE_COVERAGE_VALUESet = true
        try:
            GL11_GL_SAMPLE_COVERAGE_VALUEValue = 32938
        except JException:
            GL11_GL_SAMPLE_COVERAGE_VALUEFailed = true
            raise
    elif GL11_GL_SAMPLE_COVERAGE_VALUEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_SAMPLE_COVERAGE_VALUEValue

var GL11_GL_SAMPLESValue: int32
var GL11_GL_SAMPLESSet = false
var GL11_GL_SAMPLESFailed = false
proc GL_SAMPLES*(t: typedesc[GL11]): int32 =
    if not GL11_GL_SAMPLESSet:
        GL11_GL_SAMPLESSet = true
        try:
            GL11_GL_SAMPLESValue = 32937
        except JException:
            GL11_GL_SAMPLESFailed = true
            raise
    elif GL11_GL_SAMPLESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_SAMPLESValue

var GL11_GL_SCISSOR_BOXValue: int32
var GL11_GL_SCISSOR_BOXSet = false
var GL11_GL_SCISSOR_BOXFailed = false
proc GL_SCISSOR_BOX*(t: typedesc[GL11]): int32 =
    if not GL11_GL_SCISSOR_BOXSet:
        GL11_GL_SCISSOR_BOXSet = true
        try:
            GL11_GL_SCISSOR_BOXValue = 3088
        except JException:
            GL11_GL_SCISSOR_BOXFailed = true
            raise
    elif GL11_GL_SCISSOR_BOXFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_SCISSOR_BOXValue

var GL11_GL_SHADE_MODELValue: int32
var GL11_GL_SHADE_MODELSet = false
var GL11_GL_SHADE_MODELFailed = false
proc GL_SHADE_MODEL*(t: typedesc[GL11]): int32 =
    if not GL11_GL_SHADE_MODELSet:
        GL11_GL_SHADE_MODELSet = true
        try:
            GL11_GL_SHADE_MODELValue = 2900
        except JException:
            GL11_GL_SHADE_MODELFailed = true
            raise
    elif GL11_GL_SHADE_MODELFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_SHADE_MODELValue

var GL11_GL_SRC0_ALPHAValue: int32
var GL11_GL_SRC0_ALPHASet = false
var GL11_GL_SRC0_ALPHAFailed = false
proc GL_SRC0_ALPHA*(t: typedesc[GL11]): int32 =
    if not GL11_GL_SRC0_ALPHASet:
        GL11_GL_SRC0_ALPHASet = true
        try:
            GL11_GL_SRC0_ALPHAValue = 34184
        except JException:
            GL11_GL_SRC0_ALPHAFailed = true
            raise
    elif GL11_GL_SRC0_ALPHAFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_SRC0_ALPHAValue

var GL11_GL_SRC0_RGBValue: int32
var GL11_GL_SRC0_RGBSet = false
var GL11_GL_SRC0_RGBFailed = false
proc GL_SRC0_RGB*(t: typedesc[GL11]): int32 =
    if not GL11_GL_SRC0_RGBSet:
        GL11_GL_SRC0_RGBSet = true
        try:
            GL11_GL_SRC0_RGBValue = 34176
        except JException:
            GL11_GL_SRC0_RGBFailed = true
            raise
    elif GL11_GL_SRC0_RGBFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_SRC0_RGBValue

var GL11_GL_SRC1_ALPHAValue: int32
var GL11_GL_SRC1_ALPHASet = false
var GL11_GL_SRC1_ALPHAFailed = false
proc GL_SRC1_ALPHA*(t: typedesc[GL11]): int32 =
    if not GL11_GL_SRC1_ALPHASet:
        GL11_GL_SRC1_ALPHASet = true
        try:
            GL11_GL_SRC1_ALPHAValue = 34185
        except JException:
            GL11_GL_SRC1_ALPHAFailed = true
            raise
    elif GL11_GL_SRC1_ALPHAFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_SRC1_ALPHAValue

var GL11_GL_SRC1_RGBValue: int32
var GL11_GL_SRC1_RGBSet = false
var GL11_GL_SRC1_RGBFailed = false
proc GL_SRC1_RGB*(t: typedesc[GL11]): int32 =
    if not GL11_GL_SRC1_RGBSet:
        GL11_GL_SRC1_RGBSet = true
        try:
            GL11_GL_SRC1_RGBValue = 34177
        except JException:
            GL11_GL_SRC1_RGBFailed = true
            raise
    elif GL11_GL_SRC1_RGBFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_SRC1_RGBValue

var GL11_GL_SRC2_ALPHAValue: int32
var GL11_GL_SRC2_ALPHASet = false
var GL11_GL_SRC2_ALPHAFailed = false
proc GL_SRC2_ALPHA*(t: typedesc[GL11]): int32 =
    if not GL11_GL_SRC2_ALPHASet:
        GL11_GL_SRC2_ALPHASet = true
        try:
            GL11_GL_SRC2_ALPHAValue = 34186
        except JException:
            GL11_GL_SRC2_ALPHAFailed = true
            raise
    elif GL11_GL_SRC2_ALPHAFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_SRC2_ALPHAValue

var GL11_GL_SRC2_RGBValue: int32
var GL11_GL_SRC2_RGBSet = false
var GL11_GL_SRC2_RGBFailed = false
proc GL_SRC2_RGB*(t: typedesc[GL11]): int32 =
    if not GL11_GL_SRC2_RGBSet:
        GL11_GL_SRC2_RGBSet = true
        try:
            GL11_GL_SRC2_RGBValue = 34178
        except JException:
            GL11_GL_SRC2_RGBFailed = true
            raise
    elif GL11_GL_SRC2_RGBFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_SRC2_RGBValue

var GL11_GL_STATIC_DRAWValue: int32
var GL11_GL_STATIC_DRAWSet = false
var GL11_GL_STATIC_DRAWFailed = false
proc GL_STATIC_DRAW*(t: typedesc[GL11]): int32 =
    if not GL11_GL_STATIC_DRAWSet:
        GL11_GL_STATIC_DRAWSet = true
        try:
            GL11_GL_STATIC_DRAWValue = 35044
        except JException:
            GL11_GL_STATIC_DRAWFailed = true
            raise
    elif GL11_GL_STATIC_DRAWFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_STATIC_DRAWValue

var GL11_GL_STENCIL_CLEAR_VALUEValue: int32
var GL11_GL_STENCIL_CLEAR_VALUESet = false
var GL11_GL_STENCIL_CLEAR_VALUEFailed = false
proc GL_STENCIL_CLEAR_VALUE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_STENCIL_CLEAR_VALUESet:
        GL11_GL_STENCIL_CLEAR_VALUESet = true
        try:
            GL11_GL_STENCIL_CLEAR_VALUEValue = 2961
        except JException:
            GL11_GL_STENCIL_CLEAR_VALUEFailed = true
            raise
    elif GL11_GL_STENCIL_CLEAR_VALUEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_STENCIL_CLEAR_VALUEValue

var GL11_GL_STENCIL_FAILValue: int32
var GL11_GL_STENCIL_FAILSet = false
var GL11_GL_STENCIL_FAILFailed = false
proc GL_STENCIL_FAIL*(t: typedesc[GL11]): int32 =
    if not GL11_GL_STENCIL_FAILSet:
        GL11_GL_STENCIL_FAILSet = true
        try:
            GL11_GL_STENCIL_FAILValue = 2964
        except JException:
            GL11_GL_STENCIL_FAILFailed = true
            raise
    elif GL11_GL_STENCIL_FAILFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_STENCIL_FAILValue

var GL11_GL_STENCIL_FUNCValue: int32
var GL11_GL_STENCIL_FUNCSet = false
var GL11_GL_STENCIL_FUNCFailed = false
proc GL_STENCIL_FUNC*(t: typedesc[GL11]): int32 =
    if not GL11_GL_STENCIL_FUNCSet:
        GL11_GL_STENCIL_FUNCSet = true
        try:
            GL11_GL_STENCIL_FUNCValue = 2962
        except JException:
            GL11_GL_STENCIL_FUNCFailed = true
            raise
    elif GL11_GL_STENCIL_FUNCFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_STENCIL_FUNCValue

var GL11_GL_STENCIL_PASS_DEPTH_FAILValue: int32
var GL11_GL_STENCIL_PASS_DEPTH_FAILSet = false
var GL11_GL_STENCIL_PASS_DEPTH_FAILFailed = false
proc GL_STENCIL_PASS_DEPTH_FAIL*(t: typedesc[GL11]): int32 =
    if not GL11_GL_STENCIL_PASS_DEPTH_FAILSet:
        GL11_GL_STENCIL_PASS_DEPTH_FAILSet = true
        try:
            GL11_GL_STENCIL_PASS_DEPTH_FAILValue = 2965
        except JException:
            GL11_GL_STENCIL_PASS_DEPTH_FAILFailed = true
            raise
    elif GL11_GL_STENCIL_PASS_DEPTH_FAILFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_STENCIL_PASS_DEPTH_FAILValue

var GL11_GL_STENCIL_PASS_DEPTH_PASSValue: int32
var GL11_GL_STENCIL_PASS_DEPTH_PASSSet = false
var GL11_GL_STENCIL_PASS_DEPTH_PASSFailed = false
proc GL_STENCIL_PASS_DEPTH_PASS*(t: typedesc[GL11]): int32 =
    if not GL11_GL_STENCIL_PASS_DEPTH_PASSSet:
        GL11_GL_STENCIL_PASS_DEPTH_PASSSet = true
        try:
            GL11_GL_STENCIL_PASS_DEPTH_PASSValue = 2966
        except JException:
            GL11_GL_STENCIL_PASS_DEPTH_PASSFailed = true
            raise
    elif GL11_GL_STENCIL_PASS_DEPTH_PASSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_STENCIL_PASS_DEPTH_PASSValue

var GL11_GL_STENCIL_REFValue: int32
var GL11_GL_STENCIL_REFSet = false
var GL11_GL_STENCIL_REFFailed = false
proc GL_STENCIL_REF*(t: typedesc[GL11]): int32 =
    if not GL11_GL_STENCIL_REFSet:
        GL11_GL_STENCIL_REFSet = true
        try:
            GL11_GL_STENCIL_REFValue = 2967
        except JException:
            GL11_GL_STENCIL_REFFailed = true
            raise
    elif GL11_GL_STENCIL_REFFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_STENCIL_REFValue

var GL11_GL_STENCIL_VALUE_MASKValue: int32
var GL11_GL_STENCIL_VALUE_MASKSet = false
var GL11_GL_STENCIL_VALUE_MASKFailed = false
proc GL_STENCIL_VALUE_MASK*(t: typedesc[GL11]): int32 =
    if not GL11_GL_STENCIL_VALUE_MASKSet:
        GL11_GL_STENCIL_VALUE_MASKSet = true
        try:
            GL11_GL_STENCIL_VALUE_MASKValue = 2963
        except JException:
            GL11_GL_STENCIL_VALUE_MASKFailed = true
            raise
    elif GL11_GL_STENCIL_VALUE_MASKFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_STENCIL_VALUE_MASKValue

var GL11_GL_STENCIL_WRITEMASKValue: int32
var GL11_GL_STENCIL_WRITEMASKSet = false
var GL11_GL_STENCIL_WRITEMASKFailed = false
proc GL_STENCIL_WRITEMASK*(t: typedesc[GL11]): int32 =
    if not GL11_GL_STENCIL_WRITEMASKSet:
        GL11_GL_STENCIL_WRITEMASKSet = true
        try:
            GL11_GL_STENCIL_WRITEMASKValue = 2968
        except JException:
            GL11_GL_STENCIL_WRITEMASKFailed = true
            raise
    elif GL11_GL_STENCIL_WRITEMASKFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_STENCIL_WRITEMASKValue

var GL11_GL_SUBTRACTValue: int32
var GL11_GL_SUBTRACTSet = false
var GL11_GL_SUBTRACTFailed = false
proc GL_SUBTRACT*(t: typedesc[GL11]): int32 =
    if not GL11_GL_SUBTRACTSet:
        GL11_GL_SUBTRACTSet = true
        try:
            GL11_GL_SUBTRACTValue = 34023
        except JException:
            GL11_GL_SUBTRACTFailed = true
            raise
    elif GL11_GL_SUBTRACTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_SUBTRACTValue

var GL11_GL_TEXTURE_BINDING_2DValue: int32
var GL11_GL_TEXTURE_BINDING_2DSet = false
var GL11_GL_TEXTURE_BINDING_2DFailed = false
proc GL_TEXTURE_BINDING_2D*(t: typedesc[GL11]): int32 =
    if not GL11_GL_TEXTURE_BINDING_2DSet:
        GL11_GL_TEXTURE_BINDING_2DSet = true
        try:
            GL11_GL_TEXTURE_BINDING_2DValue = 32873
        except JException:
            GL11_GL_TEXTURE_BINDING_2DFailed = true
            raise
    elif GL11_GL_TEXTURE_BINDING_2DFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_TEXTURE_BINDING_2DValue

var GL11_GL_TEXTURE_COORD_ARRAY_BUFFER_BINDINGValue: int32
var GL11_GL_TEXTURE_COORD_ARRAY_BUFFER_BINDINGSet = false
var GL11_GL_TEXTURE_COORD_ARRAY_BUFFER_BINDINGFailed = false
proc GL_TEXTURE_COORD_ARRAY_BUFFER_BINDING*(t: typedesc[GL11]): int32 =
    if not GL11_GL_TEXTURE_COORD_ARRAY_BUFFER_BINDINGSet:
        GL11_GL_TEXTURE_COORD_ARRAY_BUFFER_BINDINGSet = true
        try:
            GL11_GL_TEXTURE_COORD_ARRAY_BUFFER_BINDINGValue = 34970
        except JException:
            GL11_GL_TEXTURE_COORD_ARRAY_BUFFER_BINDINGFailed = true
            raise
    elif GL11_GL_TEXTURE_COORD_ARRAY_BUFFER_BINDINGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_TEXTURE_COORD_ARRAY_BUFFER_BINDINGValue

var GL11_GL_TEXTURE_COORD_ARRAY_POINTERValue: int32
var GL11_GL_TEXTURE_COORD_ARRAY_POINTERSet = false
var GL11_GL_TEXTURE_COORD_ARRAY_POINTERFailed = false
proc GL_TEXTURE_COORD_ARRAY_POINTER*(t: typedesc[GL11]): int32 =
    if not GL11_GL_TEXTURE_COORD_ARRAY_POINTERSet:
        GL11_GL_TEXTURE_COORD_ARRAY_POINTERSet = true
        try:
            GL11_GL_TEXTURE_COORD_ARRAY_POINTERValue = 32914
        except JException:
            GL11_GL_TEXTURE_COORD_ARRAY_POINTERFailed = true
            raise
    elif GL11_GL_TEXTURE_COORD_ARRAY_POINTERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_TEXTURE_COORD_ARRAY_POINTERValue

var GL11_GL_TEXTURE_COORD_ARRAY_SIZEValue: int32
var GL11_GL_TEXTURE_COORD_ARRAY_SIZESet = false
var GL11_GL_TEXTURE_COORD_ARRAY_SIZEFailed = false
proc GL_TEXTURE_COORD_ARRAY_SIZE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_TEXTURE_COORD_ARRAY_SIZESet:
        GL11_GL_TEXTURE_COORD_ARRAY_SIZESet = true
        try:
            GL11_GL_TEXTURE_COORD_ARRAY_SIZEValue = 32904
        except JException:
            GL11_GL_TEXTURE_COORD_ARRAY_SIZEFailed = true
            raise
    elif GL11_GL_TEXTURE_COORD_ARRAY_SIZEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_TEXTURE_COORD_ARRAY_SIZEValue

var GL11_GL_TEXTURE_COORD_ARRAY_STRIDEValue: int32
var GL11_GL_TEXTURE_COORD_ARRAY_STRIDESet = false
var GL11_GL_TEXTURE_COORD_ARRAY_STRIDEFailed = false
proc GL_TEXTURE_COORD_ARRAY_STRIDE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_TEXTURE_COORD_ARRAY_STRIDESet:
        GL11_GL_TEXTURE_COORD_ARRAY_STRIDESet = true
        try:
            GL11_GL_TEXTURE_COORD_ARRAY_STRIDEValue = 32906
        except JException:
            GL11_GL_TEXTURE_COORD_ARRAY_STRIDEFailed = true
            raise
    elif GL11_GL_TEXTURE_COORD_ARRAY_STRIDEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_TEXTURE_COORD_ARRAY_STRIDEValue

var GL11_GL_TEXTURE_COORD_ARRAY_TYPEValue: int32
var GL11_GL_TEXTURE_COORD_ARRAY_TYPESet = false
var GL11_GL_TEXTURE_COORD_ARRAY_TYPEFailed = false
proc GL_TEXTURE_COORD_ARRAY_TYPE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_TEXTURE_COORD_ARRAY_TYPESet:
        GL11_GL_TEXTURE_COORD_ARRAY_TYPESet = true
        try:
            GL11_GL_TEXTURE_COORD_ARRAY_TYPEValue = 32905
        except JException:
            GL11_GL_TEXTURE_COORD_ARRAY_TYPEFailed = true
            raise
    elif GL11_GL_TEXTURE_COORD_ARRAY_TYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_TEXTURE_COORD_ARRAY_TYPEValue

var GL11_GL_TEXTURE_MATRIXValue: int32
var GL11_GL_TEXTURE_MATRIXSet = false
var GL11_GL_TEXTURE_MATRIXFailed = false
proc GL_TEXTURE_MATRIX*(t: typedesc[GL11]): int32 =
    if not GL11_GL_TEXTURE_MATRIXSet:
        GL11_GL_TEXTURE_MATRIXSet = true
        try:
            GL11_GL_TEXTURE_MATRIXValue = 2984
        except JException:
            GL11_GL_TEXTURE_MATRIXFailed = true
            raise
    elif GL11_GL_TEXTURE_MATRIXFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_TEXTURE_MATRIXValue

var GL11_GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OESValue: int32
var GL11_GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OESSet = false
var GL11_GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OESFailed = false
proc GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OES*(t: typedesc[GL11]): int32 =
    if not GL11_GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OESSet:
        GL11_GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OESSet = true
        try:
            GL11_GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OESValue = 35215
        except JException:
            GL11_GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OESFailed = true
            raise
    elif GL11_GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_TEXTURE_MATRIX_FLOAT_AS_INT_BITS_OESValue

var GL11_GL_TEXTURE_STACK_DEPTHValue: int32
var GL11_GL_TEXTURE_STACK_DEPTHSet = false
var GL11_GL_TEXTURE_STACK_DEPTHFailed = false
proc GL_TEXTURE_STACK_DEPTH*(t: typedesc[GL11]): int32 =
    if not GL11_GL_TEXTURE_STACK_DEPTHSet:
        GL11_GL_TEXTURE_STACK_DEPTHSet = true
        try:
            GL11_GL_TEXTURE_STACK_DEPTHValue = 2981
        except JException:
            GL11_GL_TEXTURE_STACK_DEPTHFailed = true
            raise
    elif GL11_GL_TEXTURE_STACK_DEPTHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_TEXTURE_STACK_DEPTHValue

var GL11_GL_VERTEX_ARRAY_BUFFER_BINDINGValue: int32
var GL11_GL_VERTEX_ARRAY_BUFFER_BINDINGSet = false
var GL11_GL_VERTEX_ARRAY_BUFFER_BINDINGFailed = false
proc GL_VERTEX_ARRAY_BUFFER_BINDING*(t: typedesc[GL11]): int32 =
    if not GL11_GL_VERTEX_ARRAY_BUFFER_BINDINGSet:
        GL11_GL_VERTEX_ARRAY_BUFFER_BINDINGSet = true
        try:
            GL11_GL_VERTEX_ARRAY_BUFFER_BINDINGValue = 34966
        except JException:
            GL11_GL_VERTEX_ARRAY_BUFFER_BINDINGFailed = true
            raise
    elif GL11_GL_VERTEX_ARRAY_BUFFER_BINDINGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_VERTEX_ARRAY_BUFFER_BINDINGValue

var GL11_GL_VERTEX_ARRAY_POINTERValue: int32
var GL11_GL_VERTEX_ARRAY_POINTERSet = false
var GL11_GL_VERTEX_ARRAY_POINTERFailed = false
proc GL_VERTEX_ARRAY_POINTER*(t: typedesc[GL11]): int32 =
    if not GL11_GL_VERTEX_ARRAY_POINTERSet:
        GL11_GL_VERTEX_ARRAY_POINTERSet = true
        try:
            GL11_GL_VERTEX_ARRAY_POINTERValue = 32910
        except JException:
            GL11_GL_VERTEX_ARRAY_POINTERFailed = true
            raise
    elif GL11_GL_VERTEX_ARRAY_POINTERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_VERTEX_ARRAY_POINTERValue

var GL11_GL_VERTEX_ARRAY_SIZEValue: int32
var GL11_GL_VERTEX_ARRAY_SIZESet = false
var GL11_GL_VERTEX_ARRAY_SIZEFailed = false
proc GL_VERTEX_ARRAY_SIZE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_VERTEX_ARRAY_SIZESet:
        GL11_GL_VERTEX_ARRAY_SIZESet = true
        try:
            GL11_GL_VERTEX_ARRAY_SIZEValue = 32890
        except JException:
            GL11_GL_VERTEX_ARRAY_SIZEFailed = true
            raise
    elif GL11_GL_VERTEX_ARRAY_SIZEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_VERTEX_ARRAY_SIZEValue

var GL11_GL_VERTEX_ARRAY_STRIDEValue: int32
var GL11_GL_VERTEX_ARRAY_STRIDESet = false
var GL11_GL_VERTEX_ARRAY_STRIDEFailed = false
proc GL_VERTEX_ARRAY_STRIDE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_VERTEX_ARRAY_STRIDESet:
        GL11_GL_VERTEX_ARRAY_STRIDESet = true
        try:
            GL11_GL_VERTEX_ARRAY_STRIDEValue = 32892
        except JException:
            GL11_GL_VERTEX_ARRAY_STRIDEFailed = true
            raise
    elif GL11_GL_VERTEX_ARRAY_STRIDEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_VERTEX_ARRAY_STRIDEValue

var GL11_GL_VERTEX_ARRAY_TYPEValue: int32
var GL11_GL_VERTEX_ARRAY_TYPESet = false
var GL11_GL_VERTEX_ARRAY_TYPEFailed = false
proc GL_VERTEX_ARRAY_TYPE*(t: typedesc[GL11]): int32 =
    if not GL11_GL_VERTEX_ARRAY_TYPESet:
        GL11_GL_VERTEX_ARRAY_TYPESet = true
        try:
            GL11_GL_VERTEX_ARRAY_TYPEValue = 32891
        except JException:
            GL11_GL_VERTEX_ARRAY_TYPEFailed = true
            raise
    elif GL11_GL_VERTEX_ARRAY_TYPEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_VERTEX_ARRAY_TYPEValue

var GL11_GL_VIEWPORTValue: int32
var GL11_GL_VIEWPORTSet = false
var GL11_GL_VIEWPORTFailed = false
proc GL_VIEWPORT*(t: typedesc[GL11]): int32 =
    if not GL11_GL_VIEWPORTSet:
        GL11_GL_VIEWPORTSet = true
        try:
            GL11_GL_VIEWPORTValue = 2978
        except JException:
            GL11_GL_VIEWPORTFailed = true
            raise
    elif GL11_GL_VIEWPORTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_VIEWPORTValue

var GL11_GL_WRITE_ONLYValue: int32
var GL11_GL_WRITE_ONLYSet = false
var GL11_GL_WRITE_ONLYFailed = false
proc GL_WRITE_ONLY*(t: typedesc[GL11]): int32 =
    if not GL11_GL_WRITE_ONLYSet:
        GL11_GL_WRITE_ONLYSet = true
        try:
            GL11_GL_WRITE_ONLYValue = 35001
        except JException:
            GL11_GL_WRITE_ONLYFailed = true
            raise
    elif GL11_GL_WRITE_ONLYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL11")
    GL11_GL_WRITE_ONLYValue



method glBindBuffer*(this: GL11, target: int32, buffer: int32) {.base.} =
        raise newJException("AbstractMethodError", "glBindBuffer")

method glBufferData*(this: GL11, target: int32, size: int32, data: Buffer, usage: int32) {.base.} =
        raise newJException("AbstractMethodError", "glBufferData")

method glBufferSubData*(this: GL11, target: int32, offset: int32, size: int32, data: Buffer) {.base.} =
        raise newJException("AbstractMethodError", "glBufferSubData")

method glClipPlanef*(this: GL11, plane: int32, equation: JArray[float32], offset: int32) {.base.} =
        raise newJException("AbstractMethodError", "glClipPlanef")

method glClipPlanef*(this: GL11, plane: int32, equation: FloatBuffer) {.base.} =
        raise newJException("AbstractMethodError", "glClipPlanef")

method glColor4ub*(this: GL11, red: int8, green: int8, blue: int8, alpha: int8) {.base.} =
        raise newJException("AbstractMethodError", "glColor4ub")

method glColorPointer*(this: GL11, size: int32, `type`: int32, stride: int32, offset: int32) =
        raise newJException("AbstractMethodError", "glColorPointer")

method glDeleteBuffers*(this: GL11, n: int32, buffers: JArray[int32], offset: int32) {.base.} =
        raise newJException("AbstractMethodError", "glDeleteBuffers")

method glDeleteBuffers*(this: GL11, n: int32, buffers: IntBuffer) {.base.} =
        raise newJException("AbstractMethodError", "glDeleteBuffers")

method glDrawElements*(this: GL11, mode: int32, count: int32, `type`: int32, offset: int32) =
        raise newJException("AbstractMethodError", "glDrawElements")

method glGenBuffers*(this: GL11, n: int32, buffers: JArray[int32], offset: int32) {.base.} =
        raise newJException("AbstractMethodError", "glGenBuffers")

method glGenBuffers*(this: GL11, n: int32, buffers: IntBuffer) {.base.} =
        raise newJException("AbstractMethodError", "glGenBuffers")

method glGetBufferParameteriv*(this: GL11, target: int32, pname: int32, params: JArray[int32], offset: int32) {.base.} =
        raise newJException("AbstractMethodError", "glGetBufferParameteriv")

method glGetBufferParameteriv*(this: GL11, target: int32, pname: int32, params: IntBuffer) {.base.} =
        raise newJException("AbstractMethodError", "glGetBufferParameteriv")

method glGetClipPlanef*(this: GL11, pname: int32, eqn: JArray[float32], offset: int32) {.base.} =
        raise newJException("AbstractMethodError", "glGetClipPlanef")

method glGetClipPlanef*(this: GL11, pname: int32, eqn: FloatBuffer) {.base.} =
        raise newJException("AbstractMethodError", "glGetClipPlanef")

method glGetFloatv*(this: GL11, pname: int32, params: JArray[float32], offset: int32) {.base.} =
        raise newJException("AbstractMethodError", "glGetFloatv")

method glGetFloatv*(this: GL11, pname: int32, params: FloatBuffer) {.base.} =
        raise newJException("AbstractMethodError", "glGetFloatv")

method glGetLightfv*(this: GL11, light: int32, pname: int32, params: JArray[float32], offset: int32) {.base.} =
        raise newJException("AbstractMethodError", "glGetLightfv")

method glGetLightfv*(this: GL11, light: int32, pname: int32, params: FloatBuffer) {.base.} =
        raise newJException("AbstractMethodError", "glGetLightfv")

method glGetMaterialfv*(this: GL11, face: int32, pname: int32, params: JArray[float32], offset: int32) {.base.} =
        raise newJException("AbstractMethodError", "glGetMaterialfv")

method glGetMaterialfv*(this: GL11, face: int32, pname: int32, params: FloatBuffer) {.base.} =
        raise newJException("AbstractMethodError", "glGetMaterialfv")

method glGetTexEnviv*(this: GL11, env: int32, pname: int32, params: JArray[int32], offset: int32) {.base.} =
        raise newJException("AbstractMethodError", "glGetTexEnviv")

method glGetTexEnviv*(this: GL11, env: int32, pname: int32, params: IntBuffer) {.base.} =
        raise newJException("AbstractMethodError", "glGetTexEnviv")

method glGetTexParameterfv*(this: GL11, target: int32, pname: int32, params: JArray[float32], offset: int32) {.base.} =
        raise newJException("AbstractMethodError", "glGetTexParameterfv")

method glGetTexParameterfv*(this: GL11, target: int32, pname: int32, params: FloatBuffer) {.base.} =
        raise newJException("AbstractMethodError", "glGetTexParameterfv")

method glGetTexParameteriv*(this: GL11, target: int32, pname: int32, params: JArray[int32], offset: int32) {.base.} =
        raise newJException("AbstractMethodError", "glGetTexParameteriv")

method glGetTexParameteriv*(this: GL11, target: int32, pname: int32, params: IntBuffer) {.base.} =
        raise newJException("AbstractMethodError", "glGetTexParameteriv")

method glIsBuffer*(this: GL11, buffer: int32): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "glIsBuffer")

method glIsEnabled*(this: GL11, cap: int32): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "glIsEnabled")

method glIsTexture*(this: GL11, texture: int32): bool {.base, discardable.} =
        raise newJException("AbstractMethodError", "glIsTexture")

method glNormalPointer*(this: GL11, `type`: int32, stride: int32, offset: int32) =
        raise newJException("AbstractMethodError", "glNormalPointer")

method glPointParameterf*(this: GL11, pname: int32, param: float32) {.base.} =
        raise newJException("AbstractMethodError", "glPointParameterf")

method glPointParameterfv*(this: GL11, pname: int32, params: JArray[float32], offset: int32) {.base.} =
        raise newJException("AbstractMethodError", "glPointParameterfv")

method glPointParameterfv*(this: GL11, pname: int32, params: FloatBuffer) {.base.} =
        raise newJException("AbstractMethodError", "glPointParameterfv")

method glTexCoordPointer*(this: GL11, size: int32, `type`: int32, stride: int32, offset: int32) =
        raise newJException("AbstractMethodError", "glTexCoordPointer")

method glTexEnvi*(this: GL11, target: int32, pname: int32, param: int32) {.base.} =
        raise newJException("AbstractMethodError", "glTexEnvi")

method glTexEnviv*(this: GL11, target: int32, pname: int32, params: JArray[int32], offset: int32) {.base.} =
        raise newJException("AbstractMethodError", "glTexEnviv")

method glTexEnviv*(this: GL11, target: int32, pname: int32, params: IntBuffer) {.base.} =
        raise newJException("AbstractMethodError", "glTexEnviv")

method glTexParameterfv*(this: GL11, target: int32, pname: int32, params: JArray[float32], offset: int32) {.base.} =
        raise newJException("AbstractMethodError", "glTexParameterfv")

method glTexParameterfv*(this: GL11, target: int32, pname: int32, params: FloatBuffer) {.base.} =
        raise newJException("AbstractMethodError", "glTexParameterfv")

method glTexParameteri*(this: GL11, target: int32, pname: int32, param: int32) =
        raise newJException("AbstractMethodError", "glTexParameteri")

method glTexParameteriv*(this: GL11, target: int32, pname: int32, params: JArray[int32], offset: int32) {.base.} =
        raise newJException("AbstractMethodError", "glTexParameteriv")

method glTexParameteriv*(this: GL11, target: int32, pname: int32, params: IntBuffer) {.base.} =
        raise newJException("AbstractMethodError", "glTexParameteriv")

method glVertexPointer*(this: GL11, size: int32, `type`: int32, stride: int32, offset: int32) =
        raise newJException("AbstractMethodError", "glVertexPointer")

