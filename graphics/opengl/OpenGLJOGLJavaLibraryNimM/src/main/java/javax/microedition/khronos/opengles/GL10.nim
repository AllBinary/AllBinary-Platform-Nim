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
import javax/microedition/khronos/opengles/GL as GLModule
export GLModule

type
    GL10* = ref object of GL

proc newGL10*(): GL10 = GL10()

var GL10_GL_ADDValue: int32
var GL10_GL_ADDSet = false
var GL10_GL_ADDFailed = false
proc GL_ADD*(t: typedesc[GL10]): int32 =
    if not GL10_GL_ADDSet:
        GL10_GL_ADDSet = true
        try:
            GL10_GL_ADDValue = 260
        except JException:
            GL10_GL_ADDFailed = true
            raise
    elif GL10_GL_ADDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_ADDValue

var GL10_GL_ALIASED_LINE_WIDTH_RANGEValue: int32
var GL10_GL_ALIASED_LINE_WIDTH_RANGESet = false
var GL10_GL_ALIASED_LINE_WIDTH_RANGEFailed = false
proc GL_ALIASED_LINE_WIDTH_RANGE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_ALIASED_LINE_WIDTH_RANGESet:
        GL10_GL_ALIASED_LINE_WIDTH_RANGESet = true
        try:
            GL10_GL_ALIASED_LINE_WIDTH_RANGEValue = 33902
        except JException:
            GL10_GL_ALIASED_LINE_WIDTH_RANGEFailed = true
            raise
    elif GL10_GL_ALIASED_LINE_WIDTH_RANGEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_ALIASED_LINE_WIDTH_RANGEValue

var GL10_GL_ALIASED_POINT_SIZE_RANGEValue: int32
var GL10_GL_ALIASED_POINT_SIZE_RANGESet = false
var GL10_GL_ALIASED_POINT_SIZE_RANGEFailed = false
proc GL_ALIASED_POINT_SIZE_RANGE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_ALIASED_POINT_SIZE_RANGESet:
        GL10_GL_ALIASED_POINT_SIZE_RANGESet = true
        try:
            GL10_GL_ALIASED_POINT_SIZE_RANGEValue = 33901
        except JException:
            GL10_GL_ALIASED_POINT_SIZE_RANGEFailed = true
            raise
    elif GL10_GL_ALIASED_POINT_SIZE_RANGEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_ALIASED_POINT_SIZE_RANGEValue

var GL10_GL_ALPHAValue: int32
var GL10_GL_ALPHASet = false
var GL10_GL_ALPHAFailed = false
proc GL_ALPHA*(t: typedesc[GL10]): int32 =
    if not GL10_GL_ALPHASet:
        GL10_GL_ALPHASet = true
        try:
            GL10_GL_ALPHAValue = 6406
        except JException:
            GL10_GL_ALPHAFailed = true
            raise
    elif GL10_GL_ALPHAFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_ALPHAValue

var GL10_GL_ALPHA_BITSValue: int32
var GL10_GL_ALPHA_BITSSet = false
var GL10_GL_ALPHA_BITSFailed = false
proc GL_ALPHA_BITS*(t: typedesc[GL10]): int32 =
    if not GL10_GL_ALPHA_BITSSet:
        GL10_GL_ALPHA_BITSSet = true
        try:
            GL10_GL_ALPHA_BITSValue = 3413
        except JException:
            GL10_GL_ALPHA_BITSFailed = true
            raise
    elif GL10_GL_ALPHA_BITSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_ALPHA_BITSValue

var GL10_GL_ALPHA_TESTValue: int32
var GL10_GL_ALPHA_TESTSet = false
var GL10_GL_ALPHA_TESTFailed = false
proc GL_ALPHA_TEST*(t: typedesc[GL10]): int32 =
    if not GL10_GL_ALPHA_TESTSet:
        GL10_GL_ALPHA_TESTSet = true
        try:
            GL10_GL_ALPHA_TESTValue = 3008
        except JException:
            GL10_GL_ALPHA_TESTFailed = true
            raise
    elif GL10_GL_ALPHA_TESTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_ALPHA_TESTValue

var GL10_GL_ALWAYSValue: int32
var GL10_GL_ALWAYSSet = false
var GL10_GL_ALWAYSFailed = false
proc GL_ALWAYS*(t: typedesc[GL10]): int32 =
    if not GL10_GL_ALWAYSSet:
        GL10_GL_ALWAYSSet = true
        try:
            GL10_GL_ALWAYSValue = 519
        except JException:
            GL10_GL_ALWAYSFailed = true
            raise
    elif GL10_GL_ALWAYSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_ALWAYSValue

var GL10_GL_AMBIENTValue: int32
var GL10_GL_AMBIENTSet = false
var GL10_GL_AMBIENTFailed = false
proc GL_AMBIENT*(t: typedesc[GL10]): int32 =
    if not GL10_GL_AMBIENTSet:
        GL10_GL_AMBIENTSet = true
        try:
            GL10_GL_AMBIENTValue = 4608
        except JException:
            GL10_GL_AMBIENTFailed = true
            raise
    elif GL10_GL_AMBIENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_AMBIENTValue

var GL10_GL_AMBIENT_AND_DIFFUSEValue: int32
var GL10_GL_AMBIENT_AND_DIFFUSESet = false
var GL10_GL_AMBIENT_AND_DIFFUSEFailed = false
proc GL_AMBIENT_AND_DIFFUSE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_AMBIENT_AND_DIFFUSESet:
        GL10_GL_AMBIENT_AND_DIFFUSESet = true
        try:
            GL10_GL_AMBIENT_AND_DIFFUSEValue = 5634
        except JException:
            GL10_GL_AMBIENT_AND_DIFFUSEFailed = true
            raise
    elif GL10_GL_AMBIENT_AND_DIFFUSEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_AMBIENT_AND_DIFFUSEValue

var GL10_GL_ANDValue: int32
var GL10_GL_ANDSet = false
var GL10_GL_ANDFailed = false
proc GL_AND*(t: typedesc[GL10]): int32 =
    if not GL10_GL_ANDSet:
        GL10_GL_ANDSet = true
        try:
            GL10_GL_ANDValue = 5377
        except JException:
            GL10_GL_ANDFailed = true
            raise
    elif GL10_GL_ANDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_ANDValue

var GL10_GL_AND_INVERTEDValue: int32
var GL10_GL_AND_INVERTEDSet = false
var GL10_GL_AND_INVERTEDFailed = false
proc GL_AND_INVERTED*(t: typedesc[GL10]): int32 =
    if not GL10_GL_AND_INVERTEDSet:
        GL10_GL_AND_INVERTEDSet = true
        try:
            GL10_GL_AND_INVERTEDValue = 5380
        except JException:
            GL10_GL_AND_INVERTEDFailed = true
            raise
    elif GL10_GL_AND_INVERTEDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_AND_INVERTEDValue

var GL10_GL_AND_REVERSEValue: int32
var GL10_GL_AND_REVERSESet = false
var GL10_GL_AND_REVERSEFailed = false
proc GL_AND_REVERSE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_AND_REVERSESet:
        GL10_GL_AND_REVERSESet = true
        try:
            GL10_GL_AND_REVERSEValue = 5378
        except JException:
            GL10_GL_AND_REVERSEFailed = true
            raise
    elif GL10_GL_AND_REVERSEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_AND_REVERSEValue

var GL10_GL_BACKValue: int32
var GL10_GL_BACKSet = false
var GL10_GL_BACKFailed = false
proc GL_BACK*(t: typedesc[GL10]): int32 =
    if not GL10_GL_BACKSet:
        GL10_GL_BACKSet = true
        try:
            GL10_GL_BACKValue = 1029
        except JException:
            GL10_GL_BACKFailed = true
            raise
    elif GL10_GL_BACKFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_BACKValue

var GL10_GL_BLENDValue: int32
var GL10_GL_BLENDSet = false
var GL10_GL_BLENDFailed = false
proc GL_BLEND*(t: typedesc[GL10]): int32 =
    if not GL10_GL_BLENDSet:
        GL10_GL_BLENDSet = true
        try:
            GL10_GL_BLENDValue = 3042
        except JException:
            GL10_GL_BLENDFailed = true
            raise
    elif GL10_GL_BLENDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_BLENDValue

var GL10_GL_BLUE_BITSValue: int32
var GL10_GL_BLUE_BITSSet = false
var GL10_GL_BLUE_BITSFailed = false
proc GL_BLUE_BITS*(t: typedesc[GL10]): int32 =
    if not GL10_GL_BLUE_BITSSet:
        GL10_GL_BLUE_BITSSet = true
        try:
            GL10_GL_BLUE_BITSValue = 3412
        except JException:
            GL10_GL_BLUE_BITSFailed = true
            raise
    elif GL10_GL_BLUE_BITSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_BLUE_BITSValue

var GL10_GL_BYTEValue: int32
var GL10_GL_BYTESet = false
var GL10_GL_BYTEFailed = false
proc GL_BYTE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_BYTESet:
        GL10_GL_BYTESet = true
        try:
            GL10_GL_BYTEValue = 5120
        except JException:
            GL10_GL_BYTEFailed = true
            raise
    elif GL10_GL_BYTEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_BYTEValue

var GL10_GL_CCWValue: int32
var GL10_GL_CCWSet = false
var GL10_GL_CCWFailed = false
proc GL_CCW*(t: typedesc[GL10]): int32 =
    if not GL10_GL_CCWSet:
        GL10_GL_CCWSet = true
        try:
            GL10_GL_CCWValue = 2305
        except JException:
            GL10_GL_CCWFailed = true
            raise
    elif GL10_GL_CCWFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_CCWValue

var GL10_GL_CLAMP_TO_EDGEValue: int32
var GL10_GL_CLAMP_TO_EDGESet = false
var GL10_GL_CLAMP_TO_EDGEFailed = false
proc GL_CLAMP_TO_EDGE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_CLAMP_TO_EDGESet:
        GL10_GL_CLAMP_TO_EDGESet = true
        try:
            GL10_GL_CLAMP_TO_EDGEValue = 33071
        except JException:
            GL10_GL_CLAMP_TO_EDGEFailed = true
            raise
    elif GL10_GL_CLAMP_TO_EDGEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_CLAMP_TO_EDGEValue

var GL10_GL_CLEARValue: int32
var GL10_GL_CLEARSet = false
var GL10_GL_CLEARFailed = false
proc GL_CLEAR*(t: typedesc[GL10]): int32 =
    if not GL10_GL_CLEARSet:
        GL10_GL_CLEARSet = true
        try:
            GL10_GL_CLEARValue = 5376
        except JException:
            GL10_GL_CLEARFailed = true
            raise
    elif GL10_GL_CLEARFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_CLEARValue

var GL10_GL_COLOR_ARRAYValue: int32
var GL10_GL_COLOR_ARRAYSet = false
var GL10_GL_COLOR_ARRAYFailed = false
proc GL_COLOR_ARRAY*(t: typedesc[GL10]): int32 =
    if not GL10_GL_COLOR_ARRAYSet:
        GL10_GL_COLOR_ARRAYSet = true
        try:
            GL10_GL_COLOR_ARRAYValue = 32886
        except JException:
            GL10_GL_COLOR_ARRAYFailed = true
            raise
    elif GL10_GL_COLOR_ARRAYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_COLOR_ARRAYValue

var GL10_GL_COLOR_BUFFER_BITValue: int32
var GL10_GL_COLOR_BUFFER_BITSet = false
var GL10_GL_COLOR_BUFFER_BITFailed = false
proc GL_COLOR_BUFFER_BIT*(t: typedesc[GL10]): int32 =
    if not GL10_GL_COLOR_BUFFER_BITSet:
        GL10_GL_COLOR_BUFFER_BITSet = true
        try:
            GL10_GL_COLOR_BUFFER_BITValue = 16384
        except JException:
            GL10_GL_COLOR_BUFFER_BITFailed = true
            raise
    elif GL10_GL_COLOR_BUFFER_BITFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_COLOR_BUFFER_BITValue

var GL10_GL_COLOR_LOGIC_OPValue: int32
var GL10_GL_COLOR_LOGIC_OPSet = false
var GL10_GL_COLOR_LOGIC_OPFailed = false
proc GL_COLOR_LOGIC_OP*(t: typedesc[GL10]): int32 =
    if not GL10_GL_COLOR_LOGIC_OPSet:
        GL10_GL_COLOR_LOGIC_OPSet = true
        try:
            GL10_GL_COLOR_LOGIC_OPValue = 3058
        except JException:
            GL10_GL_COLOR_LOGIC_OPFailed = true
            raise
    elif GL10_GL_COLOR_LOGIC_OPFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_COLOR_LOGIC_OPValue

var GL10_GL_COLOR_MATERIALValue: int32
var GL10_GL_COLOR_MATERIALSet = false
var GL10_GL_COLOR_MATERIALFailed = false
proc GL_COLOR_MATERIAL*(t: typedesc[GL10]): int32 =
    if not GL10_GL_COLOR_MATERIALSet:
        GL10_GL_COLOR_MATERIALSet = true
        try:
            GL10_GL_COLOR_MATERIALValue = 2903
        except JException:
            GL10_GL_COLOR_MATERIALFailed = true
            raise
    elif GL10_GL_COLOR_MATERIALFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_COLOR_MATERIALValue

var GL10_GL_COMPRESSED_TEXTURE_FORMATSValue: int32
var GL10_GL_COMPRESSED_TEXTURE_FORMATSSet = false
var GL10_GL_COMPRESSED_TEXTURE_FORMATSFailed = false
proc GL_COMPRESSED_TEXTURE_FORMATS*(t: typedesc[GL10]): int32 =
    if not GL10_GL_COMPRESSED_TEXTURE_FORMATSSet:
        GL10_GL_COMPRESSED_TEXTURE_FORMATSSet = true
        try:
            GL10_GL_COMPRESSED_TEXTURE_FORMATSValue = 34467
        except JException:
            GL10_GL_COMPRESSED_TEXTURE_FORMATSFailed = true
            raise
    elif GL10_GL_COMPRESSED_TEXTURE_FORMATSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_COMPRESSED_TEXTURE_FORMATSValue

var GL10_GL_CONSTANT_ATTENUATIONValue: int32
var GL10_GL_CONSTANT_ATTENUATIONSet = false
var GL10_GL_CONSTANT_ATTENUATIONFailed = false
proc GL_CONSTANT_ATTENUATION*(t: typedesc[GL10]): int32 =
    if not GL10_GL_CONSTANT_ATTENUATIONSet:
        GL10_GL_CONSTANT_ATTENUATIONSet = true
        try:
            GL10_GL_CONSTANT_ATTENUATIONValue = 4615
        except JException:
            GL10_GL_CONSTANT_ATTENUATIONFailed = true
            raise
    elif GL10_GL_CONSTANT_ATTENUATIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_CONSTANT_ATTENUATIONValue

var GL10_GL_COPYValue: int32
var GL10_GL_COPYSet = false
var GL10_GL_COPYFailed = false
proc GL_COPY*(t: typedesc[GL10]): int32 =
    if not GL10_GL_COPYSet:
        GL10_GL_COPYSet = true
        try:
            GL10_GL_COPYValue = 5379
        except JException:
            GL10_GL_COPYFailed = true
            raise
    elif GL10_GL_COPYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_COPYValue

var GL10_GL_COPY_INVERTEDValue: int32
var GL10_GL_COPY_INVERTEDSet = false
var GL10_GL_COPY_INVERTEDFailed = false
proc GL_COPY_INVERTED*(t: typedesc[GL10]): int32 =
    if not GL10_GL_COPY_INVERTEDSet:
        GL10_GL_COPY_INVERTEDSet = true
        try:
            GL10_GL_COPY_INVERTEDValue = 5388
        except JException:
            GL10_GL_COPY_INVERTEDFailed = true
            raise
    elif GL10_GL_COPY_INVERTEDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_COPY_INVERTEDValue

var GL10_GL_CULL_FACEValue: int32
var GL10_GL_CULL_FACESet = false
var GL10_GL_CULL_FACEFailed = false
proc GL_CULL_FACE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_CULL_FACESet:
        GL10_GL_CULL_FACESet = true
        try:
            GL10_GL_CULL_FACEValue = 2884
        except JException:
            GL10_GL_CULL_FACEFailed = true
            raise
    elif GL10_GL_CULL_FACEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_CULL_FACEValue

var GL10_GL_CWValue: int32
var GL10_GL_CWSet = false
var GL10_GL_CWFailed = false
proc GL_CW*(t: typedesc[GL10]): int32 =
    if not GL10_GL_CWSet:
        GL10_GL_CWSet = true
        try:
            GL10_GL_CWValue = 2304
        except JException:
            GL10_GL_CWFailed = true
            raise
    elif GL10_GL_CWFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_CWValue

var GL10_GL_DECALValue: int32
var GL10_GL_DECALSet = false
var GL10_GL_DECALFailed = false
proc GL_DECAL*(t: typedesc[GL10]): int32 =
    if not GL10_GL_DECALSet:
        GL10_GL_DECALSet = true
        try:
            GL10_GL_DECALValue = 8449
        except JException:
            GL10_GL_DECALFailed = true
            raise
    elif GL10_GL_DECALFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_DECALValue

var GL10_GL_DECRValue: int32
var GL10_GL_DECRSet = false
var GL10_GL_DECRFailed = false
proc GL_DECR*(t: typedesc[GL10]): int32 =
    if not GL10_GL_DECRSet:
        GL10_GL_DECRSet = true
        try:
            GL10_GL_DECRValue = 7683
        except JException:
            GL10_GL_DECRFailed = true
            raise
    elif GL10_GL_DECRFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_DECRValue

var GL10_GL_DEPTH_BITSValue: int32
var GL10_GL_DEPTH_BITSSet = false
var GL10_GL_DEPTH_BITSFailed = false
proc GL_DEPTH_BITS*(t: typedesc[GL10]): int32 =
    if not GL10_GL_DEPTH_BITSSet:
        GL10_GL_DEPTH_BITSSet = true
        try:
            GL10_GL_DEPTH_BITSValue = 3414
        except JException:
            GL10_GL_DEPTH_BITSFailed = true
            raise
    elif GL10_GL_DEPTH_BITSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_DEPTH_BITSValue

var GL10_GL_DEPTH_BUFFER_BITValue: int32
var GL10_GL_DEPTH_BUFFER_BITSet = false
var GL10_GL_DEPTH_BUFFER_BITFailed = false
proc GL_DEPTH_BUFFER_BIT*(t: typedesc[GL10]): int32 =
    if not GL10_GL_DEPTH_BUFFER_BITSet:
        GL10_GL_DEPTH_BUFFER_BITSet = true
        try:
            GL10_GL_DEPTH_BUFFER_BITValue = 256
        except JException:
            GL10_GL_DEPTH_BUFFER_BITFailed = true
            raise
    elif GL10_GL_DEPTH_BUFFER_BITFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_DEPTH_BUFFER_BITValue

