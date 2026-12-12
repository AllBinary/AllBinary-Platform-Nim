# Generated Code Do Not Modify

{.warning[UnusedImport]: off.}
import allbinary_java

type
    BooleanTest* = ref object of JObject

proc newBooleanTest*(): BooleanTest



proc initBooleanTest*(this: BooleanTest) =
    discard

proc newBooleanTest*(): BooleanTest =
    result = jnewNamed(BooleanTest(), "BooleanTest")
    initBooleanTest(result)

