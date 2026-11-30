.class final Lorg/mozilla/javascript/NativeString;
.super Lorg/mozilla/javascript/IdScriptableObject;
.source "NativeString.java"


# static fields
.field private static final ConstructorId_charAt:I = -0x5

.field private static final ConstructorId_charCodeAt:I = -0x6

.field private static final ConstructorId_concat:I = -0xe

.field private static final ConstructorId_equalsIgnoreCase:I = -0x1e

.field private static final ConstructorId_fromCharCode:I = -0x1

.field private static final ConstructorId_fromCodePoint:I = -0x2

.field private static final ConstructorId_indexOf:I = -0x7

.field private static final ConstructorId_lastIndexOf:I = -0x8

.field private static final ConstructorId_localeCompare:I = -0x23

.field private static final ConstructorId_match:I = -0x1f

.field private static final ConstructorId_raw:I = -0x3

.field private static final ConstructorId_replace:I = -0x21

.field private static final ConstructorId_replaceAll:I = -0x22

.field private static final ConstructorId_search:I = -0x20

.field private static final ConstructorId_slice:I = -0xf

.field private static final ConstructorId_split:I = -0x9

.field private static final ConstructorId_substr:I = -0xd

.field private static final ConstructorId_substring:I = -0xa

.field private static final ConstructorId_toLocaleLowerCase:I = -0x24

.field private static final ConstructorId_toLowerCase:I = -0xb

.field private static final ConstructorId_toUpperCase:I = -0xc

.field private static final Id_anchor:I = 0x1c

.field private static final Id_at:I = 0x34

.field private static final Id_big:I = 0x15

.field private static final Id_blink:I = 0x16

.field private static final Id_bold:I = 0x10

.field private static final Id_charAt:I = 0x5

.field private static final Id_charCodeAt:I = 0x6

.field private static final Id_codePointAt:I = 0x2e

.field private static final Id_concat:I = 0xe

.field private static final Id_constructor:I = 0x1

.field private static final Id_endsWith:I = 0x2b

.field private static final Id_equals:I = 0x1d

.field private static final Id_equalsIgnoreCase:I = 0x1e

.field private static final Id_fixed:I = 0x12

.field private static final Id_fontcolor:I = 0x1a

.field private static final Id_fontsize:I = 0x19

.field private static final Id_includes:I = 0x29

.field private static final Id_indexOf:I = 0x7

.field private static final Id_isWellFormed:I = 0x35

.field private static final Id_italics:I = 0x11

.field private static final Id_lastIndexOf:I = 0x8

.field private static final Id_length:I = 0x1

.field private static final Id_link:I = 0x1b

.field private static final Id_localeCompare:I = 0x23

.field private static final Id_match:I = 0x1f

.field private static final Id_matchAll:I = 0x37

.field private static final Id_normalize:I = 0x2c

.field private static final Id_padEnd:I = 0x30

.field private static final Id_padStart:I = 0x2f

.field private static final Id_repeat:I = 0x2d

.field private static final Id_replace:I = 0x21

.field private static final Id_replaceAll:I = 0x22

.field private static final Id_search:I = 0x20

.field private static final Id_slice:I = 0xf

.field private static final Id_small:I = 0x14

.field private static final Id_split:I = 0x9

.field private static final Id_startsWith:I = 0x2a

.field private static final Id_strike:I = 0x13

.field private static final Id_sub:I = 0x18

.field private static final Id_substr:I = 0xd

.field private static final Id_substring:I = 0xa

.field private static final Id_sup:I = 0x17

.field private static final Id_toLocaleLowerCase:I = 0x24

.field private static final Id_toLocaleUpperCase:I = 0x25

.field private static final Id_toLowerCase:I = 0xb

.field private static final Id_toSource:I = 0x3

.field private static final Id_toString:I = 0x2

.field private static final Id_toUpperCase:I = 0xc

.field private static final Id_toWellFormed:I = 0x36

.field private static final Id_trim:I = 0x26

.field private static final Id_trimEnd:I = 0x33

.field private static final Id_trimLeft:I = 0x27

.field private static final Id_trimRight:I = 0x28

.field private static final Id_trimStart:I = 0x32

.field private static final Id_valueOf:I = 0x4

.field private static final MAX_INSTANCE_ID:I = 0x1

.field private static final MAX_PROTOTYPE_ID:I = 0x37

.field private static final STRING_TAG:Ljava/lang/Object;

.field private static final SymbolId_iterator:I = 0x31

.field private static final serialVersionUID:J = 0xcc57334977d230fL


# instance fields
.field private string:Ljava/lang/CharSequence;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 34
    const-string v0, "String"

    sput-object v0, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    return-void
.end method

.method constructor <init>(Ljava/lang/CharSequence;)V
    .locals 0
    .param p1, "s"    # Ljava/lang/CharSequence;

    .line 41
    invoke-direct {p0}, Lorg/mozilla/javascript/IdScriptableObject;-><init>()V

    .line 42
    iput-object p1, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    .line 43
    return-void
.end method

.method private defaultIndexPropertyDescriptor(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;
    .locals 5
    .param p1, "value"    # Ljava/lang/Object;

    .line 1033
    invoke-virtual {p0}, Lorg/mozilla/javascript/NativeString;->getParentScope()Lorg/mozilla/javascript/Scriptable;

    move-result-object v0

    .line 1034
    .local v0, "scope":Lorg/mozilla/javascript/Scriptable;
    if-nez v0, :cond_0

    move-object v0, p0

    .line 1035
    :cond_0
    new-instance v1, Lorg/mozilla/javascript/NativeObject;

    invoke-direct {v1}, Lorg/mozilla/javascript/NativeObject;-><init>()V

    .line 1036
    .local v1, "desc":Lorg/mozilla/javascript/ScriptableObject;
    sget-object v2, Lorg/mozilla/javascript/TopLevel$Builtins;->Object:Lorg/mozilla/javascript/TopLevel$Builtins;

    invoke-static {v1, v0, v2}, Lorg/mozilla/javascript/ScriptRuntime;->setBuiltinProtoAndParent(Lorg/mozilla/javascript/ScriptableObject;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/TopLevel$Builtins;)V

    .line 1037
    const-string/jumbo v2, "value"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, p1, v3}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 1038
    const-string/jumbo v2, "writable"

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2, v4, v3}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 1039
    const-string v2, "enumerable"

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2, v4, v3}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 1040
    const-string v2, "configurable"

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2, v4, v3}, Lorg/mozilla/javascript/ScriptableObject;->defineProperty(Ljava/lang/String;Ljava/lang/Object;I)V

    .line 1041
    return-object v1
.end method

.method static init(Lorg/mozilla/javascript/Scriptable;Z)V
    .locals 2
    .param p0, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "sealed"    # Z

    .line 37
    new-instance v0, Lorg/mozilla/javascript/NativeString;

    const-string v1, ""

    invoke-direct {v0, v1}, Lorg/mozilla/javascript/NativeString;-><init>(Ljava/lang/CharSequence;)V

    .line 38
    .local v0, "obj":Lorg/mozilla/javascript/NativeString;
    const/16 v1, 0x37

    invoke-virtual {v0, v1, p0, p1}, Lorg/mozilla/javascript/NativeString;->exportAsJSClass(ILorg/mozilla/javascript/Scriptable;Z)Lorg/mozilla/javascript/IdFunctionObject;

    .line 39
    return-void
.end method