var GL10_GL_DEPTH_TESTValue: int32
var GL10_GL_DEPTH_TESTSet = false
var GL10_GL_DEPTH_TESTFailed = false
proc GL_DEPTH_TEST*(t: typedesc[GL10]): int32 =
    if not GL10_GL_DEPTH_TESTSet:
        GL10_GL_DEPTH_TESTSet = true
        try:
            GL10_GL_DEPTH_TESTValue = 2929
        except JException:
            GL10_GL_DEPTH_TESTFailed = true
            raise
    elif GL10_GL_DEPTH_TESTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_DEPTH_TESTValue

var GL10_GL_DIFFUSEValue: int32
var GL10_GL_DIFFUSESet = false
var GL10_GL_DIFFUSEFailed = false
proc GL_DIFFUSE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_DIFFUSESet:
        GL10_GL_DIFFUSESet = true
        try:
            GL10_GL_DIFFUSEValue = 4609
        except JException:
            GL10_GL_DIFFUSEFailed = true
            raise
    elif GL10_GL_DIFFUSEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_DIFFUSEValue

var GL10_GL_DITHERValue: int32
var GL10_GL_DITHERSet = false
var GL10_GL_DITHERFailed = false
proc GL_DITHER*(t: typedesc[GL10]): int32 =
    if not GL10_GL_DITHERSet:
        GL10_GL_DITHERSet = true
        try:
            GL10_GL_DITHERValue = 3024
        except JException:
            GL10_GL_DITHERFailed = true
            raise
    elif GL10_GL_DITHERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_DITHERValue

var GL10_GL_DONT_CAREValue: int32
var GL10_GL_DONT_CARESet = false
var GL10_GL_DONT_CAREFailed = false
proc GL_DONT_CARE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_DONT_CARESet:
        GL10_GL_DONT_CARESet = true
        try:
            GL10_GL_DONT_CAREValue = 4352
        except JException:
            GL10_GL_DONT_CAREFailed = true
            raise
    elif GL10_GL_DONT_CAREFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_DONT_CAREValue

var GL10_GL_DST_ALPHAValue: int32
var GL10_GL_DST_ALPHASet = false
var GL10_GL_DST_ALPHAFailed = false
proc GL_DST_ALPHA*(t: typedesc[GL10]): int32 =
    if not GL10_GL_DST_ALPHASet:
        GL10_GL_DST_ALPHASet = true
        try:
            GL10_GL_DST_ALPHAValue = 772
        except JException:
            GL10_GL_DST_ALPHAFailed = true
            raise
    elif GL10_GL_DST_ALPHAFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_DST_ALPHAValue

var GL10_GL_DST_COLORValue: int32
var GL10_GL_DST_COLORSet = false
var GL10_GL_DST_COLORFailed = false
proc GL_DST_COLOR*(t: typedesc[GL10]): int32 =
    if not GL10_GL_DST_COLORSet:
        GL10_GL_DST_COLORSet = true
        try:
            GL10_GL_DST_COLORValue = 774
        except JException:
            GL10_GL_DST_COLORFailed = true
            raise
    elif GL10_GL_DST_COLORFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_DST_COLORValue

var GL10_GL_EMISSIONValue: int32
var GL10_GL_EMISSIONSet = false
var GL10_GL_EMISSIONFailed = false
proc GL_EMISSION*(t: typedesc[GL10]): int32 =
    if not GL10_GL_EMISSIONSet:
        GL10_GL_EMISSIONSet = true
        try:
            GL10_GL_EMISSIONValue = 5632
        except JException:
            GL10_GL_EMISSIONFailed = true
            raise
    elif GL10_GL_EMISSIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_EMISSIONValue

var GL10_GL_EQUALValue: int32
var GL10_GL_EQUALSet = false
var GL10_GL_EQUALFailed = false
proc GL_EQUAL*(t: typedesc[GL10]): int32 =
    if not GL10_GL_EQUALSet:
        GL10_GL_EQUALSet = true
        try:
            GL10_GL_EQUALValue = 514
        except JException:
            GL10_GL_EQUALFailed = true
            raise
    elif GL10_GL_EQUALFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_EQUALValue

var GL10_GL_EQUIVValue: int32
var GL10_GL_EQUIVSet = false
var GL10_GL_EQUIVFailed = false
proc GL_EQUIV*(t: typedesc[GL10]): int32 =
    if not GL10_GL_EQUIVSet:
        GL10_GL_EQUIVSet = true
        try:
            GL10_GL_EQUIVValue = 5385
        except JException:
            GL10_GL_EQUIVFailed = true
            raise
    elif GL10_GL_EQUIVFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_EQUIVValue

var GL10_GL_EXPValue: int32
var GL10_GL_EXPSet = false
var GL10_GL_EXPFailed = false
proc GL_EXP*(t: typedesc[GL10]): int32 =
    if not GL10_GL_EXPSet:
        GL10_GL_EXPSet = true
        try:
            GL10_GL_EXPValue = 2048
        except JException:
            GL10_GL_EXPFailed = true
            raise
    elif GL10_GL_EXPFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_EXPValue

var GL10_GL_EXP2Value: int32
var GL10_GL_EXP2Set = false
var GL10_GL_EXP2Failed = false
proc GL_EXP2*(t: typedesc[GL10]): int32 =
    if not GL10_GL_EXP2Set:
        GL10_GL_EXP2Set = true
        try:
            GL10_GL_EXP2Value = 2049
        except JException:
            GL10_GL_EXP2Failed = true
            raise
    elif GL10_GL_EXP2Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_EXP2Value

var GL10_GL_EXTENSIONSValue: int32
var GL10_GL_EXTENSIONSSet = false
var GL10_GL_EXTENSIONSFailed = false
proc GL_EXTENSIONS*(t: typedesc[GL10]): int32 =
    if not GL10_GL_EXTENSIONSSet:
        GL10_GL_EXTENSIONSSet = true
        try:
            GL10_GL_EXTENSIONSValue = 7939
        except JException:
            GL10_GL_EXTENSIONSFailed = true
            raise
    elif GL10_GL_EXTENSIONSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_EXTENSIONSValue

var GL10_GL_FALSEValue: int32
var GL10_GL_FALSESet = false
var GL10_GL_FALSEFailed = false
proc GL_FALSE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_FALSESet:
        GL10_GL_FALSESet = true
        try:
            GL10_GL_FALSEValue = 0
        except JException:
            GL10_GL_FALSEFailed = true
            raise
    elif GL10_GL_FALSEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_FALSEValue

var GL10_GL_FASTESTValue: int32
var GL10_GL_FASTESTSet = false
var GL10_GL_FASTESTFailed = false
proc GL_FASTEST*(t: typedesc[GL10]): int32 =
    if not GL10_GL_FASTESTSet:
        GL10_GL_FASTESTSet = true
        try:
            GL10_GL_FASTESTValue = 4353
        except JException:
            GL10_GL_FASTESTFailed = true
            raise
    elif GL10_GL_FASTESTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_FASTESTValue

var GL10_GL_FIXEDValue: int32
var GL10_GL_FIXEDSet = false
var GL10_GL_FIXEDFailed = false
proc GL_FIXED*(t: typedesc[GL10]): int32 =
    if not GL10_GL_FIXEDSet:
        GL10_GL_FIXEDSet = true
        try:
            GL10_GL_FIXEDValue = 5132
        except JException:
            GL10_GL_FIXEDFailed = true
            raise
    elif GL10_GL_FIXEDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_FIXEDValue

var GL10_GL_FLATValue: int32
var GL10_GL_FLATSet = false
var GL10_GL_FLATFailed = false
proc GL_FLAT*(t: typedesc[GL10]): int32 =
    if not GL10_GL_FLATSet:
        GL10_GL_FLATSet = true
        try:
            GL10_GL_FLATValue = 7424
        except JException:
            GL10_GL_FLATFailed = true
            raise
    elif GL10_GL_FLATFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_FLATValue

var GL10_GL_FLOATValue: int32
var GL10_GL_FLOATSet = false
var GL10_GL_FLOATFailed = false
proc GL_FLOAT*(t: typedesc[GL10]): int32 =
    if not GL10_GL_FLOATSet:
        GL10_GL_FLOATSet = true
        try:
            GL10_GL_FLOATValue = 5126
        except JException:
            GL10_GL_FLOATFailed = true
            raise
    elif GL10_GL_FLOATFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_FLOATValue

var GL10_GL_FOGValue: int32
var GL10_GL_FOGSet = false
var GL10_GL_FOGFailed = false
proc GL_FOG*(t: typedesc[GL10]): int32 =
    if not GL10_GL_FOGSet:
        GL10_GL_FOGSet = true
        try:
            GL10_GL_FOGValue = 2912
        except JException:
            GL10_GL_FOGFailed = true
            raise
    elif GL10_GL_FOGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_FOGValue

var GL10_GL_FOG_COLORValue: int32
var GL10_GL_FOG_COLORSet = false
var GL10_GL_FOG_COLORFailed = false
proc GL_FOG_COLOR*(t: typedesc[GL10]): int32 =
    if not GL10_GL_FOG_COLORSet:
        GL10_GL_FOG_COLORSet = true
        try:
            GL10_GL_FOG_COLORValue = 2918
        except JException:
            GL10_GL_FOG_COLORFailed = true
            raise
    elif GL10_GL_FOG_COLORFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_FOG_COLORValue

var GL10_GL_FOG_DENSITYValue: int32
var GL10_GL_FOG_DENSITYSet = false
var GL10_GL_FOG_DENSITYFailed = false
proc GL_FOG_DENSITY*(t: typedesc[GL10]): int32 =
    if not GL10_GL_FOG_DENSITYSet:
        GL10_GL_FOG_DENSITYSet = true
        try:
            GL10_GL_FOG_DENSITYValue = 2914
        except JException:
            GL10_GL_FOG_DENSITYFailed = true
            raise
    elif GL10_GL_FOG_DENSITYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_FOG_DENSITYValue

var GL10_GL_FOG_ENDValue: int32
var GL10_GL_FOG_ENDSet = false
var GL10_GL_FOG_ENDFailed = false
proc GL_FOG_END*(t: typedesc[GL10]): int32 =
    if not GL10_GL_FOG_ENDSet:
        GL10_GL_FOG_ENDSet = true
        try:
            GL10_GL_FOG_ENDValue = 2916
        except JException:
            GL10_GL_FOG_ENDFailed = true
            raise
    elif GL10_GL_FOG_ENDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_FOG_ENDValue

var GL10_GL_FOG_HINTValue: int32
var GL10_GL_FOG_HINTSet = false
var GL10_GL_FOG_HINTFailed = false
proc GL_FOG_HINT*(t: typedesc[GL10]): int32 =
    if not GL10_GL_FOG_HINTSet:
        GL10_GL_FOG_HINTSet = true
        try:
            GL10_GL_FOG_HINTValue = 3156
        except JException:
            GL10_GL_FOG_HINTFailed = true
            raise
    elif GL10_GL_FOG_HINTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_FOG_HINTValue

var GL10_GL_FOG_MODEValue: int32
var GL10_GL_FOG_MODESet = false
var GL10_GL_FOG_MODEFailed = false
proc GL_FOG_MODE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_FOG_MODESet:
        GL10_GL_FOG_MODESet = true
        try:
            GL10_GL_FOG_MODEValue = 2917
        except JException:
            GL10_GL_FOG_MODEFailed = true
            raise
    elif GL10_GL_FOG_MODEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_FOG_MODEValue

var GL10_GL_FOG_STARTValue: int32
var GL10_GL_FOG_STARTSet = false
var GL10_GL_FOG_STARTFailed = false
proc GL_FOG_START*(t: typedesc[GL10]): int32 =
    if not GL10_GL_FOG_STARTSet:
        GL10_GL_FOG_STARTSet = true
        try:
            GL10_GL_FOG_STARTValue = 2915
        except JException:
            GL10_GL_FOG_STARTFailed = true
            raise
    elif GL10_GL_FOG_STARTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_FOG_STARTValue

var GL10_GL_FRONTValue: int32
var GL10_GL_FRONTSet = false
var GL10_GL_FRONTFailed = false
proc GL_FRONT*(t: typedesc[GL10]): int32 =
    if not GL10_GL_FRONTSet:
        GL10_GL_FRONTSet = true
        try:
            GL10_GL_FRONTValue = 1028
        except JException:
            GL10_GL_FRONTFailed = true
            raise
    elif GL10_GL_FRONTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_FRONTValue

var GL10_GL_FRONT_AND_BACKValue: int32
var GL10_GL_FRONT_AND_BACKSet = false
var GL10_GL_FRONT_AND_BACKFailed = false
proc GL_FRONT_AND_BACK*(t: typedesc[GL10]): int32 =
    if not GL10_GL_FRONT_AND_BACKSet:
        GL10_GL_FRONT_AND_BACKSet = true
        try:
            GL10_GL_FRONT_AND_BACKValue = 1032
        except JException:
            GL10_GL_FRONT_AND_BACKFailed = true
            raise
    elif GL10_GL_FRONT_AND_BACKFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_FRONT_AND_BACKValue

var GL10_GL_GEQUALValue: int32
var GL10_GL_GEQUALSet = false
var GL10_GL_GEQUALFailed = false
proc GL_GEQUAL*(t: typedesc[GL10]): int32 =
    if not GL10_GL_GEQUALSet:
        GL10_GL_GEQUALSet = true
        try:
            GL10_GL_GEQUALValue = 518
        except JException:
            GL10_GL_GEQUALFailed = true
            raise
    elif GL10_GL_GEQUALFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_GEQUALValue

var GL10_GL_GREATERValue: int32
var GL10_GL_GREATERSet = false
var GL10_GL_GREATERFailed = false
proc GL_GREATER*(t: typedesc[GL10]): int32 =
    if not GL10_GL_GREATERSet:
        GL10_GL_GREATERSet = true
        try:
            GL10_GL_GREATERValue = 516
        except JException:
            GL10_GL_GREATERFailed = true
            raise
    elif GL10_GL_GREATERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_GREATERValue

var GL10_GL_GREEN_BITSValue: int32
var GL10_GL_GREEN_BITSSet = false
var GL10_GL_GREEN_BITSFailed = false
proc GL_GREEN_BITS*(t: typedesc[GL10]): int32 =
    if not GL10_GL_GREEN_BITSSet:
        GL10_GL_GREEN_BITSSet = true
        try:
            GL10_GL_GREEN_BITSValue = 3411
        except JException:
            GL10_GL_GREEN_BITSFailed = true
            raise
    elif GL10_GL_GREEN_BITSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_GREEN_BITSValue

var GL10_GL_IMPLEMENTATION_COLOR_READ_FORMAT_OESValue: int32
var GL10_GL_IMPLEMENTATION_COLOR_READ_FORMAT_OESSet = false
var GL10_GL_IMPLEMENTATION_COLOR_READ_FORMAT_OESFailed = false
proc GL_IMPLEMENTATION_COLOR_READ_FORMAT_OES*(t: typedesc[GL10]): int32 =
    if not GL10_GL_IMPLEMENTATION_COLOR_READ_FORMAT_OESSet:
        GL10_GL_IMPLEMENTATION_COLOR_READ_FORMAT_OESSet = true
        try:
            GL10_GL_IMPLEMENTATION_COLOR_READ_FORMAT_OESValue = 35739
        except JException:
            GL10_GL_IMPLEMENTATION_COLOR_READ_FORMAT_OESFailed = true
            raise
    elif GL10_GL_IMPLEMENTATION_COLOR_READ_FORMAT_OESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_IMPLEMENTATION_COLOR_READ_FORMAT_OESValue

var GL10_GL_IMPLEMENTATION_COLOR_READ_TYPE_OESValue: int32
var GL10_GL_IMPLEMENTATION_COLOR_READ_TYPE_OESSet = false
var GL10_GL_IMPLEMENTATION_COLOR_READ_TYPE_OESFailed = false
proc GL_IMPLEMENTATION_COLOR_READ_TYPE_OES*(t: typedesc[GL10]): int32 =
    if not GL10_GL_IMPLEMENTATION_COLOR_READ_TYPE_OESSet:
        GL10_GL_IMPLEMENTATION_COLOR_READ_TYPE_OESSet = true
        try:
            GL10_GL_IMPLEMENTATION_COLOR_READ_TYPE_OESValue = 35738
        except JException:
            GL10_GL_IMPLEMENTATION_COLOR_READ_TYPE_OESFailed = true
            raise
    elif GL10_GL_IMPLEMENTATION_COLOR_READ_TYPE_OESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_IMPLEMENTATION_COLOR_READ_TYPE_OESValue

var GL10_GL_INCRValue: int32
var GL10_GL_INCRSet = false
var GL10_GL_INCRFailed = false
proc GL_INCR*(t: typedesc[GL10]): int32 =
    if not GL10_GL_INCRSet:
        GL10_GL_INCRSet = true
        try:
            GL10_GL_INCRValue = 7682
        except JException:
            GL10_GL_INCRFailed = true
            raise
    elif GL10_GL_INCRFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_INCRValue

var GL10_GL_INVALID_ENUMValue: int32
var GL10_GL_INVALID_ENUMSet = false
var GL10_GL_INVALID_ENUMFailed = false
proc GL_INVALID_ENUM*(t: typedesc[GL10]): int32 =
    if not GL10_GL_INVALID_ENUMSet:
        GL10_GL_INVALID_ENUMSet = true
        try:
            GL10_GL_INVALID_ENUMValue = 1280
        except JException:
            GL10_GL_INVALID_ENUMFailed = true
            raise
    elif GL10_GL_INVALID_ENUMFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_INVALID_ENUMValue

var GL10_GL_INVALID_OPERATIONValue: int32
var GL10_GL_INVALID_OPERATIONSet = false
var GL10_GL_INVALID_OPERATIONFailed = false
proc GL_INVALID_OPERATION*(t: typedesc[GL10]): int32 =
    if not GL10_GL_INVALID_OPERATIONSet:
        GL10_GL_INVALID_OPERATIONSet = true
        try:
            GL10_GL_INVALID_OPERATIONValue = 1282
        except JException:
            GL10_GL_INVALID_OPERATIONFailed = true
            raise
    elif GL10_GL_INVALID_OPERATIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_INVALID_OPERATIONValue

var GL10_GL_INVALID_VALUEValue: int32
var GL10_GL_INVALID_VALUESet = false
var GL10_GL_INVALID_VALUEFailed = false
proc GL_INVALID_VALUE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_INVALID_VALUESet:
        GL10_GL_INVALID_VALUESet = true
        try:
            GL10_GL_INVALID_VALUEValue = 1281
        except JException:
            GL10_GL_INVALID_VALUEFailed = true
            raise
    elif GL10_GL_INVALID_VALUEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_INVALID_VALUEValue

var GL10_GL_INVERTValue: int32
var GL10_GL_INVERTSet = false
var GL10_GL_INVERTFailed = false
proc GL_INVERT*(t: typedesc[GL10]): int32 =
    if not GL10_GL_INVERTSet:
        GL10_GL_INVERTSet = true
        try:
            GL10_GL_INVERTValue = 5386
        except JException:
            GL10_GL_INVERTFailed = true
            raise
    elif GL10_GL_INVERTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_INVERTValue

var GL10_GL_KEEPValue: int32
var GL10_GL_KEEPSet = false
var GL10_GL_KEEPFailed = false
proc GL_KEEP*(t: typedesc[GL10]): int32 =
    if not GL10_GL_KEEPSet:
        GL10_GL_KEEPSet = true
        try:
            GL10_GL_KEEPValue = 7680
        except JException:
            GL10_GL_KEEPFailed = true
            raise
    elif GL10_GL_KEEPFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_KEEPValue

var GL10_GL_LEQUALValue: int32
var GL10_GL_LEQUALSet = false
var GL10_GL_LEQUALFailed = false
proc GL_LEQUAL*(t: typedesc[GL10]): int32 =
    if not GL10_GL_LEQUALSet:
        GL10_GL_LEQUALSet = true
        try:
            GL10_GL_LEQUALValue = 515
        except JException:
            GL10_GL_LEQUALFailed = true
            raise
    elif GL10_GL_LEQUALFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_LEQUALValue

var GL10_GL_LESSValue: int32
var GL10_GL_LESSSet = false
var GL10_GL_LESSFailed = false
proc GL_LESS*(t: typedesc[GL10]): int32 =
    if not GL10_GL_LESSSet:
        GL10_GL_LESSSet = true
        try:
            GL10_GL_LESSValue = 513
        except JException:
            GL10_GL_LESSFailed = true
            raise
    elif GL10_GL_LESSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_LESSValue

var GL10_GL_LIGHT_MODEL_AMBIENTValue: int32
var GL10_GL_LIGHT_MODEL_AMBIENTSet = false
var GL10_GL_LIGHT_MODEL_AMBIENTFailed = false
proc GL_LIGHT_MODEL_AMBIENT*(t: typedesc[GL10]): int32 =
    if not GL10_GL_LIGHT_MODEL_AMBIENTSet:
        GL10_GL_LIGHT_MODEL_AMBIENTSet = true
        try:
            GL10_GL_LIGHT_MODEL_AMBIENTValue = 2899
        except JException:
            GL10_GL_LIGHT_MODEL_AMBIENTFailed = true
            raise
    elif GL10_GL_LIGHT_MODEL_AMBIENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_LIGHT_MODEL_AMBIENTValue

var GL10_GL_LIGHT_MODEL_TWO_SIDEValue: int32
var GL10_GL_LIGHT_MODEL_TWO_SIDESet = false
var GL10_GL_LIGHT_MODEL_TWO_SIDEFailed = false
proc GL_LIGHT_MODEL_TWO_SIDE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_LIGHT_MODEL_TWO_SIDESet:
        GL10_GL_LIGHT_MODEL_TWO_SIDESet = true
        try:
            GL10_GL_LIGHT_MODEL_TWO_SIDEValue = 2898
        except JException:
            GL10_GL_LIGHT_MODEL_TWO_SIDEFailed = true
            raise
    elif GL10_GL_LIGHT_MODEL_TWO_SIDEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_LIGHT_MODEL_TWO_SIDEValue

var GL10_GL_LIGHT0Value: int32
var GL10_GL_LIGHT0Set = false
var GL10_GL_LIGHT0Failed = false
proc GL_LIGHT0*(t: typedesc[GL10]): int32 =
    if not GL10_GL_LIGHT0Set:
        GL10_GL_LIGHT0Set = true
        try:
            GL10_GL_LIGHT0Value = 16384
        except JException:
            GL10_GL_LIGHT0Failed = true
            raise
    elif GL10_GL_LIGHT0Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_LIGHT0Value

var GL10_GL_LIGHT1Value: int32
var GL10_GL_LIGHT1Set = false
var GL10_GL_LIGHT1Failed = false
proc GL_LIGHT1*(t: typedesc[GL10]): int32 =
    if not GL10_GL_LIGHT1Set:
        GL10_GL_LIGHT1Set = true
        try:
            GL10_GL_LIGHT1Value = 16385
        except JException:
            GL10_GL_LIGHT1Failed = true
            raise
    elif GL10_GL_LIGHT1Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_LIGHT1Value

var GL10_GL_LIGHT2Value: int32
var GL10_GL_LIGHT2Set = false
var GL10_GL_LIGHT2Failed = false
proc GL_LIGHT2*(t: typedesc[GL10]): int32 =
    if not GL10_GL_LIGHT2Set:
        GL10_GL_LIGHT2Set = true
        try:
            GL10_GL_LIGHT2Value = 16386
        except JException:
            GL10_GL_LIGHT2Failed = true
            raise
    elif GL10_GL_LIGHT2Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_LIGHT2Value

var GL10_GL_LIGHT3Value: int32
var GL10_GL_LIGHT3Set = false
var GL10_GL_LIGHT3Failed = false
proc GL_LIGHT3*(t: typedesc[GL10]): int32 =
    if not GL10_GL_LIGHT3Set:
        GL10_GL_LIGHT3Set = true
        try:
            GL10_GL_LIGHT3Value = 16387
        except JException:
            GL10_GL_LIGHT3Failed = true
            raise
    elif GL10_GL_LIGHT3Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_LIGHT3Value

var GL10_GL_LIGHT4Value: int32
var GL10_GL_LIGHT4Set = false
var GL10_GL_LIGHT4Failed = false
proc GL_LIGHT4*(t: typedesc[GL10]): int32 =
    if not GL10_GL_LIGHT4Set:
        GL10_GL_LIGHT4Set = true
        try:
            GL10_GL_LIGHT4Value = 16388
        except JException:
            GL10_GL_LIGHT4Failed = true
            raise
    elif GL10_GL_LIGHT4Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_LIGHT4Value

var GL10_GL_LIGHT5Value: int32
var GL10_GL_LIGHT5Set = false
var GL10_GL_LIGHT5Failed = false
proc GL_LIGHT5*(t: typedesc[GL10]): int32 =
    if not GL10_GL_LIGHT5Set:
        GL10_GL_LIGHT5Set = true
        try:
            GL10_GL_LIGHT5Value = 16389
        except JException:
            GL10_GL_LIGHT5Failed = true
            raise
    elif GL10_GL_LIGHT5Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_LIGHT5Value

var GL10_GL_LIGHT6Value: int32
var GL10_GL_LIGHT6Set = false
var GL10_GL_LIGHT6Failed = false
proc GL_LIGHT6*(t: typedesc[GL10]): int32 =
    if not GL10_GL_LIGHT6Set:
        GL10_GL_LIGHT6Set = true
        try:
            GL10_GL_LIGHT6Value = 16390
        except JException:
            GL10_GL_LIGHT6Failed = true
            raise
    elif GL10_GL_LIGHT6Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_LIGHT6Value

var GL10_GL_LIGHT7Value: int32
var GL10_GL_LIGHT7Set = false
var GL10_GL_LIGHT7Failed = false
proc GL_LIGHT7*(t: typedesc[GL10]): int32 =
    if not GL10_GL_LIGHT7Set:
        GL10_GL_LIGHT7Set = true
        try:
            GL10_GL_LIGHT7Value = 16391
        except JException:
            GL10_GL_LIGHT7Failed = true
            raise
    elif GL10_GL_LIGHT7Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_LIGHT7Value

var GL10_GL_LIGHTINGValue: int32
var GL10_GL_LIGHTINGSet = false
var GL10_GL_LIGHTINGFailed = false
proc GL_LIGHTING*(t: typedesc[GL10]): int32 =
    if not GL10_GL_LIGHTINGSet:
        GL10_GL_LIGHTINGSet = true
        try:
            GL10_GL_LIGHTINGValue = 2896
        except JException:
            GL10_GL_LIGHTINGFailed = true
            raise
    elif GL10_GL_LIGHTINGFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_LIGHTINGValue

var GL10_GL_LINE_LOOPValue: int32
var GL10_GL_LINE_LOOPSet = false
var GL10_GL_LINE_LOOPFailed = false
proc GL_LINE_LOOP*(t: typedesc[GL10]): int32 =
    if not GL10_GL_LINE_LOOPSet:
        GL10_GL_LINE_LOOPSet = true
        try:
            GL10_GL_LINE_LOOPValue = 2
        except JException:
            GL10_GL_LINE_LOOPFailed = true
            raise
    elif GL10_GL_LINE_LOOPFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_LINE_LOOPValue

var GL10_GL_LINE_SMOOTHValue: int32
var GL10_GL_LINE_SMOOTHSet = false
var GL10_GL_LINE_SMOOTHFailed = false
proc GL_LINE_SMOOTH*(t: typedesc[GL10]): int32 =
    if not GL10_GL_LINE_SMOOTHSet:
        GL10_GL_LINE_SMOOTHSet = true
        try:
            GL10_GL_LINE_SMOOTHValue = 2848
        except JException:
            GL10_GL_LINE_SMOOTHFailed = true
            raise
    elif GL10_GL_LINE_SMOOTHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_LINE_SMOOTHValue

var GL10_GL_LINE_SMOOTH_HINTValue: int32
var GL10_GL_LINE_SMOOTH_HINTSet = false
var GL10_GL_LINE_SMOOTH_HINTFailed = false
proc GL_LINE_SMOOTH_HINT*(t: typedesc[GL10]): int32 =
    if not GL10_GL_LINE_SMOOTH_HINTSet:
        GL10_GL_LINE_SMOOTH_HINTSet = true
        try:
            GL10_GL_LINE_SMOOTH_HINTValue = 3154
        except JException:
            GL10_GL_LINE_SMOOTH_HINTFailed = true
            raise
    elif GL10_GL_LINE_SMOOTH_HINTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_LINE_SMOOTH_HINTValue

var GL10_GL_LINE_STRIPValue: int32
var GL10_GL_LINE_STRIPSet = false
var GL10_GL_LINE_STRIPFailed = false
proc GL_LINE_STRIP*(t: typedesc[GL10]): int32 =
    if not GL10_GL_LINE_STRIPSet:
        GL10_GL_LINE_STRIPSet = true
        try:
            GL10_GL_LINE_STRIPValue = 3
        except JException:
            GL10_GL_LINE_STRIPFailed = true
            raise
    elif GL10_GL_LINE_STRIPFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_LINE_STRIPValue

var GL10_GL_LINEARValue: int32
var GL10_GL_LINEARSet = false
var GL10_GL_LINEARFailed = false
proc GL_LINEAR*(t: typedesc[GL10]): int32 =
    if not GL10_GL_LINEARSet:
        GL10_GL_LINEARSet = true
        try:
            GL10_GL_LINEARValue = 9729
        except JException:
            GL10_GL_LINEARFailed = true
            raise
    elif GL10_GL_LINEARFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_LINEARValue

var GL10_GL_LINEAR_ATTENUATIONValue: int32
var GL10_GL_LINEAR_ATTENUATIONSet = false
var GL10_GL_LINEAR_ATTENUATIONFailed = false
proc GL_LINEAR_ATTENUATION*(t: typedesc[GL10]): int32 =
    if not GL10_GL_LINEAR_ATTENUATIONSet:
        GL10_GL_LINEAR_ATTENUATIONSet = true
        try:
            GL10_GL_LINEAR_ATTENUATIONValue = 4616
        except JException:
            GL10_GL_LINEAR_ATTENUATIONFailed = true
            raise
    elif GL10_GL_LINEAR_ATTENUATIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_LINEAR_ATTENUATIONValue

var GL10_GL_LINEAR_MIPMAP_LINEARValue: int32
var GL10_GL_LINEAR_MIPMAP_LINEARSet = false
var GL10_GL_LINEAR_MIPMAP_LINEARFailed = false
proc GL_LINEAR_MIPMAP_LINEAR*(t: typedesc[GL10]): int32 =
    if not GL10_GL_LINEAR_MIPMAP_LINEARSet:
        GL10_GL_LINEAR_MIPMAP_LINEARSet = true
        try:
            GL10_GL_LINEAR_MIPMAP_LINEARValue = 9987
        except JException:
            GL10_GL_LINEAR_MIPMAP_LINEARFailed = true
            raise
    elif GL10_GL_LINEAR_MIPMAP_LINEARFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_LINEAR_MIPMAP_LINEARValue

var GL10_GL_LINEAR_MIPMAP_NEARESTValue: int32
var GL10_GL_LINEAR_MIPMAP_NEARESTSet = false
var GL10_GL_LINEAR_MIPMAP_NEARESTFailed = false
proc GL_LINEAR_MIPMAP_NEAREST*(t: typedesc[GL10]): int32 =
    if not GL10_GL_LINEAR_MIPMAP_NEARESTSet:
        GL10_GL_LINEAR_MIPMAP_NEARESTSet = true
        try:
            GL10_GL_LINEAR_MIPMAP_NEARESTValue = 9985
        except JException:
            GL10_GL_LINEAR_MIPMAP_NEARESTFailed = true
            raise
    elif GL10_GL_LINEAR_MIPMAP_NEARESTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_LINEAR_MIPMAP_NEARESTValue

var GL10_GL_LINESValue: int32
var GL10_GL_LINESSet = false
var GL10_GL_LINESFailed = false
proc GL_LINES*(t: typedesc[GL10]): int32 =
    if not GL10_GL_LINESSet:
        GL10_GL_LINESSet = true
        try:
            GL10_GL_LINESValue = 1
        except JException:
            GL10_GL_LINESFailed = true
            raise
    elif GL10_GL_LINESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_LINESValue

var GL10_GL_LUMINANCEValue: int32
var GL10_GL_LUMINANCESet = false
var GL10_GL_LUMINANCEFailed = false
proc GL_LUMINANCE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_LUMINANCESet:
        GL10_GL_LUMINANCESet = true
        try:
            GL10_GL_LUMINANCEValue = 6409
        except JException:
            GL10_GL_LUMINANCEFailed = true
            raise
    elif GL10_GL_LUMINANCEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_LUMINANCEValue

var GL10_GL_LUMINANCE_ALPHAValue: int32
var GL10_GL_LUMINANCE_ALPHASet = false
var GL10_GL_LUMINANCE_ALPHAFailed = false
proc GL_LUMINANCE_ALPHA*(t: typedesc[GL10]): int32 =
    if not GL10_GL_LUMINANCE_ALPHASet:
        GL10_GL_LUMINANCE_ALPHASet = true
        try:
            GL10_GL_LUMINANCE_ALPHAValue = 6410
        except JException:
            GL10_GL_LUMINANCE_ALPHAFailed = true
            raise
    elif GL10_GL_LUMINANCE_ALPHAFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_LUMINANCE_ALPHAValue

var GL10_GL_MAX_ELEMENTS_INDICESValue: int32
var GL10_GL_MAX_ELEMENTS_INDICESSet = false
var GL10_GL_MAX_ELEMENTS_INDICESFailed = false
proc GL_MAX_ELEMENTS_INDICES*(t: typedesc[GL10]): int32 =
    if not GL10_GL_MAX_ELEMENTS_INDICESSet:
        GL10_GL_MAX_ELEMENTS_INDICESSet = true
        try:
            GL10_GL_MAX_ELEMENTS_INDICESValue = 33001
        except JException:
            GL10_GL_MAX_ELEMENTS_INDICESFailed = true
            raise
    elif GL10_GL_MAX_ELEMENTS_INDICESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_MAX_ELEMENTS_INDICESValue

var GL10_GL_MAX_ELEMENTS_VERTICESValue: int32
var GL10_GL_MAX_ELEMENTS_VERTICESSet = false
var GL10_GL_MAX_ELEMENTS_VERTICESFailed = false
proc GL_MAX_ELEMENTS_VERTICES*(t: typedesc[GL10]): int32 =
    if not GL10_GL_MAX_ELEMENTS_VERTICESSet:
        GL10_GL_MAX_ELEMENTS_VERTICESSet = true
        try:
            GL10_GL_MAX_ELEMENTS_VERTICESValue = 33000
        except JException:
            GL10_GL_MAX_ELEMENTS_VERTICESFailed = true
            raise
    elif GL10_GL_MAX_ELEMENTS_VERTICESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_MAX_ELEMENTS_VERTICESValue

var GL10_GL_MAX_LIGHTSValue: int32
var GL10_GL_MAX_LIGHTSSet = false
var GL10_GL_MAX_LIGHTSFailed = false
proc GL_MAX_LIGHTS*(t: typedesc[GL10]): int32 =
    if not GL10_GL_MAX_LIGHTSSet:
        GL10_GL_MAX_LIGHTSSet = true
        try:
            GL10_GL_MAX_LIGHTSValue = 3377
        except JException:
            GL10_GL_MAX_LIGHTSFailed = true
            raise
    elif GL10_GL_MAX_LIGHTSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_MAX_LIGHTSValue

var GL10_GL_MAX_MODELVIEW_STACK_DEPTHValue: int32
var GL10_GL_MAX_MODELVIEW_STACK_DEPTHSet = false
var GL10_GL_MAX_MODELVIEW_STACK_DEPTHFailed = false
proc GL_MAX_MODELVIEW_STACK_DEPTH*(t: typedesc[GL10]): int32 =
    if not GL10_GL_MAX_MODELVIEW_STACK_DEPTHSet:
        GL10_GL_MAX_MODELVIEW_STACK_DEPTHSet = true
        try:
            GL10_GL_MAX_MODELVIEW_STACK_DEPTHValue = 3382
        except JException:
            GL10_GL_MAX_MODELVIEW_STACK_DEPTHFailed = true
            raise
    elif GL10_GL_MAX_MODELVIEW_STACK_DEPTHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_MAX_MODELVIEW_STACK_DEPTHValue

var GL10_GL_MAX_PROJECTION_STACK_DEPTHValue: int32
var GL10_GL_MAX_PROJECTION_STACK_DEPTHSet = false
var GL10_GL_MAX_PROJECTION_STACK_DEPTHFailed = false
proc GL_MAX_PROJECTION_STACK_DEPTH*(t: typedesc[GL10]): int32 =
    if not GL10_GL_MAX_PROJECTION_STACK_DEPTHSet:
        GL10_GL_MAX_PROJECTION_STACK_DEPTHSet = true
        try:
            GL10_GL_MAX_PROJECTION_STACK_DEPTHValue = 3384
        except JException:
            GL10_GL_MAX_PROJECTION_STACK_DEPTHFailed = true
            raise
    elif GL10_GL_MAX_PROJECTION_STACK_DEPTHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_MAX_PROJECTION_STACK_DEPTHValue