.method private static js_concat(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .locals 6
    .param p0, "target"    # Ljava/lang/String;
    .param p1, "args"    # [Ljava/lang/Object;

    .line 1172
    array-length v0, p1

    .line 1173
    .local v0, "N":I
    if-nez v0, :cond_0

    .line 1174
    return-object p0

    .line 1175
    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 1176
    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 1177
    .local v1, "arg":Ljava/lang/String;
    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 1182
    .end local v1    # "arg":Ljava/lang/String;
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    .line 1183
    .local v1, "size":I
    new-array v2, v0, [Ljava/lang/String;

    .line 1184
    .local v2, "argsAsStrings":[Ljava/lang/String;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    if-eq v3, v0, :cond_2

    .line 1185
    aget-object v4, p1, v3

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 1186
    .local v4, "s":Ljava/lang/String;
    aput-object v4, v2, v3

    .line 1187
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    add-int/2addr v1, v5

    .line 1184
    .end local v4    # "s":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1190
    .end local v3    # "i":I
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1191
    .local v3, "result":Ljava/lang/StringBuilder;
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1192
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1
    if-eq v4, v0, :cond_3

    .line 1193
    aget-object v5, v2, v4

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1192
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 1195
    .end local v4    # "i":I
    :cond_3
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    return-object v4
.end method

.method private static js_indexOf(ILjava/lang/String;[Ljava/lang/Object;)I
    .locals 10
    .param p0, "methodId"    # I
    .param p1, "target"    # Ljava/lang/String;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 1050
    const/4 v0, 0x0

    invoke-static {p2, v0}, Lorg/mozilla/javascript/ScriptRuntime;->toString([Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v1

    .line 1051
    .local v1, "searchStr":Ljava/lang/String;
    const/4 v2, 0x1

    invoke-static {p2, v2}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger([Ljava/lang/Object;I)D

    move-result-wide v3

    .line 1053
    .local v3, "position":D
    const/16 v5, 0x2b

    const/16 v6, 0x2a

    if-eq p0, v6, :cond_1

    if-eq p0, v5, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_1

    .line 1054
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    int-to-double v5, v0

    cmpl-double v0, v3, v5

    if-lez v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    goto :goto_0

    :cond_0
    double-to-int v0, v3

    :goto_0
    return v0

    .line 1057
    :cond_1
    const/4 v7, -0x1

    if-eq p0, v6, :cond_2

    if-eq p0, v5, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    int-to-double v8, v8

    cmpl-double v8, v3, v8

    if-lez v8, :cond_2

    .line 1058
    return v7

    .line 1061
    :cond_2
    const-wide/16 v8, 0x0

    cmpg-double v8, v3, v8

    if-gez v8, :cond_3

    const-wide/16 v3, 0x0

    goto :goto_1

    .line 1062
    :cond_3
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    int-to-double v8, v8

    cmpl-double v8, v3, v8

    if-lez v8, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    int-to-double v3, v8

    goto :goto_1

    .line 1063
    :cond_4
    if-ne p0, v5, :cond_6

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    move-result v8

    if-nez v8, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    int-to-double v8, v8

    cmpl-double v8, v3, v8

    if-lez v8, :cond_6

    .line 1064
    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v8

    int-to-double v3, v8

    .line 1066
    :cond_6
    :goto_1
    if-ne v5, p0, :cond_a

    .line 1067
    array-length v5, p2

    if-eqz v5, :cond_7

    array-length v5, p2

    if-eq v5, v2, :cond_7

    array-length v5, p2

    const/4 v6, 0x2

    if-ne v5, v6, :cond_8

    aget-object v2, p2, v2

    sget-object v5, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v2, v5, :cond_8

    .line 1070
    :cond_7
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    int-to-double v3, v2

    .line 1071
    :cond_8
    double-to-int v2, v3

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_9

    goto :goto_2

    :cond_9
    move v0, v7

    :goto_2
    return v0

    .line 1073
    :cond_a
    if-ne p0, v6, :cond_c

    .line 1074
    double-to-int v2, v3

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_b

    goto :goto_3

    :cond_b
    move v0, v7

    goto :goto_3

    .line 1075
    :cond_c
    double-to-int v0, v3

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    .line 1073
    :goto_3
    return v0
.end method

.method private static js_lastIndexOf(Ljava/lang/String;[Ljava/lang/Object;)I
    .locals 5
    .param p0, "target"    # Ljava/lang/String;
    .param p1, "args"    # [Ljava/lang/Object;

    .line 1084
    const/4 v0, 0x0

    invoke-static {p1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->toString([Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v0

    .line 1085
    .local v0, "search":Ljava/lang/String;
    const/4 v1, 0x1

    invoke-static {p1, v1}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber([Ljava/lang/Object;I)D

    move-result-wide v1

    .line 1087
    .local v1, "end":D
    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    int-to-double v3, v3

    cmpl-double v3, v1, v3

    if-lez v3, :cond_0

    goto :goto_0

    .line 1088
    :cond_0
    const-wide/16 v3, 0x0

    cmpg-double v3, v1, v3

    if-gez v3, :cond_2

    const-wide/16 v1, 0x0

    goto :goto_1

    .line 1087
    :cond_1
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    int-to-double v1, v3

    .line 1090
    :cond_2
    :goto_1
    double-to-int v3, v1

    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;I)I

    move-result v3

    return v3
.end method

.method private static js_pad(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;[Ljava/lang/Object;Z)Ljava/lang/String;
    .locals 8
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "atStart"    # Z

    .line 1265
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1266
    .local v0, "pad":Ljava/lang/String;
    const/4 v1, 0x0

    invoke-static {p3, v1}, Lorg/mozilla/javascript/ScriptRuntime;->toLength([Ljava/lang/Object;I)J

    move-result-wide v2

    .line 1267
    .local v2, "intMaxLength":J
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    int-to-long v4, v4

    cmp-long v4, v2, v4

    if-gtz v4, :cond_0

    .line 1268
    return-object v0

    .line 1271
    :cond_0
    const-string v4, " "

    .line 1272
    .local v4, "filler":Ljava/lang/String;
    array-length v5, p3

    const/4 v6, 0x2

    if-lt v5, v6, :cond_1

    const/4 v5, 0x1

    aget-object v6, p3, v5

    invoke-static {v6}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    .line 1273
    aget-object v6, p3, v5

    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 1274
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v6, v5, :cond_1

    .line 1275
    return-object v0

    .line 1280
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    int-to-long v5, v5

    sub-long v5, v2, v5

    long-to-int v5, v5

    .line 1281
    .local v5, "fillLen":I
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 1283
    .local v6, "concat":Ljava/lang/StringBuilder;
    :cond_2
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1284
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-lt v7, v5, :cond_2

    .line 1285
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1287
    if-eqz p4, :cond_3

    .line 1288
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 1291
    :cond_3
    invoke-virtual {v6, v1, v0}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private static js_raw(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/CharSequence;
    .locals 12
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 1311
    array-length v0, p2

    if-lez v0, :cond_0

    const/4 v0, 0x0

    aget-object v0, p2, v0

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 1312
    .local v0, "arg0":Ljava/lang/Object;
    :goto_0
    invoke-static {p0, p1, v0}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    .line 1314
    .local v1, "cooked":Lorg/mozilla/javascript/Scriptable;
    const-string/jumbo v2, "raw"

    invoke-static {v1, v2, p0}, Lorg/mozilla/javascript/ScriptRuntime;->getObjectProp(Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;Lorg/mozilla/javascript/Context;)Ljava/lang/Object;

    move-result-object v2

    .line 1315
    .local v2, "rawValue":Ljava/lang/Object;
    invoke-static {p0, p1, v2}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v3

    .line 1317
    .local v3, "raw":Lorg/mozilla/javascript/Scriptable;
    invoke-static {p0, v3}, Lorg/mozilla/javascript/NativeArray;->getLengthProperty(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)J

    move-result-wide v4

    .line 1318
    .local v4, "rawLength":J
    const-wide/32 v6, 0x7fffffff

    cmp-long v6, v4, v6

    if-gtz v6, :cond_4

    .line 1321
    long-to-int v6, v4

    .line 1322
    .local v6, "literalSegments":I
    if-gtz v6, :cond_1

    const-string v7, ""

    return-object v7

    .line 1324
    :cond_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 1325
    .local v7, "elements":Ljava/lang/StringBuilder;
    const/4 v8, 0x0

    .line 1329
    .local v8, "nextIndex":I
    :goto_1
    invoke-static {v3, v8, p0}, Lorg/mozilla/javascript/ScriptRuntime;->getObjectIndex(Lorg/mozilla/javascript/Scriptable;ILorg/mozilla/javascript/Context;)Ljava/lang/Object;

    move-result-object v9

    .line 1330
    .local v9, "next":Ljava/lang/Object;
    invoke-static {v9}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    .line 1331
    .local v10, "nextSeg":Ljava/lang/String;
    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1332
    add-int/lit8 v8, v8, 0x1

    .line 1333
    if-ne v8, v6, :cond_2

    .line 1334
    nop

    .line 1343
    .end local v9    # "next":Ljava/lang/Object;
    .end local v10    # "nextSeg":Ljava/lang/String;
    return-object v7

    .line 1337
    .restart local v9    # "next":Ljava/lang/Object;
    .restart local v10    # "nextSeg":Ljava/lang/String;
    :cond_2
    array-length v11, p2

    if-le v11, v8, :cond_3

    .line 1338
    aget-object v9, p2, v8

    .line 1339
    invoke-static {v9}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    .line 1340
    .local v11, "nextSub":Ljava/lang/String;
    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1342
    .end local v9    # "next":Ljava/lang/Object;
    .end local v10    # "nextSeg":Ljava/lang/String;
    .end local v11    # "nextSub":Ljava/lang/String;
    :cond_3
    goto :goto_1

    .line 1319
    .end local v6    # "literalSegments":I
    .end local v7    # "elements":Ljava/lang/StringBuilder;
    .end local v8    # "nextIndex":I
    :cond_4
    const-string/jumbo v6, "raw.length > 2147483647"

    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v6

    throw v6
.end method

.method private static js_repeat(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;[Ljava/lang/Object;)Ljava/lang/String;
    .locals 11
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p3, "args"    # [Ljava/lang/Object;

    .line 1226
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1227
    .local v0, "str":Ljava/lang/String;
    const/4 v1, 0x0

    invoke-static {p3, v1}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger([Ljava/lang/Object;I)D

    move-result-wide v2

    .line 1229
    .local v2, "cnt":D
    const-wide/16 v4, 0x0

    cmpg-double v6, v2, v4

    if-ltz v6, :cond_5

    const-wide/high16 v6, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    cmpl-double v6, v2, v6

    if-eqz v6, :cond_5

    .line 1233
    cmpl-double v4, v2, v4

    if-eqz v4, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_0

    goto :goto_1

    .line 1237
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    int-to-long v4, v4

    double-to-long v6, v2

    mul-long/2addr v4, v6

    .line 1239
    .local v4, "size":J
    const-wide v6, 0x41dfffffffc00000L    # 2.147483647E9

    cmpl-double v6, v2, v6

    if-gtz v6, :cond_3

    const-wide/32 v6, 0x7fffffff

    cmp-long v6, v4, v6

    if-gtz v6, :cond_3

    .line 1243
    new-instance v6, Ljava/lang/StringBuilder;

    long-to-int v7, v4

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1244
    .local v6, "retval":Ljava/lang/StringBuilder;
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1246
    const/4 v7, 0x1

    .line 1247
    .local v7, "i":I
    double-to-int v8, v2

    .line 1248
    .local v8, "icnt":I
    :goto_0
    div-int/lit8 v9, v8, 0x2

    if-gt v7, v9, :cond_1

    .line 1249
    invoke-virtual {v6, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 1250
    mul-int/lit8 v7, v7, 0x2

    goto :goto_0

    .line 1252
    :cond_1
    if-ge v7, v8, :cond_2

    .line 1253
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v9

    sub-int v10, v8, v7

    mul-int/2addr v9, v10

    invoke-virtual {v6, v1, v9}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1256
    :cond_2
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 1240
    .end local v6    # "retval":Ljava/lang/StringBuilder;
    .end local v7    # "i":I
    .end local v8    # "icnt":I
    :cond_3
    const-string v1, "Invalid size or count value"

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1

    .line 1234
    .end local v4    # "size":J
    :cond_4
    :goto_1
    const-string v1, ""

    return-object v1

    .line 1230
    :cond_5
    const-string v1, "Invalid count value"

    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v1

    throw v1
.end method

.method private static js_slice(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/CharSequence;
    .locals 10
    .param p0, "target"    # Ljava/lang/CharSequence;
    .param p1, "args"    # [Ljava/lang/Object;

    .line 1199
    array-length v0, p1

    const-wide/16 v1, 0x0

    const/4 v3, 0x1

    if-ge v0, v3, :cond_0

    move-wide v4, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    aget-object v0, p1, v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v4

    .line 1201
    .local v4, "begin":D
    :goto_0
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 1202
    .local v0, "length":I
    cmpg-double v6, v4, v1

    if-gez v6, :cond_1

    .line 1203
    int-to-double v6, v0

    add-double/2addr v4, v6

    .line 1204
    cmpg-double v6, v4, v1

    if-gez v6, :cond_2

    const-wide/16 v4, 0x0

    goto :goto_1

    .line 1205
    :cond_1
    int-to-double v6, v0

    cmpl-double v6, v4, v6

    if-lez v6, :cond_2

    .line 1206
    int-to-double v4, v0

    .line 1209
    :cond_2
    :goto_1
    array-length v6, p1

    const/4 v7, 0x2

    if-lt v6, v7, :cond_6

    aget-object v6, p1, v3

    sget-object v7, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v6, v7, :cond_3

    goto :goto_3

    .line 1212
    :cond_3
    aget-object v3, p1, v3

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v6

    .line 1213
    .local v6, "end":D
    cmpg-double v3, v6, v1

    if-gez v3, :cond_4

    .line 1214
    int-to-double v8, v0

    add-double/2addr v6, v8

    .line 1215
    cmpg-double v1, v6, v1

    if-gez v1, :cond_5

    const-wide/16 v6, 0x0

    goto :goto_2

    .line 1216
    :cond_4
    int-to-double v1, v0

    cmpl-double v1, v6, v1

    if-lez v1, :cond_5

    .line 1217
    int-to-double v6, v0

    .line 1219
    :cond_5
    :goto_2
    cmpg-double v1, v6, v4

    if-gez v1, :cond_7

    move-wide v6, v4

    goto :goto_4

    .line 1210
    .end local v6    # "end":D
    :cond_6
    :goto_3
    int-to-double v6, v0

    .line 1221
    .restart local v6    # "end":D
    :cond_7
    :goto_4
    double-to-int v1, v4

    double-to-int v2, v6

    invoke-interface {p0, v1, v2}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v1

    return-object v1
.end method

.method private static js_substr(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/CharSequence;
    .locals 9
    .param p0, "target"    # Ljava/lang/CharSequence;
    .param p1, "args"    # [Ljava/lang/Object;

    .line 1134
    array-length v0, p1

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    .line 1135
    return-object p0

    .line 1138
    :cond_0
    const/4 v0, 0x0

    aget-object v0, p1, v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v2

    .line 1140
    .local v2, "begin":D
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 1142
    .local v0, "length":I
    const-wide/16 v4, 0x0

    cmpg-double v6, v2, v4

    if-gez v6, :cond_1

    .line 1143
    int-to-double v6, v0

    add-double/2addr v2, v6

    .line 1144
    cmpg-double v6, v2, v4

    if-gez v6, :cond_2

    const-wide/16 v2, 0x0

    goto :goto_0

    .line 1145
    :cond_1
    int-to-double v6, v0

    cmpl-double v6, v2, v6

    if-lez v6, :cond_2

    .line 1146
    int-to-double v2, v0

    .line 1149
    :cond_2
    :goto_0
    int-to-double v6, v0

    .line 1150
    .local v6, "end":D
    array-length v8, p1

    if-le v8, v1, :cond_4

    .line 1151
    aget-object v1, p1, v1

    .line 1153
    .local v1, "lengthArg":Ljava/lang/Object;
    invoke-static {v1}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    .line 1154
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v6

    .line 1155
    cmpg-double v4, v6, v4

    if-gez v4, :cond_3

    .line 1156
    const-wide/16 v6, 0x0

    .line 1158
    :cond_3
    add-double/2addr v6, v2

    .line 1159
    int-to-double v4, v0

    cmpl-double v4, v6, v4

    if-lez v4, :cond_4

    .line 1160
    int-to-double v6, v0

    .line 1165
    .end local v1    # "lengthArg":Ljava/lang/Object;
    :cond_4
    double-to-int v1, v2

    double-to-int v4, v6

    invoke-interface {p0, v1, v4}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v1

    return-object v1
.end method

.method private static js_substring(Lorg/mozilla/javascript/Context;Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/CharSequence;
    .locals 8
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "target"    # Ljava/lang/CharSequence;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 1097
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    .line 1098
    .local v0, "length":I
    const/4 v1, 0x0

    invoke-static {p2, v1}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger([Ljava/lang/Object;I)D

    move-result-wide v1

    .line 1101
    .local v1, "start":D
    const-wide/16 v3, 0x0

    cmpg-double v5, v1, v3

    if-gez v5, :cond_0

    const-wide/16 v1, 0x0

    goto :goto_0

    .line 1102
    :cond_0
    int-to-double v5, v0

    cmpl-double v5, v1, v5

    if-lez v5, :cond_1

    int-to-double v1, v0

    .line 1104
    :cond_1
    :goto_0
    array-length v5, p2

    const/4 v6, 0x1

    if-le v5, v6, :cond_6

    aget-object v5, p2, v6

    sget-object v7, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    if-ne v5, v7, :cond_2

    goto :goto_2

    .line 1107
    :cond_2
    aget-object v5, p2, v6

    invoke-static {v5}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v5

    .line 1108
    .local v5, "end":D
    cmpg-double v3, v5, v3

    if-gez v3, :cond_3

    const-wide/16 v5, 0x0

    goto :goto_1

    .line 1109
    :cond_3
    int-to-double v3, v0

    cmpl-double v3, v5, v3

    if-lez v3, :cond_4

    int-to-double v5, v0

    .line 1112
    :cond_4
    :goto_1
    cmpg-double v3, v5, v1

    if-gez v3, :cond_7

    .line 1113
    invoke-virtual {p0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v3

    const/16 v4, 0x78

    if-eq v3, v4, :cond_5

    .line 1114
    move-wide v3, v1

    .line 1115
    .local v3, "temp":D
    move-wide v1, v5

    .line 1116
    move-wide v5, v3

    .line 1117
    .end local v3    # "temp":D
    goto :goto_3

    .line 1119
    :cond_5
    move-wide v5, v1

    goto :goto_3

    .line 1105
    .end local v5    # "end":D
    :cond_6
    :goto_2
    int-to-double v5, v0

    .line 1123
    .restart local v5    # "end":D
    :cond_7
    :goto_3
    double-to-int v3, v1

    double-to-int v4, v5

    invoke-interface {p1, v3, v4}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v3

    return-object v3
.end method

.method private static realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/NativeString;
    .locals 1
    .param p0, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;

    .line 927
    const-class v0, Lorg/mozilla/javascript/NativeString;

    invoke-static {p0, v0, p1}, Lorg/mozilla/javascript/NativeString;->ensureType(Ljava/lang/Object;Ljava/lang/Class;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/mozilla/javascript/NativeString;

    return-object v0
.end method

.method private static tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .locals 5
    .param p0, "cx"    # Lorg/mozilla/javascript/Context;
    .param p1, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p2, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p3, "tag"    # Ljava/lang/String;
    .param p4, "attribute"    # Ljava/lang/String;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 940
    invoke-static {p0, p1, p2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 941
    .local v0, "str":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 942
    .local v1, "result":Ljava/lang/StringBuilder;
    const/16 v2, 0x3c

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 944
    if-eqz p4, :cond_0

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    .line 945
    const/4 v2, 0x0

    invoke-static {p5, v2}, Lorg/mozilla/javascript/ScriptRuntime;->toString([Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v2

    .line 946
    .local v2, "attributeValue":Ljava/lang/String;
    const-string v3, "\""

    const-string v4, "&quot;"

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 947
    const/16 v3, 0x20

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "=\""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x22

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 949
    .end local v2    # "attributeValue":Ljava/lang/String;
    :cond_0
    const/16 v2, 0x3e

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "</"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 950
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method


# virtual methods
.method public execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16
    .param p1, "f"    # Lorg/mozilla/javascript/IdFunctionObject;
    .param p2, "cx"    # Lorg/mozilla/javascript/Context;
    .param p3, "scope"    # Lorg/mozilla/javascript/Scriptable;
    .param p4, "thisObj"    # Lorg/mozilla/javascript/Scriptable;
    .param p5, "args"    # [Ljava/lang/Object;

    .line 344
    move-object/from16 v2, p1

    move-object/from16 v0, p2

    move-object/from16 v5, p3

    sget-object v1, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    invoke-virtual {v2, v1}, Lorg/mozilla/javascript/IdFunctionObject;->hasTag(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 345
    invoke-super/range {p0 .. p5}, Lorg/mozilla/javascript/IdScriptableObject;->execIdCall(Lorg/mozilla/javascript/IdFunctionObject;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    .line 347
    :cond_0
    invoke-virtual {v2}, Lorg/mozilla/javascript/IdFunctionObject;->methodId()I

    move-result v1

    move-object/from16 v7, p5

    move v9, v1

    move-object/from16 v1, p4

    .line 350
    .end local p4    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .end local p5    # "args":[Ljava/lang/Object;
    .local v1, "thisObj":Lorg/mozilla/javascript/Scriptable;
    .local v7, "args":[Ljava/lang/Object;
    .local v9, "id":I
    :goto_0
    const/16 v3, 0x16

    const-wide/16 v10, 0x0

    const-string v4, ""

    const/4 v6, -0x1

    const/4 v8, 0x1

    const/4 v12, 0x0

    packed-switch v9, :pswitch_data_0

    .line 921
    :pswitch_0
    move-object v6, v5

    new-instance v3, Ljava/lang/IllegalArgumentException;

    .line 922
    invoke-virtual {v2}, Lorg/mozilla/javascript/IdFunctionObject;->getFunctionName()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "String.prototype has no method: "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 870
    :pswitch_1
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v3

    .line 871
    .local v3, "o":Ljava/lang/Object;
    array-length v6, v7

    if-lez v6, :cond_1

    aget-object v6, v7, v12

    goto :goto_1

    :cond_1
    sget-object v6, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 872
    .local v6, "regexp":Ljava/lang/Object;
    :goto_1
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->checkRegExpProxy(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/RegExpProxy;

    move-result-object v10

    .line 873
    .local v10, "regExpProxy":Lorg/mozilla/javascript/RegExpProxy;
    const-string v11, "g"

    if-eqz v6, :cond_6

    invoke-static {v6}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_6

    .line 874
    instance-of v13, v6, Lorg/mozilla/javascript/Scriptable;

    if-eqz v13, :cond_2

    move-object v13, v6

    check-cast v13, Lorg/mozilla/javascript/Scriptable;

    .line 876
    invoke-interface {v10, v13}, Lorg/mozilla/javascript/RegExpProxy;->isRegExp(Lorg/mozilla/javascript/Scriptable;)Z

    move-result v13

    if-eqz v13, :cond_2

    goto :goto_2

    :cond_2
    move v8, v12

    .line 877
    .local v8, "isRegExp":Z
    :goto_2
    if-eqz v8, :cond_4

    .line 878
    nop

    .line 879
    const-string v13, "flags"

    invoke-static {v6, v13, v0, v5}, Lorg/mozilla/javascript/ScriptRuntime;->getObjectProp(Ljava/lang/Object;Ljava/lang/String;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v13

    .line 880
    .local v13, "flags":Ljava/lang/Object;
    invoke-static {v0, v13, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    .line 881
    invoke-static {v13}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v14

    .line 882
    .local v14, "flagsStr":Ljava/lang/String;
    invoke-virtual {v14, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v15

    if-eqz v15, :cond_3

    goto :goto_3

    .line 883
    :cond_3
    const-string v4, "msg.str.match.all.no.global.flag"

    new-array v11, v12, [Ljava/lang/Object;

    invoke-static {v4, v11}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v4

    throw v4

    .line 888
    .end local v13    # "flags":Ljava/lang/Object;
    .end local v14    # "flagsStr":Ljava/lang/String;
    :cond_4
    :goto_3
    sget-object v12, Lorg/mozilla/javascript/SymbolKey;->MATCH_ALL:Lorg/mozilla/javascript/SymbolKey;

    .line 889
    invoke-static {v6, v12, v0, v5}, Lorg/mozilla/javascript/ScriptRuntime;->getObjectElem(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v12

    .line 892
    .local v12, "matcher":Ljava/lang/Object;
    if-eqz v12, :cond_6

    invoke-static {v12}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_6

    .line 893
    instance-of v4, v12, Lorg/mozilla/javascript/Callable;

    if-eqz v4, :cond_5

    .line 897
    move-object v4, v12

    check-cast v4, Lorg/mozilla/javascript/Callable;

    .line 901
    invoke-static {v5, v6}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v11

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v13

    .line 898
    invoke-interface {v4, v0, v5, v11, v13}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 897
    return-object v4

    .line 894
    :cond_5
    sget-object v4, Lorg/mozilla/javascript/SymbolKey;->MATCH_ALL:Lorg/mozilla/javascript/SymbolKey;

    .line 895
    invoke-virtual {v4}, Lorg/mozilla/javascript/SymbolKey;->getName()Ljava/lang/String;

    move-result-object v4

    .line 894
    invoke-static {v6, v12, v4}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v4

    throw v4

    .line 906
    .end local v8    # "isRegExp":Z
    .end local v12    # "matcher":Ljava/lang/Object;
    :cond_6
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    .line 908
    .local v8, "s":Ljava/lang/String;
    invoke-static {v6}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_7

    goto :goto_4

    :cond_7
    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 909
    .local v4, "regexpToString":Ljava/lang/String;
    :goto_4
    invoke-interface {v10, v0, v4, v11}, Lorg/mozilla/javascript/RegExpProxy;->compileRegExp(Lorg/mozilla/javascript/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    .line 910
    .local v11, "compiledRegExp":Ljava/lang/Object;
    invoke-interface {v10, v0, v5, v11}, Lorg/mozilla/javascript/RegExpProxy;->wrapRegExp(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v12

    .line 912
    .local v12, "rx":Lorg/mozilla/javascript/Scriptable;
    sget-object v13, Lorg/mozilla/javascript/SymbolKey;->MATCH_ALL:Lorg/mozilla/javascript/SymbolKey;

    .line 913
    invoke-static {v12, v13, v0, v5}, Lorg/mozilla/javascript/ScriptRuntime;->getObjectElem(Ljava/lang/Object;Ljava/lang/Object;Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v13

    .line 914
    .local v13, "method":Ljava/lang/Object;
    instance-of v14, v13, Lorg/mozilla/javascript/Callable;

    if-eqz v14, :cond_8

    .line 918
    move-object v14, v13

    check-cast v14, Lorg/mozilla/javascript/Callable;

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v15

    invoke-interface {v14, v0, v5, v12, v15}, Lorg/mozilla/javascript/Callable;->call(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    return-object v14

    .line 915
    :cond_8
    sget-object v14, Lorg/mozilla/javascript/SymbolKey;->MATCH_ALL:Lorg/mozilla/javascript/SymbolKey;

    .line 916
    invoke-virtual {v14}, Lorg/mozilla/javascript/SymbolKey;->getName()Ljava/lang/String;

    move-result-object v14

    .line 915
    invoke-static {v12, v13, v14}, Lorg/mozilla/javascript/ScriptRuntime;->notFunctionError(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/RuntimeException;

    move-result-object v14

    throw v14

    .line 816
    .end local v3    # "o":Ljava/lang/Object;
    .end local v4    # "regexpToString":Ljava/lang/String;
    .end local v6    # "regexp":Ljava/lang/Object;
    .end local v8    # "s":Ljava/lang/String;
    .end local v10    # "regExpProxy":Lorg/mozilla/javascript/RegExpProxy;
    .end local v11    # "compiledRegExp":Ljava/lang/Object;
    .end local v12    # "rx":Lorg/mozilla/javascript/Scriptable;
    .end local v13    # "method":Ljava/lang/Object;
    :pswitch_2
    nop

    .line 818
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v3

    .line 817
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toCharSequence(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v3

    .line 822
    .local v3, "str":Ljava/lang/CharSequence;
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 824
    .local v4, "surrogates":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Boolean;>;"
    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v8

    .line 825
    .local v8, "len":I
    const/4 v10, 0x0

    .line 826
    .local v10, "prev":C
    const/4 v11, -0x1

    .line 827
    .local v11, "firstSurrogateIndex":I
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_5
    if-ge v13, v8, :cond_c

    .line 828
    invoke-interface {v3, v13}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v14

    .line 830
    .local v14, "c":C
    invoke-static {v10}, Lorg/mozilla/javascript/NativeJSON;->isLeadingSurrogate(C)Z

    move-result v15

    if-eqz v15, :cond_9

    .line 831
    invoke-static {v14}, Lorg/mozilla/javascript/NativeJSON;->isTrailingSurrogate(C)Z

    move-result v15

    if-eqz v15, :cond_9

    .line 832
    add-int/lit8 v15, v13, -0x1

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    sget-object v12, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v4, v15, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 833
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    sget-object v15, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v4, v12, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    .line 834
    :cond_9
    invoke-static {v14}, Lorg/mozilla/javascript/NativeJSON;->isLeadingSurrogate(C)Z

    move-result v12

    if-nez v12, :cond_a

    .line 835
    invoke-static {v14}, Lorg/mozilla/javascript/NativeJSON;->isTrailingSurrogate(C)Z

    move-result v12

    if-eqz v12, :cond_b

    .line 836
    :cond_a
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    sget-object v15, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v4, v12, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 837
    if-ne v11, v6, :cond_b

    .line 838
    move v11, v13

    .line 842
    :cond_b
    :goto_6
    move v10, v14

    .line 827
    .end local v14    # "c":C
    add-int/lit8 v13, v13, 0x1

    const/4 v12, 0x0

    goto :goto_5

    .line 845
    .end local v13    # "i":I
    :cond_c
    invoke-interface {v4}, Ljava/util/Map;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_d

    .line 846
    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    return-object v6

    .line 849
    :cond_d
    new-instance v6, Ljava/lang/StringBuilder;

    .line 850
    const/4 v12, 0x0

    invoke-interface {v3, v12, v11}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v12

    invoke-direct {v6, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 851
    .local v6, "sb":Ljava/lang/StringBuilder;
    move v12, v11

    .local v12, "i":I
    :goto_7
    if-ge v12, v8, :cond_10

    .line 852
    invoke-interface {v3, v12}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v13

    .line 853
    .local v13, "c":C
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v4, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Boolean;

    .line 854
    .local v14, "pairOrNormal":Ljava/lang/Boolean;
    if-eqz v14, :cond_f

    invoke-virtual {v14}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v15

    if-eqz v15, :cond_e

    goto :goto_8

    .line 857
    :cond_e
    const v15, 0xfffd

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_9

    .line 855
    :cond_f
    :goto_8
    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 851
    .end local v13    # "c":C
    .end local v14    # "pairOrNormal":Ljava/lang/Boolean;
    :goto_9
    add-int/lit8 v12, v12, 0x1

    goto :goto_7

    .line 861
    .end local v12    # "i":I
    :cond_10
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    return-object v12

    .line 791
    .end local v3    # "str":Ljava/lang/CharSequence;
    .end local v4    # "surrogates":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Integer;Ljava/lang/Boolean;>;"
    .end local v6    # "sb":Ljava/lang/StringBuilder;
    .end local v8    # "len":I
    .end local v10    # "prev":C
    .end local v11    # "firstSurrogateIndex":I
    :pswitch_3
    nop

    .line 793
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v3

    .line 792
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toCharSequence(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v3

    .line 794
    .restart local v3    # "str":Ljava/lang/CharSequence;
    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v4

    .line 795
    .local v4, "len":I
    const/4 v6, 0x0

    .line 796
    .local v6, "foundLeadingSurrogate":Z
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_a
    if-ge v8, v4, :cond_16

    .line 797
    invoke-interface {v3, v8}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v10

    .line 798
    .local v10, "c":C
    invoke-static {v10}, Lorg/mozilla/javascript/NativeJSON;->isLeadingSurrogate(C)Z

    move-result v11

    if-eqz v11, :cond_12

    .line 799
    if-eqz v6, :cond_11

    .line 800
    const/4 v12, 0x0

    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    return-object v11

    .line 802
    :cond_11
    const/4 v12, 0x0

    const/4 v6, 0x1

    goto :goto_b

    .line 803
    :cond_12
    const/4 v12, 0x0

    invoke-static {v10}, Lorg/mozilla/javascript/NativeJSON;->isTrailingSurrogate(C)Z

    move-result v11

    if-eqz v11, :cond_14

    .line 804
    if-nez v6, :cond_13

    .line 805
    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    return-object v11

    .line 807
    :cond_13
    const/4 v6, 0x0

    goto :goto_b

    .line 808
    :cond_14
    if-eqz v6, :cond_15

    .line 809
    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    return-object v11

    .line 796
    .end local v10    # "c":C
    :cond_15
    :goto_b
    add-int/lit8 v8, v8, 0x1

    goto :goto_a

    .line 812
    .end local v8    # "i":I
    :cond_16
    xor-int/lit8 v8, v6, 0x1

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    return-object v8

    .line 776
    .end local v3    # "str":Ljava/lang/CharSequence;
    .end local v4    # "len":I
    .end local v6    # "foundLeadingSurrogate":Z
    :pswitch_4
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 777
    .local v3, "str":Ljava/lang/String;
    array-length v4, v7

    if-lt v4, v8, :cond_17

    const/4 v12, 0x0

    aget-object v4, v7, v12

    goto :goto_c

    :cond_17
    sget-object v4, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 778
    .local v4, "targetArg":Ljava/lang/Object;
    :goto_c
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    .line 779
    .local v6, "len":I
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger(Ljava/lang/Object;)D

    move-result-wide v10

    double-to-int v8, v10

    .line 781
    .local v8, "relativeIndex":I
    if-ltz v8, :cond_18

    move v10, v8

    goto :goto_d

    :cond_18
    add-int v10, v6, v8

    .line 783
    .local v10, "k":I
    :goto_d
    if-ltz v10, :cond_1a

    if-lt v10, v6, :cond_19

    goto :goto_e

    .line 787
    :cond_19
    add-int/lit8 v11, v10, 0x1

    invoke-virtual {v3, v10, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    return-object v11

    .line 784
    :cond_1a
    :goto_e
    sget-object v11, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    return-object v11

    .line 865
    .end local v3    # "str":Ljava/lang/String;
    .end local v4    # "targetArg":Ljava/lang/Object;
    .end local v6    # "len":I
    .end local v8    # "relativeIndex":I
    .end local v10    # "k":I
    :pswitch_5
    new-instance v3, Lorg/mozilla/javascript/NativeStringIterator;

    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v4

    invoke-direct {v3, v5, v4}, Lorg/mozilla/javascript/NativeStringIterator;-><init>(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    return-object v3

    .line 767
    :pswitch_6
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 768
    .restart local v3    # "str":Ljava/lang/String;
    const/4 v12, 0x0

    invoke-static {v7, v12}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger([Ljava/lang/Object;I)D

    move-result-wide v12

    .line 770
    .local v12, "cnt":D
    cmpg-double v4, v12, v10

    if-ltz v4, :cond_1c

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    int-to-double v10, v4

    cmpl-double v4, v12, v10

    if-ltz v4, :cond_1b

    goto :goto_f

    .line 772
    :cond_1b
    double-to-int v4, v12

    invoke-virtual {v3, v4}, Ljava/lang/String;->codePointAt(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_10

    .line 771
    :cond_1c
    :goto_f
    sget-object v4, Lorg/mozilla/javascript/Undefined;->instance:Ljava/lang/Object;

    .line 770
    :goto_10
    return-object v4

    .line 763
    .end local v3    # "str":Ljava/lang/String;
    .end local v12    # "cnt":D
    :pswitch_7
    invoke-static {v0, v1, v2, v7}, Lorg/mozilla/javascript/NativeString;->js_repeat(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 736
    :pswitch_8
    array-length v3, v7

    if-eqz v3, :cond_22

    const/4 v12, 0x0

    aget-object v3, v7, v12

    invoke-static {v3}, Lorg/mozilla/javascript/Undefined;->isUndefined(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1d

    goto :goto_12

    .line 742
    :cond_1d
    invoke-static {v7, v12}, Lorg/mozilla/javascript/ScriptRuntime;->toString([Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v3

    .line 745
    .local v3, "formStr":Ljava/lang/String;
    sget-object v4, Ljava/text/Normalizer$Form;->NFD:Ljava/text/Normalizer$Form;

    invoke-virtual {v4}, Ljava/text/Normalizer$Form;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1e

    sget-object v4, Ljava/text/Normalizer$Form;->NFD:Ljava/text/Normalizer$Form;

    .local v4, "form":Ljava/text/Normalizer$Form;
    goto :goto_11

    .line 746
    .end local v4    # "form":Ljava/text/Normalizer$Form;
    :cond_1e
    sget-object v4, Ljava/text/Normalizer$Form;->NFKC:Ljava/text/Normalizer$Form;

    invoke-virtual {v4}, Ljava/text/Normalizer$Form;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1f

    .line 747
    sget-object v4, Ljava/text/Normalizer$Form;->NFKC:Ljava/text/Normalizer$Form;

    .restart local v4    # "form":Ljava/text/Normalizer$Form;
    goto :goto_11

    .line 748
    .end local v4    # "form":Ljava/text/Normalizer$Form;
    :cond_1f
    sget-object v4, Ljava/text/Normalizer$Form;->NFKD:Ljava/text/Normalizer$Form;

    invoke-virtual {v4}, Ljava/text/Normalizer$Form;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_20

    .line 749
    sget-object v4, Ljava/text/Normalizer$Form;->NFKD:Ljava/text/Normalizer$Form;

    .restart local v4    # "form":Ljava/text/Normalizer$Form;
    goto :goto_11

    .line 750
    .end local v4    # "form":Ljava/text/Normalizer$Form;
    :cond_20
    sget-object v4, Ljava/text/Normalizer$Form;->NFC:Ljava/text/Normalizer$Form;

    invoke-virtual {v4}, Ljava/text/Normalizer$Form;->name()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_21

    .line 751
    sget-object v4, Ljava/text/Normalizer$Form;->NFC:Ljava/text/Normalizer$Form;

    .line 756
    .restart local v4    # "form":Ljava/text/Normalizer$Form;
    :goto_11
    nop

    .line 757
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 756
    invoke-static {v6, v4}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object v6

    return-object v6

    .line 753
    .end local v4    # "form":Ljava/text/Normalizer$Form;
    :cond_21
    const-string v4, "The normalization form should be one of \'NFC\', \'NFD\', \'NFKC\', \'NFKD\'."

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v4

    throw v4

    .line 737
    .end local v3    # "formStr":Ljava/lang/String;
    :cond_22
    :goto_12
    nop

    .line 738
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/text/Normalizer$Form;->NFC:Ljava/text/Normalizer$Form;

    .line 737
    invoke-static {v3, v4}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 482
    :pswitch_9
    nop

    .line 483
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 485
    .local v3, "thisString":Ljava/lang/String;
    array-length v4, v7

    if-lez v4, :cond_24

    .line 486
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->getRegExpProxy(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/RegExpProxy;

    move-result-object v4

    .line 487
    .local v4, "reProxy":Lorg/mozilla/javascript/RegExpProxy;
    if-eqz v4, :cond_24

    const/4 v12, 0x0

    aget-object v10, v7, v12

    instance-of v10, v10, Lorg/mozilla/javascript/Scriptable;

    if-eqz v10, :cond_24

    .line 488
    aget-object v10, v7, v12

    check-cast v10, Lorg/mozilla/javascript/Scriptable;

    .line 489
    .local v10, "arg0":Lorg/mozilla/javascript/Scriptable;
    invoke-interface {v4, v10}, Lorg/mozilla/javascript/RegExpProxy;->isRegExp(Lorg/mozilla/javascript/Scriptable;)Z

    move-result v11

    if-eqz v11, :cond_24

    .line 490
    sget-object v11, Lorg/mozilla/javascript/SymbolKey;->MATCH:Lorg/mozilla/javascript/SymbolKey;

    .line 491
    invoke-static {v10, v11}, Lorg/mozilla/javascript/ScriptableObject;->getProperty(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Symbol;)Ljava/lang/Object;

    move-result-object v11

    .line 490
    invoke-static {v11}, Lorg/mozilla/javascript/ScriptableObject;->isTrue(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_23

    goto :goto_13

    .line 492
    :cond_23
    const-class v6, Ljava/lang/String;

    .line 494
    invoke-virtual {v6}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v6

    .line 495
    invoke-virtual {v2}, Lorg/mozilla/javascript/IdFunctionObject;->getFunctionName()Ljava/lang/String;

    move-result-object v8

    filled-new-array {v6, v8}, [Ljava/lang/Object;

    move-result-object v6

    .line 492
    const-string v8, "msg.first.arg.not.regexp"

    invoke-static {v8, v6}, Lorg/mozilla/javascript/ScriptRuntime;->typeErrorById(Ljava/lang/String;[Ljava/lang/Object;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v6

    throw v6

    .line 501
    .end local v4    # "reProxy":Lorg/mozilla/javascript/RegExpProxy;
    .end local v10    # "arg0":Lorg/mozilla/javascript/Scriptable;
    :cond_24
    :goto_13
    invoke-static {v9, v3, v7}, Lorg/mozilla/javascript/NativeString;->js_indexOf(ILjava/lang/String;[Ljava/lang/Object;)I

    move-result v4

    .line 503
    .local v4, "idx":I
    const/16 v10, 0x29

    if-ne v9, v10, :cond_26

    .line 504
    if-eq v4, v6, :cond_25

    goto :goto_14

    :cond_25
    const/4 v8, 0x0

    :goto_14
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    return-object v6

    .line 506
    :cond_26
    const/16 v10, 0x2a

    if-ne v9, v10, :cond_28

    .line 507
    if-nez v4, :cond_27

    goto :goto_15

    :cond_27
    const/4 v8, 0x0

    :goto_15
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    return-object v6

    .line 509
    :cond_28
    const/16 v10, 0x2b

    if-ne v9, v10, :cond_2a

    .line 510
    if-eq v4, v6, :cond_29

    goto :goto_16

    :cond_29
    const/4 v8, 0x0

    :goto_16
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    return-object v6

    .line 516
    .end local v3    # "thisString":Ljava/lang/String;
    .end local v4    # "idx":I
    :cond_2a
    :pswitch_a
    const/16 v3, 0x2f

    if-ne v9, v3, :cond_2b

    goto :goto_17

    :cond_2b
    const/4 v8, 0x0

    :goto_17
    invoke-static {v0, v1, v2, v7, v8}, Lorg/mozilla/javascript/NativeString;->js_pad(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;[Ljava/lang/Object;Z)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 721
    :pswitch_b
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 722
    .local v3, "str":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->toCharArray()[C

    move-result-object v4

    .line 724
    .local v4, "chars":[C
    const/4 v6, 0x0

    .line 726
    .local v6, "start":I
    array-length v8, v4

    .line 727
    .local v8, "end":I
    :goto_18
    if-le v8, v6, :cond_2c

    add-int/lit8 v10, v8, -0x1

    aget-char v10, v4, v10

    .line 728
    invoke-static {v10}, Lorg/mozilla/javascript/ScriptRuntime;->isJSWhitespaceOrLineTerminator(I)Z

    move-result v10

    if-eqz v10, :cond_2c

    .line 729
    add-int/lit8 v8, v8, -0x1

    goto :goto_18

    .line 732
    :cond_2c
    invoke-virtual {v3, v6, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    return-object v10

    .line 706
    .end local v3    # "str":Ljava/lang/String;
    .end local v4    # "chars":[C
    .end local v6    # "start":I
    .end local v8    # "end":I
    :pswitch_c
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 707
    .restart local v3    # "str":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->toCharArray()[C

    move-result-object v4

    .line 709
    .restart local v4    # "chars":[C
    const/4 v6, 0x0

    .line 710
    .restart local v6    # "start":I
    :goto_19
    array-length v8, v4

    if-ge v6, v8, :cond_2d

    aget-char v8, v4, v6

    .line 711
    invoke-static {v8}, Lorg/mozilla/javascript/ScriptRuntime;->isJSWhitespaceOrLineTerminator(I)Z

    move-result v8

    if-eqz v8, :cond_2d

    .line 712
    add-int/lit8 v6, v6, 0x1

    goto :goto_19

    .line 714
    :cond_2d
    array-length v8, v4

    .line 716
    .restart local v8    # "end":I
    invoke-virtual {v3, v6, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    return-object v10

    .line 687
    .end local v3    # "str":Ljava/lang/String;
    .end local v4    # "chars":[C
    .end local v6    # "start":I
    .end local v8    # "end":I
    :pswitch_d
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 688
    .restart local v3    # "str":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/String;->toCharArray()[C

    move-result-object v4

    .line 690
    .restart local v4    # "chars":[C
    const/4 v6, 0x0

    .line 691
    .restart local v6    # "start":I
    :goto_1a
    array-length v8, v4

    if-ge v6, v8, :cond_2e

    aget-char v8, v4, v6

    .line 692
    invoke-static {v8}, Lorg/mozilla/javascript/ScriptRuntime;->isJSWhitespaceOrLineTerminator(I)Z

    move-result v8

    if-eqz v8, :cond_2e

    .line 693
    add-int/lit8 v6, v6, 0x1

    goto :goto_1a

    .line 695
    :cond_2e
    array-length v8, v4

    .line 696
    .restart local v8    # "end":I
    :goto_1b
    if-le v8, v6, :cond_2f

    add-int/lit8 v10, v8, -0x1

    aget-char v10, v4, v10

    .line 697
    invoke-static {v10}, Lorg/mozilla/javascript/ScriptRuntime;->isJSWhitespaceOrLineTerminator(I)Z

    move-result v10

    if-eqz v10, :cond_2f

    .line 698
    add-int/lit8 v8, v8, -0x1

    goto :goto_1b

    .line 701
    :cond_2f
    invoke-virtual {v3, v6, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    return-object v10

    .line 676
    .end local v3    # "str":Ljava/lang/String;
    .end local v4    # "chars":[C
    .end local v6    # "start":I
    .end local v8    # "end":I
    :pswitch_e
    nop

    .line 677
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 678
    .local v4, "thisStr":Ljava/lang/String;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->getLocale()Ljava/util/Locale;

    move-result-object v6

    .line 679
    .local v6, "locale":Ljava/util/Locale;
    array-length v8, v7

    if-lez v8, :cond_30

    invoke-virtual {v0, v3}, Lorg/mozilla/javascript/Context;->hasFeature(I)Z

    move-result v3

    if-eqz v3, :cond_30

    .line 680
    const/4 v12, 0x0

    aget-object v3, v7, v12

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 681
    .local v3, "lang":Ljava/lang/String;
    new-instance v8, Ljava/util/Locale;

    invoke-direct {v8, v3}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    move-object v6, v8

    .line 683
    .end local v3    # "lang":Ljava/lang/String;
    :cond_30
    invoke-virtual {v4, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 665
    .end local v4    # "thisStr":Ljava/lang/String;
    .end local v6    # "locale":Ljava/util/Locale;
    :pswitch_f
    nop

    .line 666
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 667
    .restart local v4    # "thisStr":Ljava/lang/String;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->getLocale()Ljava/util/Locale;

    move-result-object v6

    .line 668
    .restart local v6    # "locale":Ljava/util/Locale;
    array-length v8, v7

    if-lez v8, :cond_31

    invoke-virtual {v0, v3}, Lorg/mozilla/javascript/Context;->hasFeature(I)Z

    move-result v3

    if-eqz v3, :cond_31

    .line 669
    const/4 v12, 0x0

    aget-object v3, v7, v12

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 670
    .restart local v3    # "lang":Ljava/lang/String;
    new-instance v8, Ljava/util/Locale;

    invoke-direct {v8, v3}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    move-object v6, v8

    .line 672
    .end local v3    # "lang":Ljava/lang/String;
    :cond_31
    invoke-virtual {v4, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 655
    .end local v4    # "thisStr":Ljava/lang/String;
    .end local v6    # "locale":Ljava/util/Locale;
    :pswitch_10
    nop

    .line 656
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 657
    .local v3, "thisStr":Ljava/lang/String;
    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->getLocale()Ljava/util/Locale;

    move-result-object v4

    invoke-static {v4}, Ljava/text/Collator;->getInstance(Ljava/util/Locale;)Ljava/text/Collator;

    move-result-object v4

    .line 658
    .local v4, "collator":Ljava/text/Collator;
    const/4 v6, 0x3

    invoke-virtual {v4, v6}, Ljava/text/Collator;->setStrength(I)V

    .line 659
    invoke-virtual {v4, v8}, Ljava/text/Collator;->setDecomposition(I)V

    .line 660
    nop

    .line 661
    const/4 v12, 0x0

    invoke-static {v7, v12}, Lorg/mozilla/javascript/ScriptRuntime;->toString([Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v3, v6}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    int-to-double v10, v6

    .line 660
    invoke-static {v10, v11}, Lorg/mozilla/javascript/ScriptRuntime;->wrapNumber(D)Ljava/lang/Number;

    move-result-object v6

    return-object v6

    .line 634
    .end local v3    # "thisStr":Ljava/lang/String;
    .end local v4    # "collator":Ljava/text/Collator;
    :pswitch_11
    const/16 v3, 0x1f

    if-ne v9, v3, :cond_32

    .line 635
    const/4 v3, 0x1

    move v8, v3

    .local v3, "actionType":I
    goto :goto_1c

    .line 636
    .end local v3    # "actionType":I
    :cond_32
    const/16 v3, 0x20

    if-ne v9, v3, :cond_33

    .line 637
    const/4 v3, 0x4

    move v8, v3

    .restart local v3    # "actionType":I
    goto :goto_1c

    .line 638
    .end local v3    # "actionType":I
    :cond_33
    const/16 v3, 0x21

    if-ne v9, v3, :cond_34

    .line 639
    const/4 v3, 0x2

    move v8, v3

    .restart local v3    # "actionType":I
    goto :goto_1c

    .line 641
    .end local v3    # "actionType":I
    :cond_34
    const/4 v3, 0x3

    move v8, v3

    .line 644
    .local v8, "actionType":I
    :goto_1c
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    .line 645
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->checkRegExpProxy(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/RegExpProxy;

    move-result-object v3

    .line 646
    move-object v4, v0

    move-object v6, v1

    .end local v1    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .local v6, "thisObj":Lorg/mozilla/javascript/Scriptable;
    invoke-interface/range {v3 .. v8}, Lorg/mozilla/javascript/RegExpProxy;->action(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v0

    .line 645
    move-object v6, v5

    move-object v5, v7

    .end local v6    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .end local v7    # "args":[Ljava/lang/Object;
    .restart local v1    # "thisObj":Lorg/mozilla/javascript/Scriptable;
    .local v5, "args":[Ljava/lang/Object;
    return-object v0

    .line 622
    .end local v5    # "args":[Ljava/lang/Object;
    .end local v8    # "actionType":I
    .restart local v7    # "args":[Ljava/lang/Object;
    :pswitch_12
    move-object v6, v5

    move-object v5, v7

    .end local v7    # "args":[Ljava/lang/Object;
    .restart local v5    # "args":[Ljava/lang/Object;
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 623
    .local v0, "s1":Ljava/lang/String;
    const/4 v12, 0x0

    invoke-static {v5, v12}, Lorg/mozilla/javascript/ScriptRuntime;->toString([Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v3

    .line 625
    .local v3, "s2":Ljava/lang/String;
    const/16 v4, 0x1d

    if-ne v9, v4, :cond_35

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    goto :goto_1d

    :cond_35
    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    .line 624
    :goto_1d
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->wrapBoolean(Z)Ljava/lang/Boolean;

    move-result-object v4

    return-object v4

    .line 617
    .end local v0    # "s1":Ljava/lang/String;
    .end local v3    # "s2":Ljava/lang/String;
    .end local v5    # "args":[Ljava/lang/Object;
    .restart local v7    # "args":[Ljava/lang/Object;
    :pswitch_13
    move-object v6, v5

    move-object v5, v7

    .end local v7    # "args":[Ljava/lang/Object;
    .restart local v5    # "args":[Ljava/lang/Object;
    const-string v3, "a"

    const-string v4, "name"

    move-object/from16 v0, p2

    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/NativeString;->tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 614
    .end local v5    # "args":[Ljava/lang/Object;
    .restart local v7    # "args":[Ljava/lang/Object;
    :pswitch_14
    move-object v6, v5

    move-object v5, v7

    .end local v7    # "args":[Ljava/lang/Object;
    .restart local v5    # "args":[Ljava/lang/Object;
    const-string v3, "a"

    const-string v4, "href"

    move-object/from16 v2, p1

    move-object/from16 v0, p2

    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/NativeString;->tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 611
    .end local v5    # "args":[Ljava/lang/Object;
    .restart local v7    # "args":[Ljava/lang/Object;
    :pswitch_15
    move-object v6, v5

    move-object v5, v7

    .end local v7    # "args":[Ljava/lang/Object;
    .restart local v5    # "args":[Ljava/lang/Object;
    const-string v3, "font"

    const-string v4, "color"

    move-object/from16 v2, p1

    move-object/from16 v0, p2

    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/NativeString;->tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 608
    .end local v5    # "args":[Ljava/lang/Object;
    .restart local v7    # "args":[Ljava/lang/Object;
    :pswitch_16
    move-object v6, v5

    move-object v5, v7

    .end local v7    # "args":[Ljava/lang/Object;
    .restart local v5    # "args":[Ljava/lang/Object;
    const-string v3, "font"

    const-string/jumbo v4, "size"

    move-object/from16 v2, p1

    move-object/from16 v0, p2

    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/NativeString;->tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .end local v5    # "args":[Ljava/lang/Object;
    .restart local v7    # "args":[Ljava/lang/Object;
    return-object v3

    .line 605
    :pswitch_17
    move-object v6, v5

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string/jumbo v3, "sub"

    move-object/from16 v2, p1

    move-object/from16 v0, p2

    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/NativeString;->tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 602
    :pswitch_18
    move-object v6, v5

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string/jumbo v3, "sup"

    move-object/from16 v2, p1

    move-object/from16 v0, p2

    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/NativeString;->tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 599
    :pswitch_19
    move-object v6, v5

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v3, "blink"

    move-object/from16 v2, p1

    move-object/from16 v0, p2

    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/NativeString;->tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 596
    :pswitch_1a
    move-object v6, v5

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v3, "big"

    move-object/from16 v2, p1

    move-object/from16 v0, p2

    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/NativeString;->tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 593
    :pswitch_1b
    move-object v6, v5

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string/jumbo v3, "small"

    move-object/from16 v2, p1

    move-object/from16 v0, p2

    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/NativeString;->tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 590
    :pswitch_1c
    move-object v6, v5

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string/jumbo v3, "strike"

    move-object/from16 v2, p1

    move-object/from16 v0, p2

    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/NativeString;->tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 587
    :pswitch_1d
    move-object v6, v5

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string/jumbo v3, "tt"

    move-object/from16 v2, p1

    move-object/from16 v0, p2

    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/NativeString;->tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 584
    :pswitch_1e
    move-object v6, v5

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v3, "i"

    move-object/from16 v2, p1

    move-object/from16 v0, p2

    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/NativeString;->tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 581
    :pswitch_1f
    move-object v6, v5

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v3, "b"

    move-object/from16 v2, p1

    move-object/from16 v0, p2

    invoke-static/range {v0 .. v5}, Lorg/mozilla/javascript/NativeString;->tagify(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 574
    :pswitch_20
    move-object v6, v5

    .line 576
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v3

    .line 575
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toCharSequence(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v3

    .line 577
    .local v3, "target":Ljava/lang/CharSequence;
    invoke-static {v3, v7}, Lorg/mozilla/javascript/NativeString;->js_slice(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v4

    return-object v4

    .line 567
    .end local v3    # "target":Ljava/lang/CharSequence;
    :pswitch_21
    move-object v6, v5

    .line 568
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 569
    .local v3, "thisStr":Ljava/lang/String;
    invoke-static {v3, v7}, Lorg/mozilla/javascript/NativeString;->js_concat(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 559
    .end local v3    # "thisStr":Ljava/lang/String;
    :pswitch_22
    move-object v6, v5

    .line 561
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v3

    .line 560
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toCharSequence(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v3

    .line 562
    .local v3, "target":Ljava/lang/CharSequence;
    invoke-static {v3, v7}, Lorg/mozilla/javascript/NativeString;->js_substr(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v4

    return-object v4

    .line 552
    .end local v3    # "target":Ljava/lang/CharSequence;
    :pswitch_23
    move-object v6, v5

    .line 553
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 554
    .local v3, "thisStr":Ljava/lang/String;
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 544
    .end local v3    # "thisStr":Ljava/lang/String;
    :pswitch_24
    move-object v6, v5

    .line 545
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 546
    .restart local v3    # "thisStr":Ljava/lang/String;
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 535
    .end local v3    # "thisStr":Ljava/lang/String;
    :pswitch_25
    move-object v6, v5

    .line 537
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v3

    .line 536
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toCharSequence(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v3

    .line 538
    .local v3, "target":Ljava/lang/CharSequence;
    invoke-static {v0, v3, v7}, Lorg/mozilla/javascript/NativeString;->js_substring(Lorg/mozilla/javascript/Context;Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v4

    return-object v4

    .line 527
    .end local v3    # "target":Ljava/lang/CharSequence;
    :pswitch_26
    move-object v6, v5

    .line 528
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 529
    .local v3, "thisStr":Ljava/lang/String;
    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->checkRegExpProxy(Lorg/mozilla/javascript/Context;)Lorg/mozilla/javascript/RegExpProxy;

    move-result-object v4

    .line 530
    invoke-interface {v4, v0, v6, v3, v7}, Lorg/mozilla/javascript/RegExpProxy;->js_split(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 529
    return-object v4

    .line 520
    .end local v3    # "thisStr":Ljava/lang/String;
    :pswitch_27
    move-object v6, v5

    .line 521
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 522
    .restart local v3    # "thisStr":Ljava/lang/String;
    invoke-static {v3, v7}, Lorg/mozilla/javascript/NativeString;->js_lastIndexOf(Ljava/lang/String;[Ljava/lang/Object;)I

    move-result v4

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->wrapInt(I)Ljava/lang/Integer;

    move-result-object v4

    return-object v4

    .line 474
    .end local v3    # "thisStr":Ljava/lang/String;
    :pswitch_28
    move-object v6, v5

    .line 475
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 476
    .local v3, "thisString":Ljava/lang/String;
    const/4 v4, 0x7

    invoke-static {v4, v3, v7}, Lorg/mozilla/javascript/NativeString;->js_indexOf(ILjava/lang/String;[Ljava/lang/Object;)I

    move-result v4

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->wrapInt(I)Ljava/lang/Integer;

    move-result-object v4

    return-object v4

    .line 459
    .end local v3    # "thisString":Ljava/lang/String;
    :pswitch_29
    move-object v6, v5

    .line 461
    invoke-static {v0, v1, v2}, Lorg/mozilla/javascript/ScriptRuntimeES6;->requireObjectCoercible(Lorg/mozilla/javascript/Context;Ljava/lang/Object;Lorg/mozilla/javascript/IdFunctionObject;)Ljava/lang/Object;

    move-result-object v3

    .line 460
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toCharSequence(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v3

    .line 462
    .local v3, "target":Ljava/lang/CharSequence;
    const/4 v12, 0x0

    invoke-static {v7, v12}, Lorg/mozilla/javascript/ScriptRuntime;->toInteger([Ljava/lang/Object;I)D

    move-result-wide v12

    .line 463
    .local v12, "pos":D
    cmpg-double v5, v12, v10

    const/4 v8, 0x5

    if-ltz v5, :cond_38

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v5

    int-to-double v10, v5

    cmpl-double v5, v12, v10

    if-ltz v5, :cond_36

    goto :goto_1e

    .line 467
    :cond_36
    double-to-int v4, v12

    invoke-interface {v3, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    .line 468
    .local v4, "c":C
    if-ne v9, v8, :cond_37

    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 469
    :cond_37
    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->wrapInt(I)Ljava/lang/Integer;

    move-result-object v5

    return-object v5

    .line 464
    .end local v4    # "c":C
    :cond_38
    :goto_1e
    if-ne v9, v8, :cond_39

    return-object v4

    .line 465
    :cond_39
    sget-object v4, Lorg/mozilla/javascript/ScriptRuntime;->NaNobj:Ljava/lang/Double;

    return-object v4

    .line 451
    .end local v3    # "target":Ljava/lang/CharSequence;
    .end local v12    # "pos":D
    :pswitch_2a
    move-object v6, v5

    invoke-static {v1, v2}, Lorg/mozilla/javascript/NativeString;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/NativeString;

    move-result-object v3

    iget-object v3, v3, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    .line 452
    .local v3, "s":Ljava/lang/CharSequence;
    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lorg/mozilla/javascript/ScriptRuntime;->escapeString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "(new String(\""

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\"))"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 446
    .end local v3    # "s":Ljava/lang/CharSequence;
    :pswitch_2b
    move-object v6, v5

    invoke-static {v1, v2}, Lorg/mozilla/javascript/NativeString;->realThis(Lorg/mozilla/javascript/Scriptable;Lorg/mozilla/javascript/IdFunctionObject;)Lorg/mozilla/javascript/NativeString;

    move-result-object v3

    iget-object v3, v3, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    .line 447
    .local v3, "cs":Ljava/lang/CharSequence;
    instance-of v4, v3, Ljava/lang/String;

    if-eqz v4, :cond_3a

    move-object v4, v3

    goto :goto_1f

    :cond_3a
    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_1f
    return-object v4

    .line 426
    .end local v3    # "cs":Ljava/lang/CharSequence;
    :pswitch_2c
    move-object v6, v5

    array-length v3, v7

    if-nez v3, :cond_3b

    .line 427
    const-string v3, ""

    .local v3, "s":Ljava/lang/CharSequence;
    goto :goto_20

    .line 428
    .end local v3    # "s":Ljava/lang/CharSequence;
    :cond_3b
    const/4 v12, 0x0

    aget-object v3, v7, v12

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->isSymbol(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3c

    if-eqz v1, :cond_3c

    .line 431
    aget-object v3, v7, v12

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .restart local v3    # "s":Ljava/lang/CharSequence;
    goto :goto_20

    .line 433
    .end local v3    # "s":Ljava/lang/CharSequence;
    :cond_3c
    aget-object v3, v7, v12

    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toCharSequence(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v3

    .line 435
    .restart local v3    # "s":Ljava/lang/CharSequence;
    :goto_20
    if-nez v1, :cond_3d

    .line 437
    new-instance v4, Lorg/mozilla/javascript/NativeString;

    invoke-direct {v4, v3}, Lorg/mozilla/javascript/NativeString;-><init>(Ljava/lang/CharSequence;)V

    return-object v4

    .line 440
    :cond_3d
    instance-of v4, v3, Ljava/lang/String;

    if-eqz v4, :cond_3e

    move-object v4, v3

    goto :goto_21

    :cond_3e
    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_21
    return-object v4

    .line 409
    .end local v3    # "s":Ljava/lang/CharSequence;
    :pswitch_2d
    move-object v6, v5

    array-length v3, v7

    .line 410
    .local v3, "n":I
    if-ge v3, v8, :cond_3f

    .line 411
    return-object v4

    .line 413
    :cond_3f
    new-array v4, v3, [C

    .line 414
    .local v4, "chars":[C
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_22
    if-eq v5, v3, :cond_40

    .line 415
    aget-object v8, v7, v5

    invoke-static {v8}, Lorg/mozilla/javascript/ScriptRuntime;->toUint16(Ljava/lang/Object;)C

    move-result v8

    aput-char v8, v4, v5

    .line 414
    add-int/lit8 v5, v5, 0x1

    goto :goto_22

    .line 417
    .end local v5    # "i":I
    :cond_40
    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v4}, Ljava/lang/String;-><init>([C)V

    return-object v5

    .line 388
    .end local v3    # "n":I
    .end local v4    # "chars":[C
    :pswitch_2e
    move-object v6, v5

    array-length v3, v7

    .line 389
    .restart local v3    # "n":I
    if-ge v3, v8, :cond_41

    .line 390
    return-object v4

    .line 392
    :cond_41
    new-array v4, v3, [I

    .line 393
    .local v4, "codePoints":[I
    const/4 v5, 0x0

    .restart local v5    # "i":I
    :goto_23
    if-eq v5, v3, :cond_43

    .line 394
    aget-object v8, v7, v5

    .line 395
    .local v8, "arg":Ljava/lang/Object;
    invoke-static {v8}, Lorg/mozilla/javascript/ScriptRuntime;->toInt32(Ljava/lang/Object;)I

    move-result v10

    .line 396
    .local v10, "codePoint":I
    invoke-static {v8}, Lorg/mozilla/javascript/ScriptRuntime;->toNumber(Ljava/lang/Object;)D

    move-result-wide v11

    .line 397
    .local v11, "num":D
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v11, v12, v13}, Lorg/mozilla/javascript/ScriptRuntime;->eqNumber(DLjava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_42

    .line 398
    invoke-static {v10}, Ljava/lang/Character;->isValidCodePoint(I)Z

    move-result v13

    if-eqz v13, :cond_42

    .line 402
    aput v10, v4, v5

    .line 393
    .end local v8    # "arg":Ljava/lang/Object;
    .end local v10    # "codePoint":I
    .end local v11    # "num":D
    add-int/lit8 v5, v5, 0x1

    goto :goto_23

    .line 399
    .restart local v8    # "arg":Ljava/lang/Object;
    .restart local v10    # "codePoint":I
    .restart local v11    # "num":D
    :cond_42
    nop

    .line 400
    invoke-static {v8}, Lorg/mozilla/javascript/ScriptRuntime;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Invalid code point "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 399
    invoke-static {v13}, Lorg/mozilla/javascript/ScriptRuntime;->rangeError(Ljava/lang/String;)Lorg/mozilla/javascript/EcmaError;

    move-result-object v13

    throw v13

    .line 404
    .end local v5    # "i":I
    .end local v8    # "arg":Ljava/lang/Object;
    .end local v10    # "codePoint":I
    .end local v11    # "num":D
    :cond_43
    new-instance v5, Ljava/lang/String;

    const/4 v12, 0x0

    invoke-direct {v5, v4, v12, v3}, Ljava/lang/String;-><init>([III)V

    return-object v5

    .line 421
    .end local v3    # "n":I
    .end local v4    # "codePoints":[I
    :pswitch_2f
    move-object v6, v5

    invoke-static {v0, v6, v7}, Lorg/mozilla/javascript/NativeString;->js_raw(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;[Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v3

    return-object v3

    .line 370
    :pswitch_30
    move-object v6, v5

    array-length v3, v7

    if-lez v3, :cond_44

    .line 371
    aget-object v3, v7, v12

    .line 373
    invoke-static {v3}, Lorg/mozilla/javascript/ScriptRuntime;->toCharSequence(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v3

    .line 372
    invoke-static {v0, v6, v3}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    .line 374
    array-length v3, v7

    sub-int/2addr v3, v8

    new-array v3, v3, [Ljava/lang/Object;

    .line 375
    .local v3, "newArgs":[Ljava/lang/Object;
    array-length v4, v3

    invoke-static {v7, v8, v3, v12, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 376
    nop

    .line 377
    .end local v7    # "args":[Ljava/lang/Object;
    .local v3, "args":[Ljava/lang/Object;
    move-object v7, v3

    goto :goto_24

    .line 378
    .end local v3    # "args":[Ljava/lang/Object;
    .restart local v7    # "args":[Ljava/lang/Object;
    :cond_44
    nop

    .line 380
    invoke-static {v1}, Lorg/mozilla/javascript/ScriptRuntime;->toCharSequence(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v3

    .line 379
    invoke-static {v0, v6, v3}, Lorg/mozilla/javascript/ScriptRuntime;->toObject(Lorg/mozilla/javascript/Context;Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)Lorg/mozilla/javascript/Scriptable;

    move-result-object v1

    .line 382
    :goto_24
    neg-int v9, v9

    .line 383
    move-object v5, v6

    goto/16 :goto_0

    :pswitch_data_0
    .packed-switch -0x24
        :pswitch_30
        :pswitch_30
        :pswitch_30
        :pswitch_30
        :pswitch_30
        :pswitch_30
        :pswitch_30
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_30
        :pswitch_30
        :pswitch_30
        :pswitch_30
        :pswitch_30
        :pswitch_30
        :pswitch_30
        :pswitch_30
        :pswitch_30
        :pswitch_30
        :pswitch_30
        :pswitch_0
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_0
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_2b
        :pswitch_29
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_12
        :pswitch_11
        :pswitch_11
        :pswitch_11
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_a
        :pswitch_a
        :pswitch_5
        :pswitch_c
        :pswitch_b
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method protected fillConstructorProperties(Lorg/mozilla/javascript/IdFunctionObject;)V
    .locals 12
    .param p1, "ctor"    # Lorg/mozilla/javascript/IdFunctionObject;

    .line 83
    sget-object v2, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v4, "fromCharCode"

    const/4 v5, 0x1

    const/4 v3, -0x1

    move-object v0, p0

    move-object v1, p1

    .end local p1    # "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    .local v1, "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    invoke-virtual/range {v0 .. v5}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 84
    move-object v7, v1

    .end local v1    # "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    .local v7, "ctor":Lorg/mozilla/javascript/IdFunctionObject;
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v10, "fromCodePoint"

    const/4 v11, 0x1

    const/4 v9, -0x2

    move-object v6, p0

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 85
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string/jumbo v10, "raw"

    const/4 v9, -0x3

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 86
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v10, "charAt"

    const/4 v11, 0x2

    const/4 v9, -0x5

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 87
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v10, "charCodeAt"

    const/4 v9, -0x6

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 88
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v10, "indexOf"

    const/4 v9, -0x7

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 89
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v10, "lastIndexOf"

    const/4 v9, -0x8

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 90
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string/jumbo v10, "split"

    const/4 v11, 0x3

    const/16 v9, -0x9

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 91
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string/jumbo v10, "substring"

    const/16 v9, -0xa

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 92
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string/jumbo v10, "toLowerCase"

    const/4 v11, 0x1

    const/16 v9, -0xb

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 93
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string/jumbo v10, "toUpperCase"

    const/16 v9, -0xc

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 94
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string/jumbo v10, "substr"

    const/4 v11, 0x3

    const/16 v9, -0xd

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 95
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v10, "concat"

    const/4 v11, 0x2

    const/16 v9, -0xe

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 96
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string/jumbo v10, "slice"

    const/4 v11, 0x3

    const/16 v9, -0xf

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 97
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v10, "equalsIgnoreCase"

    const/4 v11, 0x2

    const/16 v9, -0x1e

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 99
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v10, "match"

    const/16 v9, -0x1f

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 100
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string/jumbo v10, "search"

    const/16 v9, -0x20

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 101
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string/jumbo v10, "replace"

    const/16 v9, -0x21

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 102
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string/jumbo v10, "replaceAll"

    const/16 v9, -0x22

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 103
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string v10, "localeCompare"

    const/16 v9, -0x23

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 104
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    const-string/jumbo v10, "toLocaleLowerCase"

    const/4 v11, 0x1

    const/16 v9, -0x24

    invoke-virtual/range {v6 .. v11}, Lorg/mozilla/javascript/NativeString;->addIdFunctionProperty(Lorg/mozilla/javascript/Scriptable;Ljava/lang/Object;ILjava/lang/String;I)V

    .line 106
    invoke-super {p0, v7}, Lorg/mozilla/javascript/IdScriptableObject;->fillConstructorProperties(Lorg/mozilla/javascript/IdFunctionObject;)V

    .line 107
    return-void
.end method

.method protected findInstanceIdInfo(Ljava/lang/String;)I
    .locals 2
    .param p1, "s"    # Ljava/lang/String;

    .line 59
    const-string v0, "length"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 60
    const/4 v0, 0x7

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lorg/mozilla/javascript/NativeString;->instanceIdInfo(II)I

    move-result v0

    return v0

    .line 62
    :cond_0
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->findInstanceIdInfo(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method protected findPrototypeId(Ljava/lang/String;)I
    .locals 1
    .param p1, "s"    # Ljava/lang/String;

    .line 1349
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto/16 :goto_0

    :sswitch_0
    const-string v0, "italics"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x10

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "indexOf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "endsWith"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2b

    goto/16 :goto_1

    :sswitch_3
    const-string/jumbo v0, "trimLeft"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x27

    goto/16 :goto_1

    :sswitch_4
    const-string/jumbo v0, "replace"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x21

    goto/16 :goto_1

    :sswitch_5
    const-string v0, "localeCompare"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x23

    goto/16 :goto_1

    :sswitch_6
    const-string/jumbo v0, "toWellFormed"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x35

    goto/16 :goto_1

    :sswitch_7
    const-string v0, "isWellFormed"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x34

    goto/16 :goto_1

    :sswitch_8
    const-string v0, "padStart"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2f

    goto/16 :goto_1

    :sswitch_9
    const-string/jumbo v0, "substring"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x9

    goto/16 :goto_1

    :sswitch_a
    const-string v0, "charCodeAt"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto/16 :goto_1

    :sswitch_b
    const-string v0, "fontsize"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x18

    goto/16 :goto_1

    :sswitch_c
    const-string v0, "matchAll"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1f

    goto/16 :goto_1

    :sswitch_d
    const-string v0, "equalsIgnoreCase"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1d

    goto/16 :goto_1

    :sswitch_e
    const-string v0, "normalize"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2c

    goto/16 :goto_1

    :sswitch_f
    const-string/jumbo v0, "valueOf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto/16 :goto_1

    :sswitch_10
    const-string/jumbo v0, "split"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto/16 :goto_1

    :sswitch_11
    const-string/jumbo v0, "small"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x13

    goto/16 :goto_1

    :sswitch_12
    const-string/jumbo v0, "slice"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xe

    goto/16 :goto_1

    :sswitch_13
    const-string v0, "match"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1e

    goto/16 :goto_1

    :sswitch_14
    const-string v0, "fixed"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x11

    goto/16 :goto_1

    :sswitch_15
    const-string v0, "blink"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x15

    goto/16 :goto_1

    :sswitch_16
    const-string v0, "includes"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x29

    goto/16 :goto_1

    :sswitch_17
    const-string/jumbo v0, "trim"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x26

    goto/16 :goto_1

    :sswitch_18
    const-string v0, "link"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1a

    goto/16 :goto_1

    :sswitch_19
    const-string v0, "bold"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xf

    goto/16 :goto_1

    :sswitch_1a
    const-string/jumbo v0, "sup"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x16

    goto/16 :goto_1

    :sswitch_1b
    const-string/jumbo v0, "sub"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x17

    goto/16 :goto_1

    :sswitch_1c
    const-string v0, "big"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x14

    goto/16 :goto_1

    :sswitch_1d
    const-string v0, "at"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x33

    goto/16 :goto_1

    :sswitch_1e
    const-string/jumbo v0, "toUpperCase"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xb

    goto/16 :goto_1

    :sswitch_1f
    const-string v0, "lastIndexOf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    goto/16 :goto_1

    :sswitch_20
    const-string/jumbo v0, "trimStart"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x31

    goto/16 :goto_1

    :sswitch_21
    const-string/jumbo v0, "trimRight"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x28

    goto/16 :goto_1

    :sswitch_22
    const-string/jumbo v0, "toLocaleUpperCase"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x25

    goto/16 :goto_1

    :sswitch_23
    const-string/jumbo v0, "substr"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xc

    goto/16 :goto_1

    :sswitch_24
    const-string/jumbo v0, "strike"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x12

    goto/16 :goto_1

    :sswitch_25
    const-string/jumbo v0, "search"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x20

    goto/16 :goto_1

    :sswitch_26
    const-string/jumbo v0, "repeat"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2d

    goto/16 :goto_1

    :sswitch_27
    const-string v0, "padEnd"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x30

    goto/16 :goto_1

    :sswitch_28
    const-string/jumbo v0, "trimEnd"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x32

    goto/16 :goto_1

    :sswitch_29
    const-string/jumbo v0, "toLowerCase"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xa

    goto/16 :goto_1

    :sswitch_2a
    const-string/jumbo v0, "replaceAll"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x22

    goto/16 :goto_1

    :sswitch_2b
    const-string v0, "equals"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1c

    goto/16 :goto_1

    :sswitch_2c
    const-string v0, "codePointAt"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2e

    goto :goto_1

    :sswitch_2d
    const-string v0, "concat"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xd

    goto :goto_1

    :sswitch_2e
    const-string v0, "charAt"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_2f
    const-string v0, "anchor"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1b

    goto :goto_1

    :sswitch_30
    const-string/jumbo v0, "toLocaleLowerCase"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x24

    goto :goto_1

    :sswitch_31
    const-string v0, "fontcolor"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x19

    goto :goto_1

    :sswitch_32
    const-string/jumbo v0, "startsWith"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2a

    goto :goto_1

    :sswitch_33
    const-string v0, "constructor"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_34
    const-string/jumbo v0, "toString"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_35
    const-string/jumbo v0, "toSource"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 1513
    const/4 v0, 0x0

    .local v0, "id":I
    goto/16 :goto_2

    .line 1510
    .end local v0    # "id":I
    :pswitch_0
    const/16 v0, 0x36

    .line 1511
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1507
    .end local v0    # "id":I
    :pswitch_1
    const/16 v0, 0x35

    .line 1508
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1504
    .end local v0    # "id":I
    :pswitch_2
    const/16 v0, 0x34

    .line 1505
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1501
    .end local v0    # "id":I
    :pswitch_3
    const/16 v0, 0x33

    .line 1502
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1498
    .end local v0    # "id":I
    :pswitch_4
    const/16 v0, 0x32

    .line 1499
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1495
    .end local v0    # "id":I
    :pswitch_5
    const/16 v0, 0x30

    .line 1496
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1492
    .end local v0    # "id":I
    :pswitch_6
    const/16 v0, 0x2f

    .line 1493
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1489
    .end local v0    # "id":I
    :pswitch_7
    const/16 v0, 0x2e

    .line 1490
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1486
    .end local v0    # "id":I
    :pswitch_8
    const/16 v0, 0x2d

    .line 1487
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1483
    .end local v0    # "id":I
    :pswitch_9
    const/16 v0, 0x2c

    .line 1484
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1480
    .end local v0    # "id":I
    :pswitch_a
    const/16 v0, 0x2b

    .line 1481
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1477
    .end local v0    # "id":I
    :pswitch_b
    const/16 v0, 0x2a

    .line 1478
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1474
    .end local v0    # "id":I
    :pswitch_c
    const/16 v0, 0x29

    .line 1475
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1471
    .end local v0    # "id":I
    :pswitch_d
    const/16 v0, 0x28

    .line 1472
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1468
    .end local v0    # "id":I
    :pswitch_e
    const/16 v0, 0x27

    .line 1469
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1465
    .end local v0    # "id":I
    :pswitch_f
    const/16 v0, 0x26

    .line 1466
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1462
    .end local v0    # "id":I
    :pswitch_10
    const/16 v0, 0x25

    .line 1463
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1459
    .end local v0    # "id":I
    :pswitch_11
    const/16 v0, 0x24

    .line 1460
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1456
    .end local v0    # "id":I
    :pswitch_12
    const/16 v0, 0x23

    .line 1457
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1453
    .end local v0    # "id":I
    :pswitch_13
    const/16 v0, 0x22

    .line 1454
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1450
    .end local v0    # "id":I
    :pswitch_14
    const/16 v0, 0x21

    .line 1451
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1447
    .end local v0    # "id":I
    :pswitch_15
    const/16 v0, 0x20

    .line 1448
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1444
    .end local v0    # "id":I
    :pswitch_16
    const/16 v0, 0x37

    .line 1445
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1441
    .end local v0    # "id":I
    :pswitch_17
    const/16 v0, 0x1f

    .line 1442
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1438
    .end local v0    # "id":I
    :pswitch_18
    const/16 v0, 0x1e

    .line 1439
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1435
    .end local v0    # "id":I
    :pswitch_19
    const/16 v0, 0x1d

    .line 1436
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1432
    .end local v0    # "id":I
    :pswitch_1a
    const/16 v0, 0x1c

    .line 1433
    .restart local v0    # "id":I
    goto/16 :goto_2

    .line 1429
    .end local v0    # "id":I
    :pswitch_1b
    const/16 v0, 0x1b

    .line 1430
    .restart local v0    # "id":I
    goto :goto_2

    .line 1426
    .end local v0    # "id":I
    :pswitch_1c
    const/16 v0, 0x1a

    .line 1427
    .restart local v0    # "id":I
    goto :goto_2

    .line 1423
    .end local v0    # "id":I
    :pswitch_1d
    const/16 v0, 0x19

    .line 1424
    .restart local v0    # "id":I
    goto :goto_2

    .line 1420
    .end local v0    # "id":I
    :pswitch_1e
    const/16 v0, 0x18

    .line 1421
    .restart local v0    # "id":I
    goto :goto_2

    .line 1417
    .end local v0    # "id":I
    :pswitch_1f
    const/16 v0, 0x17

    .line 1418
    .restart local v0    # "id":I
    goto :goto_2

    .line 1414
    .end local v0    # "id":I
    :pswitch_20
    const/16 v0, 0x16

    .line 1415
    .restart local v0    # "id":I
    goto :goto_2

    .line 1411
    .end local v0    # "id":I
    :pswitch_21
    const/16 v0, 0x15

    .line 1412
    .restart local v0    # "id":I
    goto :goto_2

    .line 1408
    .end local v0    # "id":I
    :pswitch_22
    const/16 v0, 0x14

    .line 1409
    .restart local v0    # "id":I
    goto :goto_2

    .line 1405
    .end local v0    # "id":I
    :pswitch_23
    const/16 v0, 0x13

    .line 1406
    .restart local v0    # "id":I
    goto :goto_2

    .line 1402
    .end local v0    # "id":I
    :pswitch_24
    const/16 v0, 0x12

    .line 1403
    .restart local v0    # "id":I
    goto :goto_2

    .line 1399
    .end local v0    # "id":I
    :pswitch_25
    const/16 v0, 0x11

    .line 1400
    .restart local v0    # "id":I
    goto :goto_2

    .line 1396
    .end local v0    # "id":I
    :pswitch_26
    const/16 v0, 0x10

    .line 1397
    .restart local v0    # "id":I
    goto :goto_2

    .line 1393
    .end local v0    # "id":I
    :pswitch_27
    const/16 v0, 0xf

    .line 1394
    .restart local v0    # "id":I
    goto :goto_2

    .line 1390
    .end local v0    # "id":I
    :pswitch_28
    const/16 v0, 0xe

    .line 1391
    .restart local v0    # "id":I
    goto :goto_2

    .line 1387
    .end local v0    # "id":I
    :pswitch_29
    const/16 v0, 0xd

    .line 1388
    .restart local v0    # "id":I
    goto :goto_2

    .line 1384
    .end local v0    # "id":I
    :pswitch_2a
    const/16 v0, 0xc

    .line 1385
    .restart local v0    # "id":I
    goto :goto_2

    .line 1381
    .end local v0    # "id":I
    :pswitch_2b
    const/16 v0, 0xb

    .line 1382
    .restart local v0    # "id":I
    goto :goto_2

    .line 1378
    .end local v0    # "id":I
    :pswitch_2c
    const/16 v0, 0xa

    .line 1379
    .restart local v0    # "id":I
    goto :goto_2

    .line 1375
    .end local v0    # "id":I
    :pswitch_2d
    const/16 v0, 0x9

    .line 1376
    .restart local v0    # "id":I
    goto :goto_2

    .line 1372
    .end local v0    # "id":I
    :pswitch_2e
    const/16 v0, 0x8

    .line 1373
    .restart local v0    # "id":I
    goto :goto_2

    .line 1369
    .end local v0    # "id":I
    :pswitch_2f
    const/4 v0, 0x7

    .line 1370
    .restart local v0    # "id":I
    goto :goto_2

    .line 1366
    .end local v0    # "id":I
    :pswitch_30
    const/4 v0, 0x6

    .line 1367
    .restart local v0    # "id":I
    goto :goto_2

    .line 1363
    .end local v0    # "id":I
    :pswitch_31
    const/4 v0, 0x5

    .line 1364
    .restart local v0    # "id":I
    goto :goto_2

    .line 1360
    .end local v0    # "id":I
    :pswitch_32
    const/4 v0, 0x4

    .line 1361
    .restart local v0    # "id":I
    goto :goto_2

    .line 1357
    .end local v0    # "id":I
    :pswitch_33
    const/4 v0, 0x3

    .line 1358
    .restart local v0    # "id":I
    goto :goto_2

    .line 1354
    .end local v0    # "id":I
    :pswitch_34
    const/4 v0, 0x2

    .line 1355
    .restart local v0    # "id":I
    goto :goto_2

    .line 1351
    .end local v0    # "id":I
    :pswitch_35
    const/4 v0, 0x1

    .line 1352
    .restart local v0    # "id":I
    nop

    .line 1516
    :goto_2
    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6a2ea58a -> :sswitch_35
        -0x69e9ad94 -> :sswitch_34
        -0x5ead2806 -> :sswitch_33
        -0x5cb7a349 -> :sswitch_32
        -0x5b92838c -> :sswitch_31
        -0x57513364 -> :sswitch_30
        -0x543d3d4b -> :sswitch_2f
        -0x5128e1d7 -> :sswitch_2e
        -0x50c088ec -> :sswitch_2d
        -0x4dccf0ca -> :sswitch_2c
        -0x4d378041 -> :sswitch_2b
        -0x497f1db3 -> :sswitch_2a
        -0x43ce226a -> :sswitch_29
        -0x3f2a6ea7 -> :sswitch_28
        -0x3b5bccb8 -> :sswitch_27
        -0x37b3d265 -> :sswitch_26
        -0x36059a58 -> :sswitch_25
        -0x352aa04e -> :sswitch_24
        -0x3523a80f -> :sswitch_23
        -0x2b53be43 -> :sswitch_22
        -0x1d945ce6 -> :sswitch_21
        -0x1d815aa0 -> :sswitch_20
        -0x1bdda92d -> :sswitch_1f
        -0x17d0ad49 -> :sswitch_1e
        0xc33 -> :sswitch_1d
        0x17d00 -> :sswitch_1c
        0x1be40 -> :sswitch_1b
        0x1be4e -> :sswitch_1a
        0x2e3a85 -> :sswitch_19
        0x32affa -> :sswitch_18
        0x367422 -> :sswitch_17
        0x56140cb -> :sswitch_16
        0x597af5c -> :sswitch_15
        0x5cee774 -> :sswitch_14
        0x62dd9c5 -> :sswitch_13
        0x6873d92 -> :sswitch_12
        0x6879507 -> :sswitch_11
        0x6891b1a -> :sswitch_10
        0xdce0328 -> :sswitch_f
        0xe1a5f0d -> :sswitch_e
        0xf5dad41 -> :sswitch_d
        0x11b2159c -> :sswitch_c
        0x15d92cd0 -> :sswitch_b
        0x17ac15f6 -> :sswitch_a
        0x1f9f6e51 -> :sswitch_9
        0x2d2c878f -> :sswitch_8
        0x30732f9b -> :sswitch_7
        0x31827fac -> :sswitch_6
        0x3e27cd2b -> :sswitch_5
        0x413cb2b4 -> :sswitch_4
        0x59dfa749 -> :sswitch_3
        0x67e67bde -> :sswitch_2
        0x73d44649 -> :sswitch_1
        0x7dea0c43 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected findPrototypeId(Lorg/mozilla/javascript/Symbol;)I
    .locals 1
    .param p1, "k"    # Lorg/mozilla/javascript/Symbol;

    .line 1296
    sget-object v0, Lorg/mozilla/javascript/SymbolKey;->ITERATOR:Lorg/mozilla/javascript/SymbolKey;

    invoke-virtual {v0, p1}, Lorg/mozilla/javascript/SymbolKey;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1297
    const/16 v0, 0x31

    return v0

    .line 1299
    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;
    .locals 1
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 967
    if-ltz p1, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 968
    iget-object v0, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    invoke-interface {v0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 970
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->get(ILorg/mozilla/javascript/Scriptable;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getAttributes(I)I
    .locals 3
    .param p1, "index"    # I

    .line 991
    if-ltz p1, :cond_1

    iget-object v0, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-ge p1, v0, :cond_1

    .line 992
    const/4 v0, 0x5

    .line 993
    .local v0, "attribs":I
    invoke-static {}, Lorg/mozilla/javascript/Context;->getContext()Lorg/mozilla/javascript/Context;

    move-result-object v1

    invoke-virtual {v1}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v1

    const/16 v2, 0xc8

    if-ge v1, v2, :cond_0

    .line 994
    or-int/lit8 v0, v0, 0x2

    .line 996
    :cond_0
    return v0

    .line 998
    .end local v0    # "attribs":I
    :cond_1
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->getAttributes(I)I

    move-result v0

    return v0
.end method

.method public getClassName()Ljava/lang/String;
    .locals 1

    .line 47
    const-string v0, "String"

    return-object v0
.end method

.method protected getIds(ZZ)[Ljava/lang/Object;
    .locals 6
    .param p1, "nonEnumerable"    # Z
    .param p2, "getSymbols"    # Z

    .line 1004
    invoke-static {}, Lorg/mozilla/javascript/Context;->getCurrentContext()Lorg/mozilla/javascript/Context;

    move-result-object v0

    .line 1005
    .local v0, "cx":Lorg/mozilla/javascript/Context;
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v1

    const/16 v2, 0xc8

    if-lt v1, v2, :cond_1

    .line 1006
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->getIds(ZZ)[Ljava/lang/Object;

    move-result-object v1

    .line 1007
    .local v1, "sids":[Ljava/lang/Object;
    array-length v2, v1

    iget-object v3, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    add-int/2addr v2, v3

    new-array v2, v2, [Ljava/lang/Object;

    .line 1009
    .local v2, "a":[Ljava/lang/Object;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    iget-object v4, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-ge v3, v4, :cond_0

    .line 1010
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    .line 1009
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1012
    :cond_0
    const/4 v4, 0x0

    array-length v5, v1

    invoke-static {v1, v4, v2, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1013
    return-object v2

    .line 1015
    .end local v1    # "sids":[Ljava/lang/Object;
    .end local v2    # "a":[Ljava/lang/Object;
    .end local v3    # "i":I
    :cond_1
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->getIds(ZZ)[Ljava/lang/Object;

    move-result-object v1

    return-object v1
.end method

.method protected getInstanceIdName(I)Ljava/lang/String;
    .locals 1
    .param p1, "id"    # I

    .line 67
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 68
    const-string v0, "length"

    return-object v0

    .line 70
    :cond_0
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->getInstanceIdName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected getInstanceIdValue(I)Ljava/lang/Object;
    .locals 1
    .param p1, "id"    # I

    .line 75
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 76
    iget-object v0, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-static {v0}, Lorg/mozilla/javascript/ScriptRuntime;->wrapInt(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 78
    :cond_0
    invoke-super {p0, p1}, Lorg/mozilla/javascript/IdScriptableObject;->getInstanceIdValue(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method getLength()I
    .locals 1

    .line 1127
    iget-object v0, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    return v0
.end method

.method protected getMaxInstanceId()I
    .locals 1

    .line 54
    const/4 v0, 0x1

    return v0
.end method

.method protected getOwnPropertyDescriptor(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;
    .locals 3
    .param p1, "cx"    # Lorg/mozilla/javascript/Context;
    .param p2, "id"    # Ljava/lang/Object;

    .line 1020
    instance-of v0, p2, Lorg/mozilla/javascript/Symbol;

    if-nez v0, :cond_0

    if-eqz p1, :cond_0

    .line 1022
    invoke-virtual {p1}, Lorg/mozilla/javascript/Context;->getLanguageVersion()I

    move-result v0

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_0

    .line 1023
    invoke-static {p2}, Lorg/mozilla/javascript/ScriptRuntime;->toStringIdOrIndex(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;

    move-result-object v0

    .line 1024
    .local v0, "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    iget-object v1, v0, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->stringId:Ljava/lang/String;

    if-nez v1, :cond_0

    iget v1, v0, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->index:I

    if-ltz v1, :cond_0

    iget v1, v0, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->index:I

    iget-object v2, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 1025
    iget-object v1, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    iget v2, v0, Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;->index:I

    invoke-interface {v1, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v1

    .line 1026
    .local v1, "value":Ljava/lang/String;
    invoke-direct {p0, v1}, Lorg/mozilla/javascript/NativeString;->defaultIndexPropertyDescriptor(Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v2

    return-object v2

    .line 1029
    .end local v0    # "s":Lorg/mozilla/javascript/ScriptRuntime$StringIdOrIndex;
    .end local v1    # "value":Ljava/lang/String;
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->getOwnPropertyDescriptor(Lorg/mozilla/javascript/Context;Ljava/lang/Object;)Lorg/mozilla/javascript/ScriptableObject;

    move-result-object v0

    return-object v0
.end method

.method public has(ILorg/mozilla/javascript/Scriptable;)Z
    .locals 1
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;

    .line 983
    if-ltz p1, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 984
    const/4 v0, 0x1

    return v0

    .line 986
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/mozilla/javascript/IdScriptableObject;->has(ILorg/mozilla/javascript/Scriptable;)Z

    move-result v0

    return v0
.end method

.method protected initPrototypeId(I)V
    .locals 13
    .param p1, "id"    # I

    .line 111
    const/16 v0, 0x31

    if-ne p1, v0, :cond_0

    .line 112
    sget-object v2, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    sget-object v4, Lorg/mozilla/javascript/SymbolKey;->ITERATOR:Lorg/mozilla/javascript/SymbolKey;

    const-string v5, "[Symbol.iterator]"

    const/4 v6, 0x0

    move-object v1, p0

    move v3, p1

    .end local p1    # "id":I
    .local v3, "id":I
    invoke-virtual/range {v1 .. v6}, Lorg/mozilla/javascript/NativeString;->initPrototypeMethod(Ljava/lang/Object;ILorg/mozilla/javascript/Symbol;Ljava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 113
    return-void

    .line 116
    .end local v3    # "id":I
    .restart local p1    # "id":I
    :cond_0
    move v3, p1

    .end local p1    # "id":I
    .restart local v3    # "id":I
    const/4 v11, 0x0

    .line 118
    .local v11, "fnName":Ljava/lang/String;
    packed-switch v3, :pswitch_data_0

    .line 336
    :pswitch_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 244
    :pswitch_1
    const/4 p1, 0x1

    .line 245
    .local p1, "arity":I
    const-string v0, "matchAll"

    .line 246
    .local v0, "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 332
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_2
    const/4 p1, 0x0

    .line 333
    .restart local p1    # "arity":I
    const-string/jumbo v0, "toWellFormed"

    .line 334
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 328
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_3
    const/4 p1, 0x0

    .line 329
    .restart local p1    # "arity":I
    const-string v0, "isWellFormed"

    .line 330
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 260
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_4
    const/4 p1, 0x1

    .line 261
    .restart local p1    # "arity":I
    const-string v0, "at"

    .line 262
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 324
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_5
    const/4 p1, 0x0

    .line 325
    .restart local p1    # "arity":I
    const-string/jumbo v0, "trimEnd"

    .line 326
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 320
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_6
    const/4 p1, 0x0

    .line 321
    .restart local p1    # "arity":I
    const-string/jumbo v0, "trimStart"

    .line 322
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 316
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_7
    const/4 p1, 0x1

    .line 317
    .restart local p1    # "arity":I
    const-string v0, "padEnd"

    .line 318
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 312
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_8
    const/4 p1, 0x1

    .line 313
    .restart local p1    # "arity":I
    const-string v0, "padStart"

    .line 314
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 308
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_9
    const/4 p1, 0x1

    .line 309
    .restart local p1    # "arity":I
    const-string v0, "codePointAt"

    .line 310
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 304
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_a
    const/4 p1, 0x1

    .line 305
    .restart local p1    # "arity":I
    const-string/jumbo v0, "repeat"

    .line 306
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 300
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_b
    const/4 p1, 0x0

    .line 301
    .restart local p1    # "arity":I
    const-string v0, "normalize"

    .line 302
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 296
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_c
    const/4 p1, 0x1

    .line 297
    .restart local p1    # "arity":I
    const-string v0, "endsWith"

    .line 298
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 292
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_d
    const/4 p1, 0x1

    .line 293
    .restart local p1    # "arity":I
    const-string/jumbo v0, "startsWith"

    .line 294
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 288
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_e
    const/4 p1, 0x1

    .line 289
    .restart local p1    # "arity":I
    const-string v0, "includes"

    .line 290
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 284
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_f
    const/4 p1, 0x0

    .line 285
    .restart local p1    # "arity":I
    const-string/jumbo v0, "trimRight"

    .line 286
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 280
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_10
    const/4 p1, 0x0

    .line 281
    .restart local p1    # "arity":I
    const-string/jumbo v0, "trimLeft"

    .line 282
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 276
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_11
    const/4 p1, 0x0

    .line 277
    .restart local p1    # "arity":I
    const-string/jumbo v0, "trim"

    .line 278
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 272
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_12
    const/4 p1, 0x0

    .line 273
    .restart local p1    # "arity":I
    const-string/jumbo v0, "toLocaleUpperCase"

    .line 274
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 268
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_13
    const/4 p1, 0x0

    .line 269
    .restart local p1    # "arity":I
    const-string/jumbo v0, "toLocaleLowerCase"

    .line 270
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 264
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_14
    const/4 p1, 0x1

    .line 265
    .restart local p1    # "arity":I
    const-string v0, "localeCompare"

    .line 266
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 256
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_15
    const/4 p1, 0x2

    .line 257
    .restart local p1    # "arity":I
    const-string/jumbo v0, "replaceAll"

    .line 258
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 252
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_16
    const/4 p1, 0x2

    .line 253
    .restart local p1    # "arity":I
    const-string/jumbo v0, "replace"

    .line 254
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 248
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_17
    const/4 p1, 0x1

    .line 249
    .restart local p1    # "arity":I
    const-string/jumbo v0, "search"

    .line 250
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 240
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_18
    const/4 p1, 0x1

    .line 241
    .restart local p1    # "arity":I
    const-string v0, "match"

    .line 242
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 236
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_19
    const/4 p1, 0x1

    .line 237
    .restart local p1    # "arity":I
    const-string v0, "equalsIgnoreCase"

    .line 238
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 232
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_1a
    const/4 p1, 0x1

    .line 233
    .restart local p1    # "arity":I
    const-string v0, "equals"

    .line 234
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 228
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_1b
    const/4 p1, 0x0

    .line 229
    .restart local p1    # "arity":I
    const-string v0, "anchor"

    .line 230
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 224
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_1c
    const/4 p1, 0x0

    .line 225
    .restart local p1    # "arity":I
    const-string v0, "link"

    .line 226
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 220
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_1d
    const/4 p1, 0x0

    .line 221
    .restart local p1    # "arity":I
    const-string v0, "fontcolor"

    .line 222
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 216
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_1e
    const/4 p1, 0x0

    .line 217
    .restart local p1    # "arity":I
    const-string v0, "fontsize"

    .line 218
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 212
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_1f
    const/4 p1, 0x0

    .line 213
    .restart local p1    # "arity":I
    const-string/jumbo v0, "sub"

    .line 214
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 208
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_20
    const/4 p1, 0x0

    .line 209
    .restart local p1    # "arity":I
    const-string/jumbo v0, "sup"

    .line 210
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 204
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_21
    const/4 p1, 0x0

    .line 205
    .restart local p1    # "arity":I
    const-string v0, "blink"

    .line 206
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 200
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_22
    const/4 p1, 0x0

    .line 201
    .restart local p1    # "arity":I
    const-string v0, "big"

    .line 202
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 196
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_23
    const/4 p1, 0x0

    .line 197
    .restart local p1    # "arity":I
    const-string/jumbo v0, "small"

    .line 198
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 192
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_24
    const/4 p1, 0x0

    .line 193
    .restart local p1    # "arity":I
    const-string/jumbo v0, "strike"

    .line 194
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 188
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_25
    const/4 p1, 0x0

    .line 189
    .restart local p1    # "arity":I
    const-string v0, "fixed"

    .line 190
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 184
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_26
    const/4 p1, 0x0

    .line 185
    .restart local p1    # "arity":I
    const-string v0, "italics"

    .line 186
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 180
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_27
    const/4 p1, 0x0

    .line 181
    .restart local p1    # "arity":I
    const-string v0, "bold"

    .line 182
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 176
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_28
    const/4 p1, 0x2

    .line 177
    .restart local p1    # "arity":I
    const-string/jumbo v0, "slice"

    .line 178
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 172
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_29
    const/4 p1, 0x1

    .line 173
    .restart local p1    # "arity":I
    const-string v0, "concat"

    .line 174
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 168
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_2a
    const/4 p1, 0x2

    .line 169
    .restart local p1    # "arity":I
    const-string/jumbo v0, "substr"

    .line 170
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 164
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_2b
    const/4 p1, 0x0

    .line 165
    .restart local p1    # "arity":I
    const-string/jumbo v0, "toUpperCase"

    .line 166
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto/16 :goto_0

    .line 160
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_2c
    const/4 p1, 0x0

    .line 161
    .restart local p1    # "arity":I
    const-string/jumbo v0, "toLowerCase"

    .line 162
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto :goto_0

    .line 156
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_2d
    const/4 p1, 0x2

    .line 157
    .restart local p1    # "arity":I
    const-string/jumbo v0, "substring"

    .line 158
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto :goto_0

    .line 152
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_2e
    const/4 p1, 0x2

    .line 153
    .restart local p1    # "arity":I
    const-string/jumbo v0, "split"

    .line 154
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto :goto_0

    .line 148
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_2f
    const/4 p1, 0x1

    .line 149
    .restart local p1    # "arity":I
    const-string v0, "lastIndexOf"

    .line 150
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto :goto_0

    .line 144
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_30
    const/4 p1, 0x1

    .line 145
    .restart local p1    # "arity":I
    const-string v0, "indexOf"

    .line 146
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto :goto_0

    .line 140
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_31
    const/4 p1, 0x1

    .line 141
    .restart local p1    # "arity":I
    const-string v0, "charCodeAt"

    .line 142
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto :goto_0

    .line 136
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_32
    const/4 p1, 0x1

    .line 137
    .restart local p1    # "arity":I
    const-string v0, "charAt"

    .line 138
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto :goto_0

    .line 132
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_33
    const/4 p1, 0x0

    .line 133
    .restart local p1    # "arity":I
    const-string/jumbo v0, "valueOf"

    .line 134
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto :goto_0

    .line 128
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_34
    const/4 p1, 0x0

    .line 129
    .restart local p1    # "arity":I
    const-string/jumbo v0, "toSource"

    .line 130
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto :goto_0

    .line 124
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_35
    const/4 p1, 0x0

    .line 125
    .restart local p1    # "arity":I
    const-string/jumbo v0, "toString"

    .line 126
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    goto :goto_0

    .line 120
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    :pswitch_36
    const/4 p1, 0x1

    .line 121
    .restart local p1    # "arity":I
    const-string v0, "constructor"

    .line 122
    .restart local v0    # "s":Ljava/lang/String;
    move v12, p1

    move-object v10, v0

    .line 338
    .end local v0    # "s":Ljava/lang/String;
    .end local p1    # "arity":I
    .local v10, "s":Ljava/lang/String;
    .local v12, "arity":I
    :goto_0
    sget-object v8, Lorg/mozilla/javascript/NativeString;->STRING_TAG:Ljava/lang/Object;

    move-object v7, p0

    move v9, v3

    .end local v3    # "id":I
    .local v9, "id":I
    invoke-virtual/range {v7 .. v12}, Lorg/mozilla/javascript/NativeString;->initPrototypeMethod(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;I)Lorg/mozilla/javascript/IdFunctionObject;

    .line 339
    .end local v9    # "id":I
    .restart local v3    # "id":I
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V
    .locals 1
    .param p1, "index"    # I
    .param p2, "start"    # Lorg/mozilla/javascript/Scriptable;
    .param p3, "value"    # Ljava/lang/Object;

    .line 975
    if-ltz p1, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 976
    return-void

    .line 978
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lorg/mozilla/javascript/IdScriptableObject;->put(ILorg/mozilla/javascript/Scriptable;Ljava/lang/Object;)V

    .line 979
    return-void
.end method

.method public toCharSequence()Ljava/lang/CharSequence;
    .locals 1

    .line 954
    iget-object v0, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 959
    iget-object v0, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    instance-of v0, v0, Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    check-cast v0, Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lorg/mozilla/javascript/NativeString;->string:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method