var GL10_GL_MAX_TEXTURE_SIZEValue: int32
var GL10_GL_MAX_TEXTURE_SIZESet = false
var GL10_GL_MAX_TEXTURE_SIZEFailed = false
proc GL_MAX_TEXTURE_SIZE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_MAX_TEXTURE_SIZESet:
        GL10_GL_MAX_TEXTURE_SIZESet = true
        try:
            GL10_GL_MAX_TEXTURE_SIZEValue = 3379
        except JException:
            GL10_GL_MAX_TEXTURE_SIZEFailed = true
            raise
    elif GL10_GL_MAX_TEXTURE_SIZEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_MAX_TEXTURE_SIZEValue

var GL10_GL_MAX_TEXTURE_STACK_DEPTHValue: int32
var GL10_GL_MAX_TEXTURE_STACK_DEPTHSet = false
var GL10_GL_MAX_TEXTURE_STACK_DEPTHFailed = false
proc GL_MAX_TEXTURE_STACK_DEPTH*(t: typedesc[GL10]): int32 =
    if not GL10_GL_MAX_TEXTURE_STACK_DEPTHSet:
        GL10_GL_MAX_TEXTURE_STACK_DEPTHSet = true
        try:
            GL10_GL_MAX_TEXTURE_STACK_DEPTHValue = 3385
        except JException:
            GL10_GL_MAX_TEXTURE_STACK_DEPTHFailed = true
            raise
    elif GL10_GL_MAX_TEXTURE_STACK_DEPTHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_MAX_TEXTURE_STACK_DEPTHValue

var GL10_GL_MAX_TEXTURE_UNITSValue: int32
var GL10_GL_MAX_TEXTURE_UNITSSet = false
var GL10_GL_MAX_TEXTURE_UNITSFailed = false
proc GL_MAX_TEXTURE_UNITS*(t: typedesc[GL10]): int32 =
    if not GL10_GL_MAX_TEXTURE_UNITSSet:
        GL10_GL_MAX_TEXTURE_UNITSSet = true
        try:
            GL10_GL_MAX_TEXTURE_UNITSValue = 34018
        except JException:
            GL10_GL_MAX_TEXTURE_UNITSFailed = true
            raise
    elif GL10_GL_MAX_TEXTURE_UNITSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_MAX_TEXTURE_UNITSValue

var GL10_GL_MAX_VIEWPORT_DIMSValue: int32
var GL10_GL_MAX_VIEWPORT_DIMSSet = false
var GL10_GL_MAX_VIEWPORT_DIMSFailed = false
proc GL_MAX_VIEWPORT_DIMS*(t: typedesc[GL10]): int32 =
    if not GL10_GL_MAX_VIEWPORT_DIMSSet:
        GL10_GL_MAX_VIEWPORT_DIMSSet = true
        try:
            GL10_GL_MAX_VIEWPORT_DIMSValue = 3386
        except JException:
            GL10_GL_MAX_VIEWPORT_DIMSFailed = true
            raise
    elif GL10_GL_MAX_VIEWPORT_DIMSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_MAX_VIEWPORT_DIMSValue

var GL10_GL_MODELVIEWValue: int32
var GL10_GL_MODELVIEWSet = false
var GL10_GL_MODELVIEWFailed = false
proc GL_MODELVIEW*(t: typedesc[GL10]): int32 =
    if not GL10_GL_MODELVIEWSet:
        GL10_GL_MODELVIEWSet = true
        try:
            GL10_GL_MODELVIEWValue = 5888
        except JException:
            GL10_GL_MODELVIEWFailed = true
            raise
    elif GL10_GL_MODELVIEWFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_MODELVIEWValue

var GL10_GL_MODULATEValue: int32
var GL10_GL_MODULATESet = false
var GL10_GL_MODULATEFailed = false
proc GL_MODULATE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_MODULATESet:
        GL10_GL_MODULATESet = true
        try:
            GL10_GL_MODULATEValue = 8448
        except JException:
            GL10_GL_MODULATEFailed = true
            raise
    elif GL10_GL_MODULATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_MODULATEValue

var GL10_GL_MULTISAMPLEValue: int32
var GL10_GL_MULTISAMPLESet = false
var GL10_GL_MULTISAMPLEFailed = false
proc GL_MULTISAMPLE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_MULTISAMPLESet:
        GL10_GL_MULTISAMPLESet = true
        try:
            GL10_GL_MULTISAMPLEValue = 32925
        except JException:
            GL10_GL_MULTISAMPLEFailed = true
            raise
    elif GL10_GL_MULTISAMPLEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_MULTISAMPLEValue

var GL10_GL_NANDValue: int32
var GL10_GL_NANDSet = false
var GL10_GL_NANDFailed = false
proc GL_NAND*(t: typedesc[GL10]): int32 =
    if not GL10_GL_NANDSet:
        GL10_GL_NANDSet = true
        try:
            GL10_GL_NANDValue = 5390
        except JException:
            GL10_GL_NANDFailed = true
            raise
    elif GL10_GL_NANDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_NANDValue

var GL10_GL_NEARESTValue: int32
var GL10_GL_NEARESTSet = false
var GL10_GL_NEARESTFailed = false
proc GL_NEAREST*(t: typedesc[GL10]): int32 =
    if not GL10_GL_NEARESTSet:
        GL10_GL_NEARESTSet = true
        try:
            GL10_GL_NEARESTValue = 9728
        except JException:
            GL10_GL_NEARESTFailed = true
            raise
    elif GL10_GL_NEARESTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_NEARESTValue

var GL10_GL_NEAREST_MIPMAP_LINEARValue: int32
var GL10_GL_NEAREST_MIPMAP_LINEARSet = false
var GL10_GL_NEAREST_MIPMAP_LINEARFailed = false
proc GL_NEAREST_MIPMAP_LINEAR*(t: typedesc[GL10]): int32 =
    if not GL10_GL_NEAREST_MIPMAP_LINEARSet:
        GL10_GL_NEAREST_MIPMAP_LINEARSet = true
        try:
            GL10_GL_NEAREST_MIPMAP_LINEARValue = 9986
        except JException:
            GL10_GL_NEAREST_MIPMAP_LINEARFailed = true
            raise
    elif GL10_GL_NEAREST_MIPMAP_LINEARFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_NEAREST_MIPMAP_LINEARValue

var GL10_GL_NEAREST_MIPMAP_NEARESTValue: int32
var GL10_GL_NEAREST_MIPMAP_NEARESTSet = false
var GL10_GL_NEAREST_MIPMAP_NEARESTFailed = false
proc GL_NEAREST_MIPMAP_NEAREST*(t: typedesc[GL10]): int32 =
    if not GL10_GL_NEAREST_MIPMAP_NEARESTSet:
        GL10_GL_NEAREST_MIPMAP_NEARESTSet = true
        try:
            GL10_GL_NEAREST_MIPMAP_NEARESTValue = 9984
        except JException:
            GL10_GL_NEAREST_MIPMAP_NEARESTFailed = true
            raise
    elif GL10_GL_NEAREST_MIPMAP_NEARESTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_NEAREST_MIPMAP_NEARESTValue

var GL10_GL_NEVERValue: int32
var GL10_GL_NEVERSet = false
var GL10_GL_NEVERFailed = false
proc GL_NEVER*(t: typedesc[GL10]): int32 =
    if not GL10_GL_NEVERSet:
        GL10_GL_NEVERSet = true
        try:
            GL10_GL_NEVERValue = 512
        except JException:
            GL10_GL_NEVERFailed = true
            raise
    elif GL10_GL_NEVERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_NEVERValue

var GL10_GL_NICESTValue: int32
var GL10_GL_NICESTSet = false
var GL10_GL_NICESTFailed = false
proc GL_NICEST*(t: typedesc[GL10]): int32 =
    if not GL10_GL_NICESTSet:
        GL10_GL_NICESTSet = true
        try:
            GL10_GL_NICESTValue = 4354
        except JException:
            GL10_GL_NICESTFailed = true
            raise
    elif GL10_GL_NICESTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_NICESTValue

var GL10_GL_NO_ERRORValue: int32
var GL10_GL_NO_ERRORSet = false
var GL10_GL_NO_ERRORFailed = false
proc GL_NO_ERROR*(t: typedesc[GL10]): int32 =
    if not GL10_GL_NO_ERRORSet:
        GL10_GL_NO_ERRORSet = true
        try:
            GL10_GL_NO_ERRORValue = 0
        except JException:
            GL10_GL_NO_ERRORFailed = true
            raise
    elif GL10_GL_NO_ERRORFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_NO_ERRORValue

var GL10_GL_NOOPValue: int32
var GL10_GL_NOOPSet = false
var GL10_GL_NOOPFailed = false
proc GL_NOOP*(t: typedesc[GL10]): int32 =
    if not GL10_GL_NOOPSet:
        GL10_GL_NOOPSet = true
        try:
            GL10_GL_NOOPValue = 5381
        except JException:
            GL10_GL_NOOPFailed = true
            raise
    elif GL10_GL_NOOPFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_NOOPValue

var GL10_GL_NORValue: int32
var GL10_GL_NORSet = false
var GL10_GL_NORFailed = false
proc GL_NOR*(t: typedesc[GL10]): int32 =
    if not GL10_GL_NORSet:
        GL10_GL_NORSet = true
        try:
            GL10_GL_NORValue = 5384
        except JException:
            GL10_GL_NORFailed = true
            raise
    elif GL10_GL_NORFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_NORValue

var GL10_GL_NORMAL_ARRAYValue: int32
var GL10_GL_NORMAL_ARRAYSet = false
var GL10_GL_NORMAL_ARRAYFailed = false
proc GL_NORMAL_ARRAY*(t: typedesc[GL10]): int32 =
    if not GL10_GL_NORMAL_ARRAYSet:
        GL10_GL_NORMAL_ARRAYSet = true
        try:
            GL10_GL_NORMAL_ARRAYValue = 32885
        except JException:
            GL10_GL_NORMAL_ARRAYFailed = true
            raise
    elif GL10_GL_NORMAL_ARRAYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_NORMAL_ARRAYValue

var GL10_GL_NORMALIZEValue: int32
var GL10_GL_NORMALIZESet = false
var GL10_GL_NORMALIZEFailed = false
proc GL_NORMALIZE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_NORMALIZESet:
        GL10_GL_NORMALIZESet = true
        try:
            GL10_GL_NORMALIZEValue = 2977
        except JException:
            GL10_GL_NORMALIZEFailed = true
            raise
    elif GL10_GL_NORMALIZEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_NORMALIZEValue

var GL10_GL_NOTEQUALValue: int32
var GL10_GL_NOTEQUALSet = false
var GL10_GL_NOTEQUALFailed = false
proc GL_NOTEQUAL*(t: typedesc[GL10]): int32 =
    if not GL10_GL_NOTEQUALSet:
        GL10_GL_NOTEQUALSet = true
        try:
            GL10_GL_NOTEQUALValue = 517
        except JException:
            GL10_GL_NOTEQUALFailed = true
            raise
    elif GL10_GL_NOTEQUALFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_NOTEQUALValue

var GL10_GL_NUM_COMPRESSED_TEXTURE_FORMATSValue: int32
var GL10_GL_NUM_COMPRESSED_TEXTURE_FORMATSSet = false
var GL10_GL_NUM_COMPRESSED_TEXTURE_FORMATSFailed = false
proc GL_NUM_COMPRESSED_TEXTURE_FORMATS*(t: typedesc[GL10]): int32 =
    if not GL10_GL_NUM_COMPRESSED_TEXTURE_FORMATSSet:
        GL10_GL_NUM_COMPRESSED_TEXTURE_FORMATSSet = true
        try:
            GL10_GL_NUM_COMPRESSED_TEXTURE_FORMATSValue = 34466
        except JException:
            GL10_GL_NUM_COMPRESSED_TEXTURE_FORMATSFailed = true
            raise
    elif GL10_GL_NUM_COMPRESSED_TEXTURE_FORMATSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_NUM_COMPRESSED_TEXTURE_FORMATSValue

var GL10_GL_ONEValue: int32
var GL10_GL_ONESet = false
var GL10_GL_ONEFailed = false
proc GL_ONE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_ONESet:
        GL10_GL_ONESet = true
        try:
            GL10_GL_ONEValue = 1
        except JException:
            GL10_GL_ONEFailed = true
            raise
    elif GL10_GL_ONEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_ONEValue

var GL10_GL_ONE_MINUS_DST_ALPHAValue: int32
var GL10_GL_ONE_MINUS_DST_ALPHASet = false
var GL10_GL_ONE_MINUS_DST_ALPHAFailed = false
proc GL_ONE_MINUS_DST_ALPHA*(t: typedesc[GL10]): int32 =
    if not GL10_GL_ONE_MINUS_DST_ALPHASet:
        GL10_GL_ONE_MINUS_DST_ALPHASet = true
        try:
            GL10_GL_ONE_MINUS_DST_ALPHAValue = 773
        except JException:
            GL10_GL_ONE_MINUS_DST_ALPHAFailed = true
            raise
    elif GL10_GL_ONE_MINUS_DST_ALPHAFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_ONE_MINUS_DST_ALPHAValue

var GL10_GL_ONE_MINUS_DST_COLORValue: int32
var GL10_GL_ONE_MINUS_DST_COLORSet = false
var GL10_GL_ONE_MINUS_DST_COLORFailed = false
proc GL_ONE_MINUS_DST_COLOR*(t: typedesc[GL10]): int32 =
    if not GL10_GL_ONE_MINUS_DST_COLORSet:
        GL10_GL_ONE_MINUS_DST_COLORSet = true
        try:
            GL10_GL_ONE_MINUS_DST_COLORValue = 775
        except JException:
            GL10_GL_ONE_MINUS_DST_COLORFailed = true
            raise
    elif GL10_GL_ONE_MINUS_DST_COLORFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_ONE_MINUS_DST_COLORValue

var GL10_GL_ONE_MINUS_SRC_ALPHAValue: int32
var GL10_GL_ONE_MINUS_SRC_ALPHASet = false
var GL10_GL_ONE_MINUS_SRC_ALPHAFailed = false
proc GL_ONE_MINUS_SRC_ALPHA*(t: typedesc[GL10]): int32 =
    if not GL10_GL_ONE_MINUS_SRC_ALPHASet:
        GL10_GL_ONE_MINUS_SRC_ALPHASet = true
        try:
            GL10_GL_ONE_MINUS_SRC_ALPHAValue = 771
        except JException:
            GL10_GL_ONE_MINUS_SRC_ALPHAFailed = true
            raise
    elif GL10_GL_ONE_MINUS_SRC_ALPHAFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_ONE_MINUS_SRC_ALPHAValue

var GL10_GL_ONE_MINUS_SRC_COLORValue: int32
var GL10_GL_ONE_MINUS_SRC_COLORSet = false
var GL10_GL_ONE_MINUS_SRC_COLORFailed = false
proc GL_ONE_MINUS_SRC_COLOR*(t: typedesc[GL10]): int32 =
    if not GL10_GL_ONE_MINUS_SRC_COLORSet:
        GL10_GL_ONE_MINUS_SRC_COLORSet = true
        try:
            GL10_GL_ONE_MINUS_SRC_COLORValue = 769
        except JException:
            GL10_GL_ONE_MINUS_SRC_COLORFailed = true
            raise
    elif GL10_GL_ONE_MINUS_SRC_COLORFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_ONE_MINUS_SRC_COLORValue

var GL10_GL_ORValue: int32
var GL10_GL_ORSet = false
var GL10_GL_ORFailed = false
proc GL_OR*(t: typedesc[GL10]): int32 =
    if not GL10_GL_ORSet:
        GL10_GL_ORSet = true
        try:
            GL10_GL_ORValue = 5383
        except JException:
            GL10_GL_ORFailed = true
            raise
    elif GL10_GL_ORFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_ORValue

var GL10_GL_OR_INVERTEDValue: int32
var GL10_GL_OR_INVERTEDSet = false
var GL10_GL_OR_INVERTEDFailed = false
proc GL_OR_INVERTED*(t: typedesc[GL10]): int32 =
    if not GL10_GL_OR_INVERTEDSet:
        GL10_GL_OR_INVERTEDSet = true
        try:
            GL10_GL_OR_INVERTEDValue = 5389
        except JException:
            GL10_GL_OR_INVERTEDFailed = true
            raise
    elif GL10_GL_OR_INVERTEDFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_OR_INVERTEDValue

var GL10_GL_OR_REVERSEValue: int32
var GL10_GL_OR_REVERSESet = false
var GL10_GL_OR_REVERSEFailed = false
proc GL_OR_REVERSE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_OR_REVERSESet:
        GL10_GL_OR_REVERSESet = true
        try:
            GL10_GL_OR_REVERSEValue = 5387
        except JException:
            GL10_GL_OR_REVERSEFailed = true
            raise
    elif GL10_GL_OR_REVERSEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_OR_REVERSEValue

var GL10_GL_OUT_OF_MEMORYValue: int32
var GL10_GL_OUT_OF_MEMORYSet = false
var GL10_GL_OUT_OF_MEMORYFailed = false
proc GL_OUT_OF_MEMORY*(t: typedesc[GL10]): int32 =
    if not GL10_GL_OUT_OF_MEMORYSet:
        GL10_GL_OUT_OF_MEMORYSet = true
        try:
            GL10_GL_OUT_OF_MEMORYValue = 1285
        except JException:
            GL10_GL_OUT_OF_MEMORYFailed = true
            raise
    elif GL10_GL_OUT_OF_MEMORYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_OUT_OF_MEMORYValue

var GL10_GL_PACK_ALIGNMENTValue: int32
var GL10_GL_PACK_ALIGNMENTSet = false
var GL10_GL_PACK_ALIGNMENTFailed = false
proc GL_PACK_ALIGNMENT*(t: typedesc[GL10]): int32 =
    if not GL10_GL_PACK_ALIGNMENTSet:
        GL10_GL_PACK_ALIGNMENTSet = true
        try:
            GL10_GL_PACK_ALIGNMENTValue = 3333
        except JException:
            GL10_GL_PACK_ALIGNMENTFailed = true
            raise
    elif GL10_GL_PACK_ALIGNMENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_PACK_ALIGNMENTValue

var GL10_GL_PALETTE4_R5_G6_B5_OESValue: int32
var GL10_GL_PALETTE4_R5_G6_B5_OESSet = false
var GL10_GL_PALETTE4_R5_G6_B5_OESFailed = false
proc GL_PALETTE4_R5_G6_B5_OES*(t: typedesc[GL10]): int32 =
    if not GL10_GL_PALETTE4_R5_G6_B5_OESSet:
        GL10_GL_PALETTE4_R5_G6_B5_OESSet = true
        try:
            GL10_GL_PALETTE4_R5_G6_B5_OESValue = 35730
        except JException:
            GL10_GL_PALETTE4_R5_G6_B5_OESFailed = true
            raise
    elif GL10_GL_PALETTE4_R5_G6_B5_OESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_PALETTE4_R5_G6_B5_OESValue

var GL10_GL_PALETTE4_RGB5_A1_OESValue: int32
var GL10_GL_PALETTE4_RGB5_A1_OESSet = false
var GL10_GL_PALETTE4_RGB5_A1_OESFailed = false
proc GL_PALETTE4_RGB5_A1_OES*(t: typedesc[GL10]): int32 =
    if not GL10_GL_PALETTE4_RGB5_A1_OESSet:
        GL10_GL_PALETTE4_RGB5_A1_OESSet = true
        try:
            GL10_GL_PALETTE4_RGB5_A1_OESValue = 35732
        except JException:
            GL10_GL_PALETTE4_RGB5_A1_OESFailed = true
            raise
    elif GL10_GL_PALETTE4_RGB5_A1_OESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_PALETTE4_RGB5_A1_OESValue

var GL10_GL_PALETTE4_RGB8_OESValue: int32
var GL10_GL_PALETTE4_RGB8_OESSet = false
var GL10_GL_PALETTE4_RGB8_OESFailed = false
proc GL_PALETTE4_RGB8_OES*(t: typedesc[GL10]): int32 =
    if not GL10_GL_PALETTE4_RGB8_OESSet:
        GL10_GL_PALETTE4_RGB8_OESSet = true
        try:
            GL10_GL_PALETTE4_RGB8_OESValue = 35728
        except JException:
            GL10_GL_PALETTE4_RGB8_OESFailed = true
            raise
    elif GL10_GL_PALETTE4_RGB8_OESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_PALETTE4_RGB8_OESValue

var GL10_GL_PALETTE4_RGBA4_OESValue: int32
var GL10_GL_PALETTE4_RGBA4_OESSet = false
var GL10_GL_PALETTE4_RGBA4_OESFailed = false
proc GL_PALETTE4_RGBA4_OES*(t: typedesc[GL10]): int32 =
    if not GL10_GL_PALETTE4_RGBA4_OESSet:
        GL10_GL_PALETTE4_RGBA4_OESSet = true
        try:
            GL10_GL_PALETTE4_RGBA4_OESValue = 35731
        except JException:
            GL10_GL_PALETTE4_RGBA4_OESFailed = true
            raise
    elif GL10_GL_PALETTE4_RGBA4_OESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_PALETTE4_RGBA4_OESValue

var GL10_GL_PALETTE4_RGBA8_OESValue: int32
var GL10_GL_PALETTE4_RGBA8_OESSet = false
var GL10_GL_PALETTE4_RGBA8_OESFailed = false
proc GL_PALETTE4_RGBA8_OES*(t: typedesc[GL10]): int32 =
    if not GL10_GL_PALETTE4_RGBA8_OESSet:
        GL10_GL_PALETTE4_RGBA8_OESSet = true
        try:
            GL10_GL_PALETTE4_RGBA8_OESValue = 35729
        except JException:
            GL10_GL_PALETTE4_RGBA8_OESFailed = true
            raise
    elif GL10_GL_PALETTE4_RGBA8_OESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_PALETTE4_RGBA8_OESValue

var GL10_GL_PALETTE8_R5_G6_B5_OESValue: int32
var GL10_GL_PALETTE8_R5_G6_B5_OESSet = false
var GL10_GL_PALETTE8_R5_G6_B5_OESFailed = false
proc GL_PALETTE8_R5_G6_B5_OES*(t: typedesc[GL10]): int32 =
    if not GL10_GL_PALETTE8_R5_G6_B5_OESSet:
        GL10_GL_PALETTE8_R5_G6_B5_OESSet = true
        try:
            GL10_GL_PALETTE8_R5_G6_B5_OESValue = 35735
        except JException:
            GL10_GL_PALETTE8_R5_G6_B5_OESFailed = true
            raise
    elif GL10_GL_PALETTE8_R5_G6_B5_OESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_PALETTE8_R5_G6_B5_OESValue

var GL10_GL_PALETTE8_RGB5_A1_OESValue: int32
var GL10_GL_PALETTE8_RGB5_A1_OESSet = false
var GL10_GL_PALETTE8_RGB5_A1_OESFailed = false
proc GL_PALETTE8_RGB5_A1_OES*(t: typedesc[GL10]): int32 =
    if not GL10_GL_PALETTE8_RGB5_A1_OESSet:
        GL10_GL_PALETTE8_RGB5_A1_OESSet = true
        try:
            GL10_GL_PALETTE8_RGB5_A1_OESValue = 35737
        except JException:
            GL10_GL_PALETTE8_RGB5_A1_OESFailed = true
            raise
    elif GL10_GL_PALETTE8_RGB5_A1_OESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_PALETTE8_RGB5_A1_OESValue

var GL10_GL_PALETTE8_RGB8_OESValue: int32
var GL10_GL_PALETTE8_RGB8_OESSet = false
var GL10_GL_PALETTE8_RGB8_OESFailed = false
proc GL_PALETTE8_RGB8_OES*(t: typedesc[GL10]): int32 =
    if not GL10_GL_PALETTE8_RGB8_OESSet:
        GL10_GL_PALETTE8_RGB8_OESSet = true
        try:
            GL10_GL_PALETTE8_RGB8_OESValue = 35733
        except JException:
            GL10_GL_PALETTE8_RGB8_OESFailed = true
            raise
    elif GL10_GL_PALETTE8_RGB8_OESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_PALETTE8_RGB8_OESValue

var GL10_GL_PALETTE8_RGBA4_OESValue: int32
var GL10_GL_PALETTE8_RGBA4_OESSet = false
var GL10_GL_PALETTE8_RGBA4_OESFailed = false
proc GL_PALETTE8_RGBA4_OES*(t: typedesc[GL10]): int32 =
    if not GL10_GL_PALETTE8_RGBA4_OESSet:
        GL10_GL_PALETTE8_RGBA4_OESSet = true
        try:
            GL10_GL_PALETTE8_RGBA4_OESValue = 35736
        except JException:
            GL10_GL_PALETTE8_RGBA4_OESFailed = true
            raise
    elif GL10_GL_PALETTE8_RGBA4_OESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_PALETTE8_RGBA4_OESValue

var GL10_GL_PALETTE8_RGBA8_OESValue: int32
var GL10_GL_PALETTE8_RGBA8_OESSet = false
var GL10_GL_PALETTE8_RGBA8_OESFailed = false
proc GL_PALETTE8_RGBA8_OES*(t: typedesc[GL10]): int32 =
    if not GL10_GL_PALETTE8_RGBA8_OESSet:
        GL10_GL_PALETTE8_RGBA8_OESSet = true
        try:
            GL10_GL_PALETTE8_RGBA8_OESValue = 35734
        except JException:
            GL10_GL_PALETTE8_RGBA8_OESFailed = true
            raise
    elif GL10_GL_PALETTE8_RGBA8_OESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_PALETTE8_RGBA8_OESValue

var GL10_GL_PERSPECTIVE_CORRECTION_HINTValue: int32
var GL10_GL_PERSPECTIVE_CORRECTION_HINTSet = false
var GL10_GL_PERSPECTIVE_CORRECTION_HINTFailed = false
proc GL_PERSPECTIVE_CORRECTION_HINT*(t: typedesc[GL10]): int32 =
    if not GL10_GL_PERSPECTIVE_CORRECTION_HINTSet:
        GL10_GL_PERSPECTIVE_CORRECTION_HINTSet = true
        try:
            GL10_GL_PERSPECTIVE_CORRECTION_HINTValue = 3152
        except JException:
            GL10_GL_PERSPECTIVE_CORRECTION_HINTFailed = true
            raise
    elif GL10_GL_PERSPECTIVE_CORRECTION_HINTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_PERSPECTIVE_CORRECTION_HINTValue

var GL10_GL_POINT_SMOOTHValue: int32
var GL10_GL_POINT_SMOOTHSet = false
var GL10_GL_POINT_SMOOTHFailed = false
proc GL_POINT_SMOOTH*(t: typedesc[GL10]): int32 =
    if not GL10_GL_POINT_SMOOTHSet:
        GL10_GL_POINT_SMOOTHSet = true
        try:
            GL10_GL_POINT_SMOOTHValue = 2832
        except JException:
            GL10_GL_POINT_SMOOTHFailed = true
            raise
    elif GL10_GL_POINT_SMOOTHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_POINT_SMOOTHValue

var GL10_GL_POINT_SMOOTH_HINTValue: int32
var GL10_GL_POINT_SMOOTH_HINTSet = false
var GL10_GL_POINT_SMOOTH_HINTFailed = false
proc GL_POINT_SMOOTH_HINT*(t: typedesc[GL10]): int32 =
    if not GL10_GL_POINT_SMOOTH_HINTSet:
        GL10_GL_POINT_SMOOTH_HINTSet = true
        try:
            GL10_GL_POINT_SMOOTH_HINTValue = 3153
        except JException:
            GL10_GL_POINT_SMOOTH_HINTFailed = true
            raise
    elif GL10_GL_POINT_SMOOTH_HINTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_POINT_SMOOTH_HINTValue

var GL10_GL_POINTSValue: int32
var GL10_GL_POINTSSet = false
var GL10_GL_POINTSFailed = false
proc GL_POINTS*(t: typedesc[GL10]): int32 =
    if not GL10_GL_POINTSSet:
        GL10_GL_POINTSSet = true
        try:
            GL10_GL_POINTSValue = 0
        except JException:
            GL10_GL_POINTSFailed = true
            raise
    elif GL10_GL_POINTSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_POINTSValue

var GL10_GL_POINT_FADE_THRESHOLD_SIZEValue: int32
var GL10_GL_POINT_FADE_THRESHOLD_SIZESet = false
var GL10_GL_POINT_FADE_THRESHOLD_SIZEFailed = false
proc GL_POINT_FADE_THRESHOLD_SIZE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_POINT_FADE_THRESHOLD_SIZESet:
        GL10_GL_POINT_FADE_THRESHOLD_SIZESet = true
        try:
            GL10_GL_POINT_FADE_THRESHOLD_SIZEValue = 33064
        except JException:
            GL10_GL_POINT_FADE_THRESHOLD_SIZEFailed = true
            raise
    elif GL10_GL_POINT_FADE_THRESHOLD_SIZEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_POINT_FADE_THRESHOLD_SIZEValue

var GL10_GL_POINT_SIZEValue: int32
var GL10_GL_POINT_SIZESet = false
var GL10_GL_POINT_SIZEFailed = false
proc GL_POINT_SIZE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_POINT_SIZESet:
        GL10_GL_POINT_SIZESet = true
        try:
            GL10_GL_POINT_SIZEValue = 2833
        except JException:
            GL10_GL_POINT_SIZEFailed = true
            raise
    elif GL10_GL_POINT_SIZEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_POINT_SIZEValue

var GL10_GL_POLYGON_OFFSET_FILLValue: int32
var GL10_GL_POLYGON_OFFSET_FILLSet = false
var GL10_GL_POLYGON_OFFSET_FILLFailed = false
proc GL_POLYGON_OFFSET_FILL*(t: typedesc[GL10]): int32 =
    if not GL10_GL_POLYGON_OFFSET_FILLSet:
        GL10_GL_POLYGON_OFFSET_FILLSet = true
        try:
            GL10_GL_POLYGON_OFFSET_FILLValue = 32823
        except JException:
            GL10_GL_POLYGON_OFFSET_FILLFailed = true
            raise
    elif GL10_GL_POLYGON_OFFSET_FILLFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_POLYGON_OFFSET_FILLValue

var GL10_GL_POLYGON_SMOOTH_HINTValue: int32
var GL10_GL_POLYGON_SMOOTH_HINTSet = false
var GL10_GL_POLYGON_SMOOTH_HINTFailed = false
proc GL_POLYGON_SMOOTH_HINT*(t: typedesc[GL10]): int32 =
    if not GL10_GL_POLYGON_SMOOTH_HINTSet:
        GL10_GL_POLYGON_SMOOTH_HINTSet = true
        try:
            GL10_GL_POLYGON_SMOOTH_HINTValue = 3155
        except JException:
            GL10_GL_POLYGON_SMOOTH_HINTFailed = true
            raise
    elif GL10_GL_POLYGON_SMOOTH_HINTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_POLYGON_SMOOTH_HINTValue

var GL10_GL_POSITIONValue: int32
var GL10_GL_POSITIONSet = false
var GL10_GL_POSITIONFailed = false
proc GL_POSITION*(t: typedesc[GL10]): int32 =
    if not GL10_GL_POSITIONSet:
        GL10_GL_POSITIONSet = true
        try:
            GL10_GL_POSITIONValue = 4611
        except JException:
            GL10_GL_POSITIONFailed = true
            raise
    elif GL10_GL_POSITIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_POSITIONValue

var GL10_GL_PROJECTIONValue: int32
var GL10_GL_PROJECTIONSet = false
var GL10_GL_PROJECTIONFailed = false
proc GL_PROJECTION*(t: typedesc[GL10]): int32 =
    if not GL10_GL_PROJECTIONSet:
        GL10_GL_PROJECTIONSet = true
        try:
            GL10_GL_PROJECTIONValue = 5889
        except JException:
            GL10_GL_PROJECTIONFailed = true
            raise
    elif GL10_GL_PROJECTIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_PROJECTIONValue

var GL10_GL_QUADRATIC_ATTENUATIONValue: int32
var GL10_GL_QUADRATIC_ATTENUATIONSet = false
var GL10_GL_QUADRATIC_ATTENUATIONFailed = false
proc GL_QUADRATIC_ATTENUATION*(t: typedesc[GL10]): int32 =
    if not GL10_GL_QUADRATIC_ATTENUATIONSet:
        GL10_GL_QUADRATIC_ATTENUATIONSet = true
        try:
            GL10_GL_QUADRATIC_ATTENUATIONValue = 4617
        except JException:
            GL10_GL_QUADRATIC_ATTENUATIONFailed = true
            raise
    elif GL10_GL_QUADRATIC_ATTENUATIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_QUADRATIC_ATTENUATIONValue

var GL10_GL_RED_BITSValue: int32
var GL10_GL_RED_BITSSet = false
var GL10_GL_RED_BITSFailed = false
proc GL_RED_BITS*(t: typedesc[GL10]): int32 =
    if not GL10_GL_RED_BITSSet:
        GL10_GL_RED_BITSSet = true
        try:
            GL10_GL_RED_BITSValue = 3410
        except JException:
            GL10_GL_RED_BITSFailed = true
            raise
    elif GL10_GL_RED_BITSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_RED_BITSValue

var GL10_GL_RENDERERValue: int32
var GL10_GL_RENDERERSet = false
var GL10_GL_RENDERERFailed = false
proc GL_RENDERER*(t: typedesc[GL10]): int32 =
    if not GL10_GL_RENDERERSet:
        GL10_GL_RENDERERSet = true
        try:
            GL10_GL_RENDERERValue = 7937
        except JException:
            GL10_GL_RENDERERFailed = true
            raise
    elif GL10_GL_RENDERERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_RENDERERValue

var GL10_GL_REPEATValue: int32
var GL10_GL_REPEATSet = false
var GL10_GL_REPEATFailed = false
proc GL_REPEAT*(t: typedesc[GL10]): int32 =
    if not GL10_GL_REPEATSet:
        GL10_GL_REPEATSet = true
        try:
            GL10_GL_REPEATValue = 10497
        except JException:
            GL10_GL_REPEATFailed = true
            raise
    elif GL10_GL_REPEATFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_REPEATValue

var GL10_GL_REPLACEValue: int32
var GL10_GL_REPLACESet = false
var GL10_GL_REPLACEFailed = false
proc GL_REPLACE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_REPLACESet:
        GL10_GL_REPLACESet = true
        try:
            GL10_GL_REPLACEValue = 7681
        except JException:
            GL10_GL_REPLACEFailed = true
            raise
    elif GL10_GL_REPLACEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_REPLACEValue

var GL10_GL_RESCALE_NORMALValue: int32
var GL10_GL_RESCALE_NORMALSet = false
var GL10_GL_RESCALE_NORMALFailed = false
proc GL_RESCALE_NORMAL*(t: typedesc[GL10]): int32 =
    if not GL10_GL_RESCALE_NORMALSet:
        GL10_GL_RESCALE_NORMALSet = true
        try:
            GL10_GL_RESCALE_NORMALValue = 32826
        except JException:
            GL10_GL_RESCALE_NORMALFailed = true
            raise
    elif GL10_GL_RESCALE_NORMALFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_RESCALE_NORMALValue

var GL10_GL_RGBValue: int32
var GL10_GL_RGBSet = false
var GL10_GL_RGBFailed = false
proc GL_RGB*(t: typedesc[GL10]): int32 =
    if not GL10_GL_RGBSet:
        GL10_GL_RGBSet = true
        try:
            GL10_GL_RGBValue = 6407
        except JException:
            GL10_GL_RGBFailed = true
            raise
    elif GL10_GL_RGBFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_RGBValue

var GL10_GL_RGBAValue: int32
var GL10_GL_RGBASet = false
var GL10_GL_RGBAFailed = false
proc GL_RGBA*(t: typedesc[GL10]): int32 =
    if not GL10_GL_RGBASet:
        GL10_GL_RGBASet = true
        try:
            GL10_GL_RGBAValue = 6408
        except JException:
            GL10_GL_RGBAFailed = true
            raise
    elif GL10_GL_RGBAFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_RGBAValue

var GL10_GL_SAMPLE_ALPHA_TO_COVERAGEValue: int32
var GL10_GL_SAMPLE_ALPHA_TO_COVERAGESet = false
var GL10_GL_SAMPLE_ALPHA_TO_COVERAGEFailed = false
proc GL_SAMPLE_ALPHA_TO_COVERAGE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_SAMPLE_ALPHA_TO_COVERAGESet:
        GL10_GL_SAMPLE_ALPHA_TO_COVERAGESet = true
        try:
            GL10_GL_SAMPLE_ALPHA_TO_COVERAGEValue = 32926
        except JException:
            GL10_GL_SAMPLE_ALPHA_TO_COVERAGEFailed = true
            raise
    elif GL10_GL_SAMPLE_ALPHA_TO_COVERAGEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_SAMPLE_ALPHA_TO_COVERAGEValue

var GL10_GL_SAMPLE_ALPHA_TO_ONEValue: int32
var GL10_GL_SAMPLE_ALPHA_TO_ONESet = false
var GL10_GL_SAMPLE_ALPHA_TO_ONEFailed = false
proc GL_SAMPLE_ALPHA_TO_ONE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_SAMPLE_ALPHA_TO_ONESet:
        GL10_GL_SAMPLE_ALPHA_TO_ONESet = true
        try:
            GL10_GL_SAMPLE_ALPHA_TO_ONEValue = 32927
        except JException:
            GL10_GL_SAMPLE_ALPHA_TO_ONEFailed = true
            raise
    elif GL10_GL_SAMPLE_ALPHA_TO_ONEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_SAMPLE_ALPHA_TO_ONEValue

var GL10_GL_SAMPLE_COVERAGEValue: int32
var GL10_GL_SAMPLE_COVERAGESet = false
var GL10_GL_SAMPLE_COVERAGEFailed = false
proc GL_SAMPLE_COVERAGE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_SAMPLE_COVERAGESet:
        GL10_GL_SAMPLE_COVERAGESet = true
        try:
            GL10_GL_SAMPLE_COVERAGEValue = 32928
        except JException:
            GL10_GL_SAMPLE_COVERAGEFailed = true
            raise
    elif GL10_GL_SAMPLE_COVERAGEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_SAMPLE_COVERAGEValue

var GL10_GL_SCISSOR_TESTValue: int32
var GL10_GL_SCISSOR_TESTSet = false
var GL10_GL_SCISSOR_TESTFailed = false
proc GL_SCISSOR_TEST*(t: typedesc[GL10]): int32 =
    if not GL10_GL_SCISSOR_TESTSet:
        GL10_GL_SCISSOR_TESTSet = true
        try:
            GL10_GL_SCISSOR_TESTValue = 3089
        except JException:
            GL10_GL_SCISSOR_TESTFailed = true
            raise
    elif GL10_GL_SCISSOR_TESTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_SCISSOR_TESTValue

var GL10_GL_SETValue: int32
var GL10_GL_SETSet = false
var GL10_GL_SETFailed = false
proc GL_SET*(t: typedesc[GL10]): int32 =
    if not GL10_GL_SETSet:
        GL10_GL_SETSet = true
        try:
            GL10_GL_SETValue = 5391
        except JException:
            GL10_GL_SETFailed = true
            raise
    elif GL10_GL_SETFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_SETValue

var GL10_GL_SHININESSValue: int32
var GL10_GL_SHININESSSet = false
var GL10_GL_SHININESSFailed = false
proc GL_SHININESS*(t: typedesc[GL10]): int32 =
    if not GL10_GL_SHININESSSet:
        GL10_GL_SHININESSSet = true
        try:
            GL10_GL_SHININESSValue = 5633
        except JException:
            GL10_GL_SHININESSFailed = true
            raise
    elif GL10_GL_SHININESSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_SHININESSValue

var GL10_GL_SHORTValue: int32
var GL10_GL_SHORTSet = false
var GL10_GL_SHORTFailed = false
proc GL_SHORT*(t: typedesc[GL10]): int32 =
    if not GL10_GL_SHORTSet:
        GL10_GL_SHORTSet = true
        try:
            GL10_GL_SHORTValue = 5122
        except JException:
            GL10_GL_SHORTFailed = true
            raise
    elif GL10_GL_SHORTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_SHORTValue

var GL10_GL_SMOOTHValue: int32
var GL10_GL_SMOOTHSet = false
var GL10_GL_SMOOTHFailed = false
proc GL_SMOOTH*(t: typedesc[GL10]): int32 =
    if not GL10_GL_SMOOTHSet:
        GL10_GL_SMOOTHSet = true
        try:
            GL10_GL_SMOOTHValue = 7425
        except JException:
            GL10_GL_SMOOTHFailed = true
            raise
    elif GL10_GL_SMOOTHFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_SMOOTHValue

var GL10_GL_SMOOTH_LINE_WIDTH_RANGEValue: int32
var GL10_GL_SMOOTH_LINE_WIDTH_RANGESet = false
var GL10_GL_SMOOTH_LINE_WIDTH_RANGEFailed = false
proc GL_SMOOTH_LINE_WIDTH_RANGE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_SMOOTH_LINE_WIDTH_RANGESet:
        GL10_GL_SMOOTH_LINE_WIDTH_RANGESet = true
        try:
            GL10_GL_SMOOTH_LINE_WIDTH_RANGEValue = 2850
        except JException:
            GL10_GL_SMOOTH_LINE_WIDTH_RANGEFailed = true
            raise
    elif GL10_GL_SMOOTH_LINE_WIDTH_RANGEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_SMOOTH_LINE_WIDTH_RANGEValue

var GL10_GL_SMOOTH_POINT_SIZE_RANGEValue: int32
var GL10_GL_SMOOTH_POINT_SIZE_RANGESet = false
var GL10_GL_SMOOTH_POINT_SIZE_RANGEFailed = false
proc GL_SMOOTH_POINT_SIZE_RANGE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_SMOOTH_POINT_SIZE_RANGESet:
        GL10_GL_SMOOTH_POINT_SIZE_RANGESet = true
        try:
            GL10_GL_SMOOTH_POINT_SIZE_RANGEValue = 2834
        except JException:
            GL10_GL_SMOOTH_POINT_SIZE_RANGEFailed = true
            raise
    elif GL10_GL_SMOOTH_POINT_SIZE_RANGEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_SMOOTH_POINT_SIZE_RANGEValue

var GL10_GL_SPECULARValue: int32
var GL10_GL_SPECULARSet = false
var GL10_GL_SPECULARFailed = false
proc GL_SPECULAR*(t: typedesc[GL10]): int32 =
    if not GL10_GL_SPECULARSet:
        GL10_GL_SPECULARSet = true
        try:
            GL10_GL_SPECULARValue = 4610
        except JException:
            GL10_GL_SPECULARFailed = true
            raise
    elif GL10_GL_SPECULARFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_SPECULARValue

var GL10_GL_SPOT_CUTOFFValue: int32
var GL10_GL_SPOT_CUTOFFSet = false
var GL10_GL_SPOT_CUTOFFFailed = false
proc GL_SPOT_CUTOFF*(t: typedesc[GL10]): int32 =
    if not GL10_GL_SPOT_CUTOFFSet:
        GL10_GL_SPOT_CUTOFFSet = true
        try:
            GL10_GL_SPOT_CUTOFFValue = 4614
        except JException:
            GL10_GL_SPOT_CUTOFFFailed = true
            raise
    elif GL10_GL_SPOT_CUTOFFFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_SPOT_CUTOFFValue

var GL10_GL_SPOT_DIRECTIONValue: int32
var GL10_GL_SPOT_DIRECTIONSet = false
var GL10_GL_SPOT_DIRECTIONFailed = false
proc GL_SPOT_DIRECTION*(t: typedesc[GL10]): int32 =
    if not GL10_GL_SPOT_DIRECTIONSet:
        GL10_GL_SPOT_DIRECTIONSet = true
        try:
            GL10_GL_SPOT_DIRECTIONValue = 4612
        except JException:
            GL10_GL_SPOT_DIRECTIONFailed = true
            raise
    elif GL10_GL_SPOT_DIRECTIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_SPOT_DIRECTIONValue

var GL10_GL_SPOT_EXPONENTValue: int32
var GL10_GL_SPOT_EXPONENTSet = false
var GL10_GL_SPOT_EXPONENTFailed = false
proc GL_SPOT_EXPONENT*(t: typedesc[GL10]): int32 =
    if not GL10_GL_SPOT_EXPONENTSet:
        GL10_GL_SPOT_EXPONENTSet = true
        try:
            GL10_GL_SPOT_EXPONENTValue = 4613
        except JException:
            GL10_GL_SPOT_EXPONENTFailed = true
            raise
    elif GL10_GL_SPOT_EXPONENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_SPOT_EXPONENTValue

var GL10_GL_SRC_ALPHAValue: int32
var GL10_GL_SRC_ALPHASet = false
var GL10_GL_SRC_ALPHAFailed = false
proc GL_SRC_ALPHA*(t: typedesc[GL10]): int32 =
    if not GL10_GL_SRC_ALPHASet:
        GL10_GL_SRC_ALPHASet = true
        try:
            GL10_GL_SRC_ALPHAValue = 770
        except JException:
            GL10_GL_SRC_ALPHAFailed = true
            raise
    elif GL10_GL_SRC_ALPHAFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_SRC_ALPHAValue

var GL10_GL_SRC_ALPHA_SATURATEValue: int32
var GL10_GL_SRC_ALPHA_SATURATESet = false
var GL10_GL_SRC_ALPHA_SATURATEFailed = false
proc GL_SRC_ALPHA_SATURATE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_SRC_ALPHA_SATURATESet:
        GL10_GL_SRC_ALPHA_SATURATESet = true
        try:
            GL10_GL_SRC_ALPHA_SATURATEValue = 776
        except JException:
            GL10_GL_SRC_ALPHA_SATURATEFailed = true
            raise
    elif GL10_GL_SRC_ALPHA_SATURATEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_SRC_ALPHA_SATURATEValue

var GL10_GL_SRC_COLORValue: int32
var GL10_GL_SRC_COLORSet = false
var GL10_GL_SRC_COLORFailed = false
proc GL_SRC_COLOR*(t: typedesc[GL10]): int32 =
    if not GL10_GL_SRC_COLORSet:
        GL10_GL_SRC_COLORSet = true
        try:
            GL10_GL_SRC_COLORValue = 768
        except JException:
            GL10_GL_SRC_COLORFailed = true
            raise
    elif GL10_GL_SRC_COLORFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_SRC_COLORValue

var GL10_GL_STACK_OVERFLOWValue: int32
var GL10_GL_STACK_OVERFLOWSet = false
var GL10_GL_STACK_OVERFLOWFailed = false
proc GL_STACK_OVERFLOW*(t: typedesc[GL10]): int32 =
    if not GL10_GL_STACK_OVERFLOWSet:
        GL10_GL_STACK_OVERFLOWSet = true
        try:
            GL10_GL_STACK_OVERFLOWValue = 1283
        except JException:
            GL10_GL_STACK_OVERFLOWFailed = true
            raise
    elif GL10_GL_STACK_OVERFLOWFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_STACK_OVERFLOWValue

var GL10_GL_STACK_UNDERFLOWValue: int32
var GL10_GL_STACK_UNDERFLOWSet = false
var GL10_GL_STACK_UNDERFLOWFailed = false
proc GL_STACK_UNDERFLOW*(t: typedesc[GL10]): int32 =
    if not GL10_GL_STACK_UNDERFLOWSet:
        GL10_GL_STACK_UNDERFLOWSet = true
        try:
            GL10_GL_STACK_UNDERFLOWValue = 1284
        except JException:
            GL10_GL_STACK_UNDERFLOWFailed = true
            raise
    elif GL10_GL_STACK_UNDERFLOWFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_STACK_UNDERFLOWValue

var GL10_GL_STENCIL_BITSValue: int32
var GL10_GL_STENCIL_BITSSet = false
var GL10_GL_STENCIL_BITSFailed = false
proc GL_STENCIL_BITS*(t: typedesc[GL10]): int32 =
    if not GL10_GL_STENCIL_BITSSet:
        GL10_GL_STENCIL_BITSSet = true
        try:
            GL10_GL_STENCIL_BITSValue = 3415
        except JException:
            GL10_GL_STENCIL_BITSFailed = true
            raise
    elif GL10_GL_STENCIL_BITSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_STENCIL_BITSValue

var GL10_GL_STENCIL_BUFFER_BITValue: int32
var GL10_GL_STENCIL_BUFFER_BITSet = false
var GL10_GL_STENCIL_BUFFER_BITFailed = false
proc GL_STENCIL_BUFFER_BIT*(t: typedesc[GL10]): int32 =
    if not GL10_GL_STENCIL_BUFFER_BITSet:
        GL10_GL_STENCIL_BUFFER_BITSet = true
        try:
            GL10_GL_STENCIL_BUFFER_BITValue = 1024
        except JException:
            GL10_GL_STENCIL_BUFFER_BITFailed = true
            raise
    elif GL10_GL_STENCIL_BUFFER_BITFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_STENCIL_BUFFER_BITValue

var GL10_GL_STENCIL_TESTValue: int32
var GL10_GL_STENCIL_TESTSet = false
var GL10_GL_STENCIL_TESTFailed = false
proc GL_STENCIL_TEST*(t: typedesc[GL10]): int32 =
    if not GL10_GL_STENCIL_TESTSet:
        GL10_GL_STENCIL_TESTSet = true
        try:
            GL10_GL_STENCIL_TESTValue = 2960
        except JException:
            GL10_GL_STENCIL_TESTFailed = true
            raise
    elif GL10_GL_STENCIL_TESTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_STENCIL_TESTValue

var GL10_GL_SUBPIXEL_BITSValue: int32
var GL10_GL_SUBPIXEL_BITSSet = false
var GL10_GL_SUBPIXEL_BITSFailed = false
proc GL_SUBPIXEL_BITS*(t: typedesc[GL10]): int32 =
    if not GL10_GL_SUBPIXEL_BITSSet:
        GL10_GL_SUBPIXEL_BITSSet = true
        try:
            GL10_GL_SUBPIXEL_BITSValue = 3408
        except JException:
            GL10_GL_SUBPIXEL_BITSFailed = true
            raise
    elif GL10_GL_SUBPIXEL_BITSFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_SUBPIXEL_BITSValue

var GL10_GL_TEXTUREValue: int32
var GL10_GL_TEXTURESet = false
var GL10_GL_TEXTUREFailed = false
proc GL_TEXTURE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURESet:
        GL10_GL_TEXTURESet = true
        try:
            GL10_GL_TEXTUREValue = 5890
        except JException:
            GL10_GL_TEXTUREFailed = true
            raise
    elif GL10_GL_TEXTUREFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTUREValue

var GL10_GL_TEXTURE_2DValue: int32
var GL10_GL_TEXTURE_2DSet = false
var GL10_GL_TEXTURE_2DFailed = false
proc GL_TEXTURE_2D*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE_2DSet:
        GL10_GL_TEXTURE_2DSet = true
        try:
            GL10_GL_TEXTURE_2DValue = 3553
        except JException:
            GL10_GL_TEXTURE_2DFailed = true
            raise
    elif GL10_GL_TEXTURE_2DFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE_2DValue

var GL10_GL_TEXTURE_COORD_ARRAYValue: int32
var GL10_GL_TEXTURE_COORD_ARRAYSet = false
var GL10_GL_TEXTURE_COORD_ARRAYFailed = false
proc GL_TEXTURE_COORD_ARRAY*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE_COORD_ARRAYSet:
        GL10_GL_TEXTURE_COORD_ARRAYSet = true
        try:
            GL10_GL_TEXTURE_COORD_ARRAYValue = 32888
        except JException:
            GL10_GL_TEXTURE_COORD_ARRAYFailed = true
            raise
    elif GL10_GL_TEXTURE_COORD_ARRAYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE_COORD_ARRAYValue

var GL10_GL_TEXTURE_ENVValue: int32
var GL10_GL_TEXTURE_ENVSet = false
var GL10_GL_TEXTURE_ENVFailed = false
proc GL_TEXTURE_ENV*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE_ENVSet:
        GL10_GL_TEXTURE_ENVSet = true
        try:
            GL10_GL_TEXTURE_ENVValue = 8960
        except JException:
            GL10_GL_TEXTURE_ENVFailed = true
            raise
    elif GL10_GL_TEXTURE_ENVFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE_ENVValue

var GL10_GL_TEXTURE_ENV_COLORValue: int32
var GL10_GL_TEXTURE_ENV_COLORSet = false
var GL10_GL_TEXTURE_ENV_COLORFailed = false
proc GL_TEXTURE_ENV_COLOR*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE_ENV_COLORSet:
        GL10_GL_TEXTURE_ENV_COLORSet = true
        try:
            GL10_GL_TEXTURE_ENV_COLORValue = 8705
        except JException:
            GL10_GL_TEXTURE_ENV_COLORFailed = true
            raise
    elif GL10_GL_TEXTURE_ENV_COLORFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE_ENV_COLORValue

var GL10_GL_TEXTURE_ENV_MODEValue: int32
var GL10_GL_TEXTURE_ENV_MODESet = false
var GL10_GL_TEXTURE_ENV_MODEFailed = false
proc GL_TEXTURE_ENV_MODE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE_ENV_MODESet:
        GL10_GL_TEXTURE_ENV_MODESet = true
        try:
            GL10_GL_TEXTURE_ENV_MODEValue = 8704
        except JException:
            GL10_GL_TEXTURE_ENV_MODEFailed = true
            raise
    elif GL10_GL_TEXTURE_ENV_MODEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE_ENV_MODEValue

var GL10_GL_TEXTURE_MAG_FILTERValue: int32
var GL10_GL_TEXTURE_MAG_FILTERSet = false
var GL10_GL_TEXTURE_MAG_FILTERFailed = false
proc GL_TEXTURE_MAG_FILTER*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE_MAG_FILTERSet:
        GL10_GL_TEXTURE_MAG_FILTERSet = true
        try:
            GL10_GL_TEXTURE_MAG_FILTERValue = 10240
        except JException:
            GL10_GL_TEXTURE_MAG_FILTERFailed = true
            raise
    elif GL10_GL_TEXTURE_MAG_FILTERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE_MAG_FILTERValue

var GL10_GL_TEXTURE_MIN_FILTERValue: int32
var GL10_GL_TEXTURE_MIN_FILTERSet = false
var GL10_GL_TEXTURE_MIN_FILTERFailed = false
proc GL_TEXTURE_MIN_FILTER*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE_MIN_FILTERSet:
        GL10_GL_TEXTURE_MIN_FILTERSet = true
        try:
            GL10_GL_TEXTURE_MIN_FILTERValue = 10241
        except JException:
            GL10_GL_TEXTURE_MIN_FILTERFailed = true
            raise
    elif GL10_GL_TEXTURE_MIN_FILTERFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE_MIN_FILTERValue

var GL10_GL_TEXTURE_WRAP_SValue: int32
var GL10_GL_TEXTURE_WRAP_SSet = false
var GL10_GL_TEXTURE_WRAP_SFailed = false
proc GL_TEXTURE_WRAP_S*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE_WRAP_SSet:
        GL10_GL_TEXTURE_WRAP_SSet = true
        try:
            GL10_GL_TEXTURE_WRAP_SValue = 10242
        except JException:
            GL10_GL_TEXTURE_WRAP_SFailed = true
            raise
    elif GL10_GL_TEXTURE_WRAP_SFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE_WRAP_SValue

var GL10_GL_TEXTURE_WRAP_TValue: int32
var GL10_GL_TEXTURE_WRAP_TSet = false
var GL10_GL_TEXTURE_WRAP_TFailed = false
proc GL_TEXTURE_WRAP_T*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE_WRAP_TSet:
        GL10_GL_TEXTURE_WRAP_TSet = true
        try:
            GL10_GL_TEXTURE_WRAP_TValue = 10243
        except JException:
            GL10_GL_TEXTURE_WRAP_TFailed = true
            raise
    elif GL10_GL_TEXTURE_WRAP_TFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE_WRAP_TValue

var GL10_GL_TEXTURE0Value: int32
var GL10_GL_TEXTURE0Set = false
var GL10_GL_TEXTURE0Failed = false
proc GL_TEXTURE0*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE0Set:
        GL10_GL_TEXTURE0Set = true
        try:
            GL10_GL_TEXTURE0Value = 33984
        except JException:
            GL10_GL_TEXTURE0Failed = true
            raise
    elif GL10_GL_TEXTURE0Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE0Value

var GL10_GL_TEXTURE1Value: int32
var GL10_GL_TEXTURE1Set = false
var GL10_GL_TEXTURE1Failed = false
proc GL_TEXTURE1*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE1Set:
        GL10_GL_TEXTURE1Set = true
        try:
            GL10_GL_TEXTURE1Value = 33985
        except JException:
            GL10_GL_TEXTURE1Failed = true
            raise
    elif GL10_GL_TEXTURE1Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE1Value

var GL10_GL_TEXTURE2Value: int32
var GL10_GL_TEXTURE2Set = false
var GL10_GL_TEXTURE2Failed = false
proc GL_TEXTURE2*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE2Set:
        GL10_GL_TEXTURE2Set = true
        try:
            GL10_GL_TEXTURE2Value = 33986
        except JException:
            GL10_GL_TEXTURE2Failed = true
            raise
    elif GL10_GL_TEXTURE2Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE2Value

var GL10_GL_TEXTURE3Value: int32
var GL10_GL_TEXTURE3Set = false
var GL10_GL_TEXTURE3Failed = false
proc GL_TEXTURE3*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE3Set:
        GL10_GL_TEXTURE3Set = true
        try:
            GL10_GL_TEXTURE3Value = 33987
        except JException:
            GL10_GL_TEXTURE3Failed = true
            raise
    elif GL10_GL_TEXTURE3Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE3Value

var GL10_GL_TEXTURE4Value: int32
var GL10_GL_TEXTURE4Set = false
var GL10_GL_TEXTURE4Failed = false
proc GL_TEXTURE4*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE4Set:
        GL10_GL_TEXTURE4Set = true
        try:
            GL10_GL_TEXTURE4Value = 33988
        except JException:
            GL10_GL_TEXTURE4Failed = true
            raise
    elif GL10_GL_TEXTURE4Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE4Value

var GL10_GL_TEXTURE5Value: int32
var GL10_GL_TEXTURE5Set = false
var GL10_GL_TEXTURE5Failed = false
proc GL_TEXTURE5*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE5Set:
        GL10_GL_TEXTURE5Set = true
        try:
            GL10_GL_TEXTURE5Value = 33989
        except JException:
            GL10_GL_TEXTURE5Failed = true
            raise
    elif GL10_GL_TEXTURE5Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE5Value

var GL10_GL_TEXTURE6Value: int32
var GL10_GL_TEXTURE6Set = false
var GL10_GL_TEXTURE6Failed = false
proc GL_TEXTURE6*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE6Set:
        GL10_GL_TEXTURE6Set = true
        try:
            GL10_GL_TEXTURE6Value = 33990
        except JException:
            GL10_GL_TEXTURE6Failed = true
            raise
    elif GL10_GL_TEXTURE6Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE6Value

var GL10_GL_TEXTURE7Value: int32
var GL10_GL_TEXTURE7Set = false
var GL10_GL_TEXTURE7Failed = false
proc GL_TEXTURE7*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE7Set:
        GL10_GL_TEXTURE7Set = true
        try:
            GL10_GL_TEXTURE7Value = 33991
        except JException:
            GL10_GL_TEXTURE7Failed = true
            raise
    elif GL10_GL_TEXTURE7Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE7Value

var GL10_GL_TEXTURE8Value: int32
var GL10_GL_TEXTURE8Set = false
var GL10_GL_TEXTURE8Failed = false
proc GL_TEXTURE8*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE8Set:
        GL10_GL_TEXTURE8Set = true
        try:
            GL10_GL_TEXTURE8Value = 33992
        except JException:
            GL10_GL_TEXTURE8Failed = true
            raise
    elif GL10_GL_TEXTURE8Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE8Value

var GL10_GL_TEXTURE9Value: int32
var GL10_GL_TEXTURE9Set = false
var GL10_GL_TEXTURE9Failed = false
proc GL_TEXTURE9*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE9Set:
        GL10_GL_TEXTURE9Set = true
        try:
            GL10_GL_TEXTURE9Value = 33993
        except JException:
            GL10_GL_TEXTURE9Failed = true
            raise
    elif GL10_GL_TEXTURE9Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE9Value

var GL10_GL_TEXTURE10Value: int32
var GL10_GL_TEXTURE10Set = false
var GL10_GL_TEXTURE10Failed = false
proc GL_TEXTURE10*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE10Set:
        GL10_GL_TEXTURE10Set = true
        try:
            GL10_GL_TEXTURE10Value = 33994
        except JException:
            GL10_GL_TEXTURE10Failed = true
            raise
    elif GL10_GL_TEXTURE10Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE10Value

var GL10_GL_TEXTURE11Value: int32
var GL10_GL_TEXTURE11Set = false
var GL10_GL_TEXTURE11Failed = false
proc GL_TEXTURE11*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE11Set:
        GL10_GL_TEXTURE11Set = true
        try:
            GL10_GL_TEXTURE11Value = 33995
        except JException:
            GL10_GL_TEXTURE11Failed = true
            raise
    elif GL10_GL_TEXTURE11Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE11Value

var GL10_GL_TEXTURE12Value: int32
var GL10_GL_TEXTURE12Set = false
var GL10_GL_TEXTURE12Failed = false
proc GL_TEXTURE12*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE12Set:
        GL10_GL_TEXTURE12Set = true
        try:
            GL10_GL_TEXTURE12Value = 33996
        except JException:
            GL10_GL_TEXTURE12Failed = true
            raise
    elif GL10_GL_TEXTURE12Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE12Value

var GL10_GL_TEXTURE13Value: int32
var GL10_GL_TEXTURE13Set = false
var GL10_GL_TEXTURE13Failed = false
proc GL_TEXTURE13*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE13Set:
        GL10_GL_TEXTURE13Set = true
        try:
            GL10_GL_TEXTURE13Value = 33997
        except JException:
            GL10_GL_TEXTURE13Failed = true
            raise
    elif GL10_GL_TEXTURE13Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE13Value

var GL10_GL_TEXTURE14Value: int32
var GL10_GL_TEXTURE14Set = false
var GL10_GL_TEXTURE14Failed = false
proc GL_TEXTURE14*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE14Set:
        GL10_GL_TEXTURE14Set = true
        try:
            GL10_GL_TEXTURE14Value = 33998
        except JException:
            GL10_GL_TEXTURE14Failed = true
            raise
    elif GL10_GL_TEXTURE14Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE14Value

var GL10_GL_TEXTURE15Value: int32
var GL10_GL_TEXTURE15Set = false
var GL10_GL_TEXTURE15Failed = false
proc GL_TEXTURE15*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE15Set:
        GL10_GL_TEXTURE15Set = true
        try:
            GL10_GL_TEXTURE15Value = 33999
        except JException:
            GL10_GL_TEXTURE15Failed = true
            raise
    elif GL10_GL_TEXTURE15Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE15Value

var GL10_GL_TEXTURE16Value: int32
var GL10_GL_TEXTURE16Set = false
var GL10_GL_TEXTURE16Failed = false
proc GL_TEXTURE16*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE16Set:
        GL10_GL_TEXTURE16Set = true
        try:
            GL10_GL_TEXTURE16Value = 34000
        except JException:
            GL10_GL_TEXTURE16Failed = true
            raise
    elif GL10_GL_TEXTURE16Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE16Value

var GL10_GL_TEXTURE17Value: int32
var GL10_GL_TEXTURE17Set = false
var GL10_GL_TEXTURE17Failed = false
proc GL_TEXTURE17*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE17Set:
        GL10_GL_TEXTURE17Set = true
        try:
            GL10_GL_TEXTURE17Value = 34001
        except JException:
            GL10_GL_TEXTURE17Failed = true
            raise
    elif GL10_GL_TEXTURE17Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE17Value

var GL10_GL_TEXTURE18Value: int32
var GL10_GL_TEXTURE18Set = false
var GL10_GL_TEXTURE18Failed = false
proc GL_TEXTURE18*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE18Set:
        GL10_GL_TEXTURE18Set = true
        try:
            GL10_GL_TEXTURE18Value = 34002
        except JException:
            GL10_GL_TEXTURE18Failed = true
            raise
    elif GL10_GL_TEXTURE18Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE18Value

var GL10_GL_TEXTURE19Value: int32
var GL10_GL_TEXTURE19Set = false
var GL10_GL_TEXTURE19Failed = false
proc GL_TEXTURE19*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE19Set:
        GL10_GL_TEXTURE19Set = true
        try:
            GL10_GL_TEXTURE19Value = 34003
        except JException:
            GL10_GL_TEXTURE19Failed = true
            raise
    elif GL10_GL_TEXTURE19Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE19Value

var GL10_GL_TEXTURE20Value: int32
var GL10_GL_TEXTURE20Set = false
var GL10_GL_TEXTURE20Failed = false
proc GL_TEXTURE20*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE20Set:
        GL10_GL_TEXTURE20Set = true
        try:
            GL10_GL_TEXTURE20Value = 34004
        except JException:
            GL10_GL_TEXTURE20Failed = true
            raise
    elif GL10_GL_TEXTURE20Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE20Value

var GL10_GL_TEXTURE21Value: int32
var GL10_GL_TEXTURE21Set = false
var GL10_GL_TEXTURE21Failed = false
proc GL_TEXTURE21*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE21Set:
        GL10_GL_TEXTURE21Set = true
        try:
            GL10_GL_TEXTURE21Value = 34005
        except JException:
            GL10_GL_TEXTURE21Failed = true
            raise
    elif GL10_GL_TEXTURE21Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE21Value

var GL10_GL_TEXTURE22Value: int32
var GL10_GL_TEXTURE22Set = false
var GL10_GL_TEXTURE22Failed = false
proc GL_TEXTURE22*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE22Set:
        GL10_GL_TEXTURE22Set = true
        try:
            GL10_GL_TEXTURE22Value = 34006
        except JException:
            GL10_GL_TEXTURE22Failed = true
            raise
    elif GL10_GL_TEXTURE22Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE22Value

var GL10_GL_TEXTURE23Value: int32
var GL10_GL_TEXTURE23Set = false
var GL10_GL_TEXTURE23Failed = false
proc GL_TEXTURE23*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE23Set:
        GL10_GL_TEXTURE23Set = true
        try:
            GL10_GL_TEXTURE23Value = 34007
        except JException:
            GL10_GL_TEXTURE23Failed = true
            raise
    elif GL10_GL_TEXTURE23Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE23Value

var GL10_GL_TEXTURE24Value: int32
var GL10_GL_TEXTURE24Set = false
var GL10_GL_TEXTURE24Failed = false
proc GL_TEXTURE24*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE24Set:
        GL10_GL_TEXTURE24Set = true
        try:
            GL10_GL_TEXTURE24Value = 34008
        except JException:
            GL10_GL_TEXTURE24Failed = true
            raise
    elif GL10_GL_TEXTURE24Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE24Value

var GL10_GL_TEXTURE25Value: int32
var GL10_GL_TEXTURE25Set = false
var GL10_GL_TEXTURE25Failed = false
proc GL_TEXTURE25*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE25Set:
        GL10_GL_TEXTURE25Set = true
        try:
            GL10_GL_TEXTURE25Value = 34009
        except JException:
            GL10_GL_TEXTURE25Failed = true
            raise
    elif GL10_GL_TEXTURE25Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE25Value

var GL10_GL_TEXTURE26Value: int32
var GL10_GL_TEXTURE26Set = false
var GL10_GL_TEXTURE26Failed = false
proc GL_TEXTURE26*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE26Set:
        GL10_GL_TEXTURE26Set = true
        try:
            GL10_GL_TEXTURE26Value = 34010
        except JException:
            GL10_GL_TEXTURE26Failed = true
            raise
    elif GL10_GL_TEXTURE26Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE26Value

var GL10_GL_TEXTURE27Value: int32
var GL10_GL_TEXTURE27Set = false
var GL10_GL_TEXTURE27Failed = false
proc GL_TEXTURE27*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE27Set:
        GL10_GL_TEXTURE27Set = true
        try:
            GL10_GL_TEXTURE27Value = 34011
        except JException:
            GL10_GL_TEXTURE27Failed = true
            raise
    elif GL10_GL_TEXTURE27Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE27Value

var GL10_GL_TEXTURE28Value: int32
var GL10_GL_TEXTURE28Set = false
var GL10_GL_TEXTURE28Failed = false
proc GL_TEXTURE28*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE28Set:
        GL10_GL_TEXTURE28Set = true
        try:
            GL10_GL_TEXTURE28Value = 34012
        except JException:
            GL10_GL_TEXTURE28Failed = true
            raise
    elif GL10_GL_TEXTURE28Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE28Value

var GL10_GL_TEXTURE29Value: int32
var GL10_GL_TEXTURE29Set = false
var GL10_GL_TEXTURE29Failed = false
proc GL_TEXTURE29*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE29Set:
        GL10_GL_TEXTURE29Set = true
        try:
            GL10_GL_TEXTURE29Value = 34013
        except JException:
            GL10_GL_TEXTURE29Failed = true
            raise
    elif GL10_GL_TEXTURE29Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE29Value

var GL10_GL_TEXTURE30Value: int32
var GL10_GL_TEXTURE30Set = false
var GL10_GL_TEXTURE30Failed = false
proc GL_TEXTURE30*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE30Set:
        GL10_GL_TEXTURE30Set = true
        try:
            GL10_GL_TEXTURE30Value = 34014
        except JException:
            GL10_GL_TEXTURE30Failed = true
            raise
    elif GL10_GL_TEXTURE30Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE30Value

var GL10_GL_TEXTURE31Value: int32
var GL10_GL_TEXTURE31Set = false
var GL10_GL_TEXTURE31Failed = false
proc GL_TEXTURE31*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TEXTURE31Set:
        GL10_GL_TEXTURE31Set = true
        try:
            GL10_GL_TEXTURE31Value = 34015
        except JException:
            GL10_GL_TEXTURE31Failed = true
            raise
    elif GL10_GL_TEXTURE31Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TEXTURE31Value

var GL10_GL_TRIANGLE_FANValue: int32
var GL10_GL_TRIANGLE_FANSet = false
var GL10_GL_TRIANGLE_FANFailed = false
proc GL_TRIANGLE_FAN*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TRIANGLE_FANSet:
        GL10_GL_TRIANGLE_FANSet = true
        try:
            GL10_GL_TRIANGLE_FANValue = 6
        except JException:
            GL10_GL_TRIANGLE_FANFailed = true
            raise
    elif GL10_GL_TRIANGLE_FANFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TRIANGLE_FANValue

var GL10_GL_TRIANGLE_STRIPValue: int32
var GL10_GL_TRIANGLE_STRIPSet = false
var GL10_GL_TRIANGLE_STRIPFailed = false
proc GL_TRIANGLE_STRIP*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TRIANGLE_STRIPSet:
        GL10_GL_TRIANGLE_STRIPSet = true
        try:
            GL10_GL_TRIANGLE_STRIPValue = 5
        except JException:
            GL10_GL_TRIANGLE_STRIPFailed = true
            raise
    elif GL10_GL_TRIANGLE_STRIPFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TRIANGLE_STRIPValue

var GL10_GL_TRIANGLESValue: int32
var GL10_GL_TRIANGLESSet = false
var GL10_GL_TRIANGLESFailed = false
proc GL_TRIANGLES*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TRIANGLESSet:
        GL10_GL_TRIANGLESSet = true
        try:
            GL10_GL_TRIANGLESValue = 4
        except JException:
            GL10_GL_TRIANGLESFailed = true
            raise
    elif GL10_GL_TRIANGLESFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TRIANGLESValue

var GL10_GL_TRUEValue: int32
var GL10_GL_TRUESet = false
var GL10_GL_TRUEFailed = false
proc GL_TRUE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_TRUESet:
        GL10_GL_TRUESet = true
        try:
            GL10_GL_TRUEValue = 1
        except JException:
            GL10_GL_TRUEFailed = true
            raise
    elif GL10_GL_TRUEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_TRUEValue

var GL10_GL_UNPACK_ALIGNMENTValue: int32
var GL10_GL_UNPACK_ALIGNMENTSet = false
var GL10_GL_UNPACK_ALIGNMENTFailed = false
proc GL_UNPACK_ALIGNMENT*(t: typedesc[GL10]): int32 =
    if not GL10_GL_UNPACK_ALIGNMENTSet:
        GL10_GL_UNPACK_ALIGNMENTSet = true
        try:
            GL10_GL_UNPACK_ALIGNMENTValue = 3317
        except JException:
            GL10_GL_UNPACK_ALIGNMENTFailed = true
            raise
    elif GL10_GL_UNPACK_ALIGNMENTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_UNPACK_ALIGNMENTValue

var GL10_GL_UNSIGNED_BYTEValue: int32
var GL10_GL_UNSIGNED_BYTESet = false
var GL10_GL_UNSIGNED_BYTEFailed = false
proc GL_UNSIGNED_BYTE*(t: typedesc[GL10]): int32 =
    if not GL10_GL_UNSIGNED_BYTESet:
        GL10_GL_UNSIGNED_BYTESet = true
        try:
            GL10_GL_UNSIGNED_BYTEValue = 5121
        except JException:
            GL10_GL_UNSIGNED_BYTEFailed = true
            raise
    elif GL10_GL_UNSIGNED_BYTEFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_UNSIGNED_BYTEValue

var GL10_GL_UNSIGNED_SHORTValue: int32
var GL10_GL_UNSIGNED_SHORTSet = false
var GL10_GL_UNSIGNED_SHORTFailed = false
proc GL_UNSIGNED_SHORT*(t: typedesc[GL10]): int32 =
    if not GL10_GL_UNSIGNED_SHORTSet:
        GL10_GL_UNSIGNED_SHORTSet = true
        try:
            GL10_GL_UNSIGNED_SHORTValue = 5123
        except JException:
            GL10_GL_UNSIGNED_SHORTFailed = true
            raise
    elif GL10_GL_UNSIGNED_SHORTFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_UNSIGNED_SHORTValue

var GL10_GL_UNSIGNED_SHORT_4_4_4_4Value: int32
var GL10_GL_UNSIGNED_SHORT_4_4_4_4Set = false
var GL10_GL_UNSIGNED_SHORT_4_4_4_4Failed = false
proc GL_UNSIGNED_SHORT_4_4_4_4*(t: typedesc[GL10]): int32 =
    if not GL10_GL_UNSIGNED_SHORT_4_4_4_4Set:
        GL10_GL_UNSIGNED_SHORT_4_4_4_4Set = true
        try:
            GL10_GL_UNSIGNED_SHORT_4_4_4_4Value = 32819
        except JException:
            GL10_GL_UNSIGNED_SHORT_4_4_4_4Failed = true
            raise
    elif GL10_GL_UNSIGNED_SHORT_4_4_4_4Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_UNSIGNED_SHORT_4_4_4_4Value

var GL10_GL_UNSIGNED_SHORT_5_5_5_1Value: int32
var GL10_GL_UNSIGNED_SHORT_5_5_5_1Set = false
var GL10_GL_UNSIGNED_SHORT_5_5_5_1Failed = false
proc GL_UNSIGNED_SHORT_5_5_5_1*(t: typedesc[GL10]): int32 =
    if not GL10_GL_UNSIGNED_SHORT_5_5_5_1Set:
        GL10_GL_UNSIGNED_SHORT_5_5_5_1Set = true
        try:
            GL10_GL_UNSIGNED_SHORT_5_5_5_1Value = 32820
        except JException:
            GL10_GL_UNSIGNED_SHORT_5_5_5_1Failed = true
            raise
    elif GL10_GL_UNSIGNED_SHORT_5_5_5_1Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_UNSIGNED_SHORT_5_5_5_1Value

var GL10_GL_UNSIGNED_SHORT_5_6_5Value: int32
var GL10_GL_UNSIGNED_SHORT_5_6_5Set = false
var GL10_GL_UNSIGNED_SHORT_5_6_5Failed = false
proc GL_UNSIGNED_SHORT_5_6_5*(t: typedesc[GL10]): int32 =
    if not GL10_GL_UNSIGNED_SHORT_5_6_5Set:
        GL10_GL_UNSIGNED_SHORT_5_6_5Set = true
        try:
            GL10_GL_UNSIGNED_SHORT_5_6_5Value = 33635
        except JException:
            GL10_GL_UNSIGNED_SHORT_5_6_5Failed = true
            raise
    elif GL10_GL_UNSIGNED_SHORT_5_6_5Failed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_UNSIGNED_SHORT_5_6_5Value

var GL10_GL_VENDORValue: int32
var GL10_GL_VENDORSet = false
var GL10_GL_VENDORFailed = false
proc GL_VENDOR*(t: typedesc[GL10]): int32 =
    if not GL10_GL_VENDORSet:
        GL10_GL_VENDORSet = true
        try:
            GL10_GL_VENDORValue = 7936
        except JException:
            GL10_GL_VENDORFailed = true
            raise
    elif GL10_GL_VENDORFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_VENDORValue

var GL10_GL_VERSIONValue: int32
var GL10_GL_VERSIONSet = false
var GL10_GL_VERSIONFailed = false
proc GL_VERSION*(t: typedesc[GL10]): int32 =
    if not GL10_GL_VERSIONSet:
        GL10_GL_VERSIONSet = true
        try:
            GL10_GL_VERSIONValue = 7938
        except JException:
            GL10_GL_VERSIONFailed = true
            raise
    elif GL10_GL_VERSIONFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_VERSIONValue

var GL10_GL_VERTEX_ARRAYValue: int32
var GL10_GL_VERTEX_ARRAYSet = false
var GL10_GL_VERTEX_ARRAYFailed = false
proc GL_VERTEX_ARRAY*(t: typedesc[GL10]): int32 =
    if not GL10_GL_VERTEX_ARRAYSet:
        GL10_GL_VERTEX_ARRAYSet = true
        try:
            GL10_GL_VERTEX_ARRAYValue = 32884
        except JException:
            GL10_GL_VERTEX_ARRAYFailed = true
            raise
    elif GL10_GL_VERTEX_ARRAYFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_VERTEX_ARRAYValue

var GL10_GL_XORValue: int32
var GL10_GL_XORSet = false
var GL10_GL_XORFailed = false
proc GL_XOR*(t: typedesc[GL10]): int32 =
    if not GL10_GL_XORSet:
        GL10_GL_XORSet = true
        try:
            GL10_GL_XORValue = 5382
        except JException:
            GL10_GL_XORFailed = true
            raise
    elif GL10_GL_XORFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_XORValue

var GL10_GL_ZEROValue: int32
var GL10_GL_ZEROSet = false
var GL10_GL_ZEROFailed = false
proc GL_ZERO*(t: typedesc[GL10]): int32 =
    if not GL10_GL_ZEROSet:
        GL10_GL_ZEROSet = true
        try:
            GL10_GL_ZEROValue = 0
        except JException:
            GL10_GL_ZEROFailed = true
            raise
    elif GL10_GL_ZEROFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class GL10")
    GL10_GL_ZEROValue



method glActiveTexture*(this: GL10, texture: int32) {.base.} =
        raise newJException("AbstractMethodError", "glActiveTexture")

method glAlphaFunc*(this: GL10, `func`: int32, `ref`: float32) {.base.} =
        raise newJException("AbstractMethodError", "glAlphaFunc")

method glBindTexture*(this: GL10, target: int32, texture: int32) {.base.} =
        raise newJException("AbstractMethodError", "glBindTexture")

method glBlendFunc*(this: GL10, sfactor: int32, dfactor: int32) {.base.} =
        raise newJException("AbstractMethodError", "glBlendFunc")

method glClear*(this: GL10, mask: int32) {.base.} =
        raise newJException("AbstractMethodError", "glClear")

method glClearColor*(this: GL10, red: float32, green: float32, blue: float32, alpha: float32) {.base.} =
        raise newJException("AbstractMethodError", "glClearColor")

method glClearDepthf*(this: GL10, depth: float32) {.base.} =
        raise newJException("AbstractMethodError", "glClearDepthf")

method glClearStencil*(this: GL10, s: int32) {.base.} =
        raise newJException("AbstractMethodError", "glClearStencil")

method glClientActiveTexture*(this: GL10, texture: int32) {.base.} =
        raise newJException("AbstractMethodError", "glClientActiveTexture")

method glColor4f*(this: GL10, red: float32, green: float32, blue: float32, alpha: float32) {.base.} =
        raise newJException("AbstractMethodError", "glColor4f")

method glColorMask*(this: GL10, red: bool, green: bool, blue: bool, alpha: bool) {.base.} =
        raise newJException("AbstractMethodError", "glColorMask")

method glColorPointer*(this: GL10, size: int32, `type`: int32, stride: int32, pointer: Buffer) {.base.} =
        raise newJException("AbstractMethodError", "glColorPointer")

method glCompressedTexImage2D*(this: GL10, target: int32, level: int32, internalformat: int32, width: int32, height: int32, border: int32, imageSize: int32, data: Buffer) {.base.} =
        raise newJException("AbstractMethodError", "glCompressedTexImage2D")

method glCompressedTexSubImage2D*(this: GL10, target: int32, level: int32, xoffset: int32, yoffset: int32, width: int32, height: int32, format: int32, imageSize: int32, data: Buffer) {.base.} =
        raise newJException("AbstractMethodError", "glCompressedTexSubImage2D")

method glCopyTexImage2D*(this: GL10, target: int32, level: int32, internalformat: int32, x: int32, y: int32, width: int32, height: int32, border: int32) {.base.} =
        raise newJException("AbstractMethodError", "glCopyTexImage2D")

method glCopyTexSubImage2D*(this: GL10, target: int32, level: int32, xoffset: int32, yoffset: int32, x: int32, y: int32, width: int32, height: int32) {.base.} =
        raise newJException("AbstractMethodError", "glCopyTexSubImage2D")

method glCullFace*(this: GL10, mode: int32) {.base.} =
        raise newJException("AbstractMethodError", "glCullFace")

method glDeleteTextures*(this: GL10, n: int32, textures: JArray[int32], offset: int32) {.base.} =
        raise newJException("AbstractMethodError", "glDeleteTextures")

method glDeleteTextures*(this: GL10, n: int32, textures: IntBuffer) {.base.} =
        raise newJException("AbstractMethodError", "glDeleteTextures")

method glDepthFunc*(this: GL10, `func`: int32) {.base.} =
        raise newJException("AbstractMethodError", "glDepthFunc")

method glDepthMask*(this: GL10, flag: bool) {.base.} =
        raise newJException("AbstractMethodError", "glDepthMask")

method glDepthRangef*(this: GL10, zNear: float32, zFar: float32) {.base.} =
        raise newJException("AbstractMethodError", "glDepthRangef")

method glDisable*(this: GL10, cap: int32) {.base.} =
        raise newJException("AbstractMethodError", "glDisable")

method glDisableClientState*(this: GL10, array: int32) {.base.} =
        raise newJException("AbstractMethodError", "glDisableClientState")

method glDrawArrays*(this: GL10, mode: int32, first: int32, count: int32) {.base.} =
        raise newJException("AbstractMethodError", "glDrawArrays")

method glDrawElements*(this: GL10, mode: int32, count: int32, `type`: int32, indices: Buffer) {.base.} =
        raise newJException("AbstractMethodError", "glDrawElements")

method glEnable*(this: GL10, cap: int32) {.base.} =
        raise newJException("AbstractMethodError", "glEnable")

method glEnableClientState*(this: GL10, array: int32) {.base.} =
        raise newJException("AbstractMethodError", "glEnableClientState")

method glFinish*(this: GL10) {.base.} =
        raise newJException("AbstractMethodError", "glFinish")

method glFlush*(this: GL10) {.base.} =
        raise newJException("AbstractMethodError", "glFlush")

method glFogf*(this: GL10, pname: int32, param: float32) {.base.} =
        raise newJException("AbstractMethodError", "glFogf")

method glFogfv*(this: GL10, pname: int32, params: JArray[float32], offset: int32) {.base.} =
        raise newJException("AbstractMethodError", "glFogfv")

method glFogfv*(this: GL10, pname: int32, params: FloatBuffer) {.base.} =
        raise newJException("AbstractMethodError", "glFogfv")

method glFrontFace*(this: GL10, mode: int32) {.base.} =
        raise newJException("AbstractMethodError", "glFrontFace")

method glFrustumf*(this: GL10, left: float32, right: float32, bottom: float32, top: float32, zNear: float32, zFar: float32) {.base.} =
        raise newJException("AbstractMethodError", "glFrustumf")

method glGenTextures*(this: GL10, n: int32, textures: JArray[int32], offset: int32) {.base.} =
        raise newJException("AbstractMethodError", "glGenTextures")

method glGenTextures*(this: GL10, n: int32, textures: IntBuffer) {.base.} =
        raise newJException("AbstractMethodError", "glGenTextures")

method glGetError*(this: GL10): int32 {.base, discardable.} =
        raise newJException("AbstractMethodError", "glGetError")

method glGetIntegerv*(this: GL10, pname: int32, params: JArray[int32], offset: int32) {.base.} =
        raise newJException("AbstractMethodError", "glGetIntegerv")

method glGetIntegerv*(this: GL10, pname: int32, params: IntBuffer) {.base.} =
        raise newJException("AbstractMethodError", "glGetIntegerv")

method glGetString*(this: GL10, name: int32): string {.base, discardable.} =
        raise newJException("AbstractMethodError", "glGetString")

method glHint*(this: GL10, target: int32, mode: int32) {.base.} =
        raise newJException("AbstractMethodError", "glHint")

method glLightModelf*(this: GL10, pname: int32, param: float32) {.base.} =
        raise newJException("AbstractMethodError", "glLightModelf")

method glLightModelfv*(this: GL10, pname: int32, params: JArray[float32], offset: int32) {.base.} =
        raise newJException("AbstractMethodError", "glLightModelfv")

method glLightModelfv*(this: GL10, pname: int32, params: FloatBuffer) {.base.} =
        raise newJException("AbstractMethodError", "glLightModelfv")

method glLightf*(this: GL10, light: int32, pname: int32, param: float32) {.base.} =
        raise newJException("AbstractMethodError", "glLightf")

method glLightfv*(this: GL10, light: int32, pname: int32, params: JArray[float32], offset: int32) {.base.} =
        raise newJException("AbstractMethodError", "glLightfv")

method glLightfv*(this: GL10, light: int32, pname: int32, params: FloatBuffer) {.base.} =
        raise newJException("AbstractMethodError", "glLightfv")

method glLineWidth*(this: GL10, width: float32) {.base.} =
        raise newJException("AbstractMethodError", "glLineWidth")

method glLoadIdentity*(this: GL10) {.base.} =
        raise newJException("AbstractMethodError", "glLoadIdentity")

method glLoadMatrixf*(this: GL10, m: JArray[float32], offset: int32) {.base.} =
        raise newJException("AbstractMethodError", "glLoadMatrixf")

method glLoadMatrixf*(this: GL10, m: FloatBuffer) {.base.} =
        raise newJException("AbstractMethodError", "glLoadMatrixf")

method glLogicOp*(this: GL10, opcode: int32) {.base.} =
        raise newJException("AbstractMethodError", "glLogicOp")

method glMaterialf*(this: GL10, face: int32, pname: int32, param: float32) {.base.} =
        raise newJException("AbstractMethodError", "glMaterialf")

method glMaterialfv*(this: GL10, face: int32, pname: int32, params: JArray[float32], offset: int32) {.base.} =
        raise newJException("AbstractMethodError", "glMaterialfv")

method glMaterialfv*(this: GL10, face: int32, pname: int32, params: FloatBuffer) {.base.} =
        raise newJException("AbstractMethodError", "glMaterialfv")

method glMatrixMode*(this: GL10, mode: int32) {.base.} =
        raise newJException("AbstractMethodError", "glMatrixMode")

method glMultMatrixf*(this: GL10, m: JArray[float32], offset: int32) {.base.} =
        raise newJException("AbstractMethodError", "glMultMatrixf")

method glMultMatrixf*(this: GL10, m: FloatBuffer) {.base.} =
        raise newJException("AbstractMethodError", "glMultMatrixf")

method glMultiTexCoord4f*(this: GL10, target: int32, s: float32, jt: float32, r: float32, q: float32) {.base.} =
        raise newJException("AbstractMethodError", "glMultiTexCoord4f")

method glNormal3f*(this: GL10, nx: float32, ny: float32, nz: float32) {.base.} =
        raise newJException("AbstractMethodError", "glNormal3f")

method glNormalPointer*(this: GL10, `type`: int32, stride: int32, pointer: Buffer) {.base.} =
        raise newJException("AbstractMethodError", "glNormalPointer")

method glOrthof*(this: GL10, left: float32, right: float32, bottom: float32, top: float32, zNear: float32, zFar: float32) {.base.} =
        raise newJException("AbstractMethodError", "glOrthof")

method glPixelStorei*(this: GL10, pname: int32, param: int32) {.base.} =
        raise newJException("AbstractMethodError", "glPixelStorei")

method glPointSize*(this: GL10, size: float32) {.base.} =
        raise newJException("AbstractMethodError", "glPointSize")

method glPolygonOffset*(this: GL10, factor: float32, units: float32) {.base.} =
        raise newJException("AbstractMethodError", "glPolygonOffset")

method glPopMatrix*(this: GL10) {.base.} =
        raise newJException("AbstractMethodError", "glPopMatrix")

method glPushMatrix*(this: GL10) {.base.} =
        raise newJException("AbstractMethodError", "glPushMatrix")

method glReadPixels*(this: GL10, x: int32, y: int32, width: int32, height: int32, format: int32, `type`: int32, pixels: Buffer) {.base.} =
        raise newJException("AbstractMethodError", "glReadPixels")

method glRotatef*(this: GL10, angle: float32, x: float32, y: float32, z: float32) {.base.} =
        raise newJException("AbstractMethodError", "glRotatef")

method glRotatex*(this: GL10, angle: int32, x: int32, y: int32, z: int32) {.base.} =
        raise newJException("AbstractMethodError", "glRotatex")

method glSampleCoverage*(this: GL10, value: float32, invert: bool) {.base.} =
        raise newJException("AbstractMethodError", "glSampleCoverage")

method glScalef*(this: GL10, x: float32, y: float32, z: float32) {.base.} =
        raise newJException("AbstractMethodError", "glScalef")

method glScalex*(this: GL10, x: int32, y: int32, z: int32) {.base.} =
        raise newJException("AbstractMethodError", "glScalex")

method glScissor*(this: GL10, x: int32, y: int32, width: int32, height: int32) {.base.} =
        raise newJException("AbstractMethodError", "glScissor")

method glShadeModel*(this: GL10, mode: int32) {.base.} =
        raise newJException("AbstractMethodError", "glShadeModel")

method glStencilFunc*(this: GL10, `func`: int32, `ref`: int32, mask: int32) {.base.} =
        raise newJException("AbstractMethodError", "glStencilFunc")

method glStencilMask*(this: GL10, mask: int32) {.base.} =
        raise newJException("AbstractMethodError", "glStencilMask")

method glStencilOp*(this: GL10, fail: int32, zfail: int32, zpass: int32) {.base.} =
        raise newJException("AbstractMethodError", "glStencilOp")

method glTexCoordPointer*(this: GL10, size: int32, `type`: int32, stride: int32, pointer: Buffer) {.base.} =
        raise newJException("AbstractMethodError", "glTexCoordPointer")

method glTexEnvf*(this: GL10, target: int32, pname: int32, param: float32) {.base.} =
        raise newJException("AbstractMethodError", "glTexEnvf")

method glTexEnvfv*(this: GL10, target: int32, pname: int32, params: JArray[float32], offset: int32) {.base.} =
        raise newJException("AbstractMethodError", "glTexEnvfv")

method glTexEnvfv*(this: GL10, target: int32, pname: int32, params: FloatBuffer) {.base.} =
        raise newJException("AbstractMethodError", "glTexEnvfv")

method glTexImage2D*(this: GL10, target: int32, level: int32, internalformat: int32, width: int32, height: int32, border: int32, format: int32, `type`: int32, pixels: Buffer) {.base.} =
        raise newJException("AbstractMethodError", "glTexImage2D")

method glTexParameterf*(this: GL10, target: int32, pname: int32, param: float32) {.base.} =
        raise newJException("AbstractMethodError", "glTexParameterf")

method glTexParameteri*(this: GL10, target: int32, pname: int32, param: int32) {.base.} =
        raise newJException("AbstractMethodError", "glTexParameteri")

method glTexSubImage2D*(this: GL10, target: int32, level: int32, xoffset: int32, yoffset: int32, width: int32, height: int32, format: int32, `type`: int32, pixels: Buffer) {.base.} =
        raise newJException("AbstractMethodError", "glTexSubImage2D")

method glTranslatef*(this: GL10, x: float32, y: float32, z: float32) {.base.} =
        raise newJException("AbstractMethodError", "glTranslatef")

method glVertexPointer*(this: GL10, size: int32, `type`: int32, stride: int32, pointer: Buffer) {.base.} =
        raise newJException("AbstractMethodError", "glVertexPointer")

method glViewport*(this: GL10, x: int32, y: int32, width: int32, height: int32) {.base.} =
        raise newJException("AbstractMethodError", "glViewport")

method glBegin*(this: GL10, i: int32) {.base.} =
        raise newJException("AbstractMethodError", "glBegin")

method glEnd*(this: GL10) {.base.} =
        raise newJException("AbstractMethodError", "glEnd")

method glVertex3f*(this: GL10, f: float32, f2: float32, f3: float32) {.base.} =
        raise newJException("AbstractMethodError", "glVertex3f")

method glPolygonMode*(this: GL10, i: int32, i1: int32) {.base.} =
        raise newJException("AbstractMethodError", "glPolygonMode")

