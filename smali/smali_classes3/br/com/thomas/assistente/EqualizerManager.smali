.class public final Lbr/com/thomas/assistente/EqualizerManager;
.super Ljava/lang/Object;
.source "EqualizerManager.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEqualizerManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 EqualizerManager.kt\nbr/com/thomas/assistente/EqualizerManager\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,84:1\n1#2:85\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0006\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u000fJ\u0006\u0010\u0013\u001a\u00020\u0011J\u0006\u0010\u0014\u001a\u00020\u0011J\u0006\u0010\u0015\u001a\u00020\u0011J\u0008\u0010\u0016\u001a\u00020\u0011H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0008\u001a\u0004\u0018\u00010\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000c\u001a\u0004\u0018\u00010\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0017"
    }
    d2 = {
        "Lbr/com/thomas/assistente/EqualizerManager;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "equalizer",
        "Landroid/media/audiofx/Equalizer;",
        "bass",
        "Landroid/media/audiofx/BassBoost;",
        "virtualizer",
        "Landroid/media/audiofx/Virtualizer;",
        "loudness",
        "Landroid/media/audiofx/LoudnessEnhancer;",
        "session",
        "",
        "attach",
        "",
        "audioSessionId",
        "applySaved",
        "saveAndApply",
        "release",
        "releaseEffects",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private bass:Landroid/media/audiofx/BassBoost;

.field private final context:Landroid/content/Context;

.field private equalizer:Landroid/media/audiofx/Equalizer;

.field private loudness:Landroid/media/audiofx/LoudnessEnhancer;

.field private session:I

.field private virtualizer:Landroid/media/audiofx/Virtualizer;


# direct methods
.method public static synthetic $r8$lambda$1Z1sERo6BW3VJGGD9eXBdgu6z_o(Lbr/com/thomas/assistente/EqualizerManager;I)Ljava/lang/CharSequence;
    .locals 0

    invoke-static {p0, p1}, Lbr/com/thomas/assistente/EqualizerManager;->attach$lambda$0(Lbr/com/thomas/assistente/EqualizerManager;I)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/EqualizerManager;->context:Landroid/content/Context;

    return-void
.end method

.method private static final attach$lambda$0(Lbr/com/thomas/assistente/EqualizerManager;I)Ljava/lang/CharSequence;
    .locals 2
    .param p0, "this$0"    # Lbr/com/thomas/assistente/EqualizerManager;
    .param p1, "it"    # I

    .line 27
    iget-object v0, p0, Lbr/com/thomas/assistente/EqualizerManager;->equalizer:Landroid/media/audiofx/Equalizer;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    int-to-short v1, p1

    invoke-virtual {v0, v1}, Landroid/media/audiofx/Equalizer;->getCenterFreq(S)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    return-object v0
.end method

.method private final releaseEffects()V
    .locals 4

    .line 74
    const/4 v0, 0x0

    :try_start_0
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lbr/com/thomas/assistente/EqualizerManager;

    .line 85
    .local v1, "$this$releaseEffects_u24lambda_u247\\1":Lbr/com/thomas/assistente/EqualizerManager;
    const/4 v2, 0x0

    .line 74
    .local v2, "$i$a$-runCatching-EqualizerManager$releaseEffects$1\\1\\74\\0":I
    iget-object v3, v1, Lbr/com/thomas/assistente/EqualizerManager;->equalizer:Landroid/media/audiofx/Equalizer;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Landroid/media/audiofx/Equalizer;->release()V

    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_0

    :cond_0
    move-object v3, v0

    .end local v1    # "$this$releaseEffects_u24lambda_u247\\1":Lbr/com/thomas/assistente/EqualizerManager;
    .end local v2    # "$i$a$-runCatching-EqualizerManager$releaseEffects$1\\1\\74\\0":I
    :goto_0
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    :goto_1
    :try_start_1
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lbr/com/thomas/assistente/EqualizerManager;

    .line 85
    .local v1, "$this$releaseEffects_u24lambda_u248\\2":Lbr/com/thomas/assistente/EqualizerManager;
    const/4 v2, 0x0

    .line 75
    .local v2, "$i$a$-runCatching-EqualizerManager$releaseEffects$2\\2\\75\\0":I
    iget-object v3, v1, Lbr/com/thomas/assistente/EqualizerManager;->bass:Landroid/media/audiofx/BassBoost;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Landroid/media/audiofx/BassBoost;->release()V

    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_2

    :cond_1
    move-object v3, v0

    .end local v1    # "$this$releaseEffects_u24lambda_u248\\2":Lbr/com/thomas/assistente/EqualizerManager;
    .end local v2    # "$i$a$-runCatching-EqualizerManager$releaseEffects$2\\2\\75\\0":I
    :goto_2
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    :goto_3
    :try_start_2
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lbr/com/thomas/assistente/EqualizerManager;

    .line 85
    .local v1, "$this$releaseEffects_u24lambda_u249\\3":Lbr/com/thomas/assistente/EqualizerManager;
    const/4 v2, 0x0

    .line 76
    .local v2, "$i$a$-runCatching-EqualizerManager$releaseEffects$3\\3\\76\\0":I
    iget-object v3, v1, Lbr/com/thomas/assistente/EqualizerManager;->virtualizer:Landroid/media/audiofx/Virtualizer;

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Landroid/media/audiofx/Virtualizer;->release()V

    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_4

    :cond_2
    move-object v3, v0

    .end local v1    # "$this$releaseEffects_u24lambda_u249\\3":Lbr/com/thomas/assistente/EqualizerManager;
    .end local v2    # "$i$a$-runCatching-EqualizerManager$releaseEffects$3\\3\\76\\0":I
    :goto_4
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_5

    :catchall_2
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    :goto_5
    :try_start_3
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v1, p0

    check-cast v1, Lbr/com/thomas/assistente/EqualizerManager;

    .line 85
    .local v1, "$this$releaseEffects_u24lambda_u2410\\4":Lbr/com/thomas/assistente/EqualizerManager;
    const/4 v2, 0x0

    .line 77
    .local v2, "$i$a$-runCatching-EqualizerManager$releaseEffects$4\\4\\77\\0":I
    iget-object v3, v1, Lbr/com/thomas/assistente/EqualizerManager;->loudness:Landroid/media/audiofx/LoudnessEnhancer;

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Landroid/media/audiofx/LoudnessEnhancer;->release()V

    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_6

    :cond_3
    move-object v3, v0

    .end local v1    # "$this$releaseEffects_u24lambda_u2410\\4":Lbr/com/thomas/assistente/EqualizerManager;
    .end local v2    # "$i$a$-runCatching-EqualizerManager$releaseEffects$4\\4\\77\\0":I
    :goto_6
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_7

    :catchall_3
    move-exception v1

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    :goto_7
    iput-object v0, p0, Lbr/com/thomas/assistente/EqualizerManager;->equalizer:Landroid/media/audiofx/Equalizer;

    .line 79
    iput-object v0, p0, Lbr/com/thomas/assistente/EqualizerManager;->bass:Landroid/media/audiofx/BassBoost;

    .line 80
    iput-object v0, p0, Lbr/com/thomas/assistente/EqualizerManager;->virtualizer:Landroid/media/audiofx/Virtualizer;

    .line 81
    iput-object v0, p0, Lbr/com/thomas/assistente/EqualizerManager;->loudness:Landroid/media/audiofx/LoudnessEnhancer;

    .line 82
    return-void
.end method


# virtual methods
.method public final applySaved()V
    .locals 14

    .line 47
    const-string v0, ""

    iget-object v1, p0, Lbr/com/thomas/assistente/EqualizerManager;->equalizer:Landroid/media/audiofx/Equalizer;

    if-nez v1, :cond_0

    return-void

    .line 48
    .local v1, "eq":Landroid/media/audiofx/Equalizer;
    :cond_0
    iget-object v2, p0, Lbr/com/thomas/assistente/EqualizerManager;->context:Landroid/content/Context;

    const-string v3, "som_equalizer"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 49
    .local v2, "prefs":Landroid/content/SharedPreferences;
    const-string v3, "enabled"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 50
    .local v3, "enabled":Z
    const/4 v5, 0x1

    :try_start_0
    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v6, p0

    check-cast v6, Lbr/com/thomas/assistente/EqualizerManager;

    .local v6, "$this$applySaved_u24lambda_u245\\1":Lbr/com/thomas/assistente/EqualizerManager;
    const/4 v7, 0x0

    .line 51
    .local v7, "$i$a$-runCatching-EqualizerManager$applySaved$1\\1\\50\\0":I
    invoke-virtual {v1, v3}, Landroid/media/audiofx/Equalizer;->setEnabled(Z)I

    .line 52
    const-string v8, "levels"

    invoke-interface {v2, v8, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_1

    goto :goto_0

    :cond_1
    move-object v0, v8

    :goto_0
    move-object v8, v0

    check-cast v8, Ljava/lang/CharSequence;

    new-array v9, v5, [C

    const/16 v0, 0x2c

    aput-char v0, v9, v4

    const/4 v12, 0x6

    const/4 v13, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 53
    .local v0, "levels\\1":Ljava/util/List;
    const/4 v8, 0x0

    .local v8, "band\\1":I
    invoke-virtual {v1}, Landroid/media/audiofx/Equalizer;->getNumberOfBands()S

    move-result v9

    :goto_1
    if-ge v8, v9, :cond_3

    .line 54
    invoke-static {v0, v8}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    if-eqz v10, :cond_2

    invoke-static {v10}, Lkotlin/text/StringsKt;->toShortOrNull(Ljava/lang/String;)Ljava/lang/Short;

    move-result-object v10

    if-eqz v10, :cond_2

    invoke-virtual {v10}, Ljava/lang/Short;->shortValue()S

    move-result v10

    goto :goto_2

    :cond_2
    move v10, v4

    .line 55
    .local v10, "value\\1":S
    :goto_2
    int-to-short v11, v8

    invoke-virtual {v1}, Landroid/media/audiofx/Equalizer;->getBandLevelRange()[S

    move-result-object v12

    aget-short v12, v12, v4

    invoke-virtual {v1}, Landroid/media/audiofx/Equalizer;->getBandLevelRange()[S

    move-result-object v13

    aget-short v13, v13, v5

    invoke-static {v10, v12, v13}, Lkotlin/ranges/RangesKt;->coerceIn(SSS)S

    move-result v12

    invoke-virtual {v1, v11, v12}, Landroid/media/audiofx/Equalizer;->setBandLevel(SS)V

    .line 53
    .end local v10    # "value\\1":S
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 57
    .end local v8    # "band\\1":I
    :cond_3
    iget-object v8, v6, Lbr/com/thomas/assistente/EqualizerManager;->bass:Landroid/media/audiofx/BassBoost;

    if-eqz v8, :cond_4

    invoke-virtual {v8}, Landroid/media/audiofx/BassBoost;->getStrengthSupported()Z

    move-result v8

    if-ne v8, v5, :cond_4

    move v8, v5

    goto :goto_3

    :cond_4
    move v8, v4

    :goto_3
    const/16 v9, 0x3e8

    if-eqz v8, :cond_6

    .line 58
    iget-object v8, v6, Lbr/com/thomas/assistente/EqualizerManager;->bass:Landroid/media/audiofx/BassBoost;

    if-eqz v8, :cond_5

    const-string v10, "bass"

    invoke-interface {v2, v10, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v10

    invoke-static {v10, v4, v9}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v10

    int-to-short v10, v10

    invoke-virtual {v8, v10}, Landroid/media/audiofx/BassBoost;->setStrength(S)V

    .line 59
    :cond_5
    iget-object v8, v6, Lbr/com/thomas/assistente/EqualizerManager;->bass:Landroid/media/audiofx/BassBoost;

    if-eqz v8, :cond_6

    invoke-virtual {v8, v3}, Landroid/media/audiofx/BassBoost;->setEnabled(Z)I

    .line 61
    :cond_6
    iget-object v8, v6, Lbr/com/thomas/assistente/EqualizerManager;->virtualizer:Landroid/media/audiofx/Virtualizer;

    if-eqz v8, :cond_7

    invoke-virtual {v8}, Landroid/media/audiofx/Virtualizer;->getStrengthSupported()Z

    move-result v8

    if-ne v8, v5, :cond_7

    move v8, v5

    goto :goto_4

    :cond_7
    move v8, v4

    :goto_4
    if-eqz v8, :cond_9

    .line 62
    iget-object v8, v6, Lbr/com/thomas/assistente/EqualizerManager;->virtualizer:Landroid/media/audiofx/Virtualizer;

    if-eqz v8, :cond_8

    const-string v10, "space"

    invoke-interface {v2, v10, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v10

    invoke-static {v10, v4, v9}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v10

    int-to-short v10, v10

    invoke-virtual {v8, v10}, Landroid/media/audiofx/Virtualizer;->setStrength(S)V

    .line 63
    :cond_8
    iget-object v8, v6, Lbr/com/thomas/assistente/EqualizerManager;->virtualizer:Landroid/media/audiofx/Virtualizer;

    if-eqz v8, :cond_9

    invoke-virtual {v8, v3}, Landroid/media/audiofx/Virtualizer;->setEnabled(Z)I

    .line 65
    :cond_9
    iget-object v8, v6, Lbr/com/thomas/assistente/EqualizerManager;->loudness:Landroid/media/audiofx/LoudnessEnhancer;

    if-eqz v8, :cond_c

    .line 85
    .local v8, "it\\2":Landroid/media/audiofx/LoudnessEnhancer;
    const/4 v10, 0x0

    .line 65
    .local v10, "$i$a$-let-EqualizerManager$applySaved$1$1\\2\\65\\1":I
    iget-object v11, p0, Lbr/com/thomas/assistente/EqualizerManager;->loudness:Landroid/media/audiofx/LoudnessEnhancer;

    if-eqz v11, :cond_a

    const-string v12, "extra"

    invoke-interface {v2, v12, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v12

    invoke-static {v12, v4, v9}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v4

    invoke-virtual {v11, v4}, Landroid/media/audiofx/LoudnessEnhancer;->setTargetGain(I)V

    :cond_a
    iget-object v4, p0, Lbr/com/thomas/assistente/EqualizerManager;->loudness:Landroid/media/audiofx/LoudnessEnhancer;

    if-eqz v4, :cond_b

    invoke-virtual {v4, v3}, Landroid/media/audiofx/LoudnessEnhancer;->setEnabled(Z)I

    .end local v8    # "it\\2":Landroid/media/audiofx/LoudnessEnhancer;
    .end local v10    # "$i$a$-let-EqualizerManager$applySaved$1$1\\2\\65\\1":I
    :cond_b
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_5

    :cond_c
    const/4 v4, 0x0

    .line 50
    .end local v0    # "levels\\1":Ljava/util/List;
    .end local v6    # "$this$applySaved_u24lambda_u245\\1":Lbr/com/thomas/assistente/EqualizerManager;
    .end local v7    # "$i$a$-runCatching-EqualizerManager$applySaved$1\\1\\50\\0":I
    :goto_5
    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_6

    :catchall_0
    move-exception v0

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 66
    :goto_6
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_d

    .local v0, "it\\4":Ljava/lang/Throwable;
    const/4 v4, 0x0

    .line 67
    .local v4, "$i$a$-onFailure-EqualizerManager$applySaved$2\\4\\66\\0":I
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    const-string v7, "effects_unavailable"

    invoke-interface {v6, v7, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 68
    nop

    .line 66
    .end local v0    # "it\\4":Ljava/lang/Throwable;
    .end local v4    # "$i$a$-onFailure-EqualizerManager$applySaved$2\\4\\66\\0":I
    nop

    .line 69
    :cond_d
    return-void
.end method

.method public final attach(I)V
    .locals 19
    .param p1, "audioSessionId"    # I

    .line 17
    move-object/from16 v1, p0

    move/from16 v2, p1

    const-string v3, "effects_unavailable"

    const-string v4, "som_equalizer"

    if-eqz v2, :cond_7

    iget v0, v1, Lbr/com/thomas/assistente/EqualizerManager;->session:I

    if-ne v2, v0, :cond_0

    goto/16 :goto_8

    .line 18
    :cond_0
    invoke-direct {v1}, Lbr/com/thomas/assistente/EqualizerManager;->releaseEffects()V

    .line 19
    iput v2, v1, Lbr/com/thomas/assistente/EqualizerManager;->session:I

    .line 20
    nop

    .line 21
    const/4 v5, 0x1

    const/4 v6, 0x0

    :try_start_0
    new-instance v0, Landroid/media/audiofx/Equalizer;

    invoke-direct {v0, v6, v2}, Landroid/media/audiofx/Equalizer;-><init>(II)V

    iput-object v0, v1, Lbr/com/thomas/assistente/EqualizerManager;->equalizer:Landroid/media/audiofx/Equalizer;

    .line 22
    iget-object v0, v1, Lbr/com/thomas/assistente/EqualizerManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v4, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    move-object v7, v0

    .line 23
    .local v7, "prefs":Landroid/content/SharedPreferences;
    invoke-interface {v7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v8, "bands"

    iget-object v9, v1, Lbr/com/thomas/assistente/EqualizerManager;->equalizer:Landroid/media/audiofx/Equalizer;

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v9}, Landroid/media/audiofx/Equalizer;->getNumberOfBands()S

    move-result v9

    invoke-interface {v0, v8, v9}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 24
    const-string v8, "min_level"

    iget-object v9, v1, Lbr/com/thomas/assistente/EqualizerManager;->equalizer:Landroid/media/audiofx/Equalizer;

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v9}, Landroid/media/audiofx/Equalizer;->getBandLevelRange()[S

    move-result-object v9

    aget-short v9, v9, v6

    invoke-interface {v0, v8, v9}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 25
    const-string v8, "max_level"

    iget-object v9, v1, Lbr/com/thomas/assistente/EqualizerManager;->equalizer:Landroid/media/audiofx/Equalizer;

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v9}, Landroid/media/audiofx/Equalizer;->getBandLevelRange()[S

    move-result-object v9

    aget-short v9, v9, v5

    invoke-interface {v0, v8, v9}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 26
    const-string v8, "frequencies"

    iget-object v9, v1, Lbr/com/thomas/assistente/EqualizerManager;->equalizer:Landroid/media/audiofx/Equalizer;

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v9}, Landroid/media/audiofx/Equalizer;->getNumberOfBands()S

    move-result v9

    invoke-static {v6, v9}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Ljava/lang/Iterable;

    .line 27
    const-string v9, ","

    move-object v11, v9

    check-cast v11, Ljava/lang/CharSequence;

    new-instance v9, Lbr/com/thomas/assistente/EqualizerManager$$ExternalSyntheticLambda0;

    invoke-direct {v9, v1}, Lbr/com/thomas/assistente/EqualizerManager$$ExternalSyntheticLambda0;-><init>(Lbr/com/thomas/assistente/EqualizerManager;)V

    const/16 v17, 0x1e

    const/16 v18, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v16, v9

    invoke-static/range {v10 .. v18}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    .line 26
    invoke-interface {v0, v8, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 28
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 29
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lbr/com/thomas/assistente/EqualizerManager;

    .line 85
    .local v0, "$this$attach_u24lambda_u241\\1":Lbr/com/thomas/assistente/EqualizerManager;
    const/4 v8, 0x0

    .line 29
    .local v8, "$i$a$-runCatching-EqualizerManager$attach$2\\1\\29\\0":I
    new-instance v9, Landroid/media/audiofx/BassBoost;

    invoke-direct {v9, v6, v2}, Landroid/media/audiofx/BassBoost;-><init>(II)V

    .end local v0    # "$this$attach_u24lambda_u241\\1":Lbr/com/thomas/assistente/EqualizerManager;
    .end local v8    # "$i$a$-runCatching-EqualizerManager$attach$2\\1\\29\\0":I
    invoke-static {v9}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_2
    sget-object v8, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v8

    const/4 v9, 0x0

    if-eqz v8, :cond_1

    move-object v0, v9

    :cond_1
    check-cast v0, Landroid/media/audiofx/BassBoost;

    iput-object v0, v1, Lbr/com/thomas/assistente/EqualizerManager;->bass:Landroid/media/audiofx/BassBoost;
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    .line 30
    :try_start_3
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lbr/com/thomas/assistente/EqualizerManager;

    .line 85
    .local v0, "$this$attach_u24lambda_u242\\2":Lbr/com/thomas/assistente/EqualizerManager;
    const/4 v8, 0x0

    .line 30
    .local v8, "$i$a$-runCatching-EqualizerManager$attach$3\\2\\30\\0":I
    new-instance v10, Landroid/media/audiofx/Virtualizer;

    invoke-direct {v10, v6, v2}, Landroid/media/audiofx/Virtualizer;-><init>(II)V

    .end local v0    # "$this$attach_u24lambda_u242\\2":Lbr/com/thomas/assistente/EqualizerManager;
    .end local v8    # "$i$a$-runCatching-EqualizerManager$attach$3\\2\\30\\0":I
    invoke-static {v10}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    sget-object v8, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_1
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    move-object v0, v9

    :cond_2
    check-cast v0, Landroid/media/audiofx/Virtualizer;

    iput-object v0, v1, Lbr/com/thomas/assistente/EqualizerManager;->virtualizer:Landroid/media/audiofx/Virtualizer;
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0

    .line 31
    :try_start_5
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lbr/com/thomas/assistente/EqualizerManager;

    .line 85
    .local v0, "$this$attach_u24lambda_u243\\3":Lbr/com/thomas/assistente/EqualizerManager;
    const/4 v8, 0x0

    .line 31
    .local v8, "$i$a$-runCatching-EqualizerManager$attach$4\\3\\31\\0":I
    new-instance v10, Landroid/media/audiofx/LoudnessEnhancer;

    invoke-direct {v10, v2}, Landroid/media/audiofx/LoudnessEnhancer;-><init>(I)V

    .end local v0    # "$this$attach_u24lambda_u243\\3":Lbr/com/thomas/assistente/EqualizerManager;
    .end local v8    # "$i$a$-runCatching-EqualizerManager$attach$4\\3\\31\\0":I
    invoke-static {v10}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v0

    :try_start_6
    sget-object v8, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_2
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    goto :goto_3

    :cond_3
    move-object v9, v0

    :goto_3
    check-cast v9, Landroid/media/audiofx/LoudnessEnhancer;

    iput-object v9, v1, Lbr/com/thomas/assistente/EqualizerManager;->loudness:Landroid/media/audiofx/LoudnessEnhancer;

    .line 32
    invoke-interface {v7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 33
    const-string v8, "bass_supported"

    iget-object v9, v1, Lbr/com/thomas/assistente/EqualizerManager;->bass:Landroid/media/audiofx/BassBoost;

    if-eqz v9, :cond_4

    invoke-virtual {v9}, Landroid/media/audiofx/BassBoost;->getStrengthSupported()Z

    move-result v9

    if-ne v9, v5, :cond_4

    move v9, v5

    goto :goto_4

    :cond_4
    move v9, v6

    :goto_4
    invoke-interface {v0, v8, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 34
    const-string v8, "space_supported"

    iget-object v9, v1, Lbr/com/thomas/assistente/EqualizerManager;->virtualizer:Landroid/media/audiofx/Virtualizer;

    if-eqz v9, :cond_5

    invoke-virtual {v9}, Landroid/media/audiofx/Virtualizer;->getStrengthSupported()Z

    move-result v9

    if-ne v9, v5, :cond_5

    move v9, v5

    goto :goto_5

    :cond_5
    move v9, v6

    :goto_5
    invoke-interface {v0, v8, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 35
    const-string v8, "extra_supported"

    iget-object v9, v1, Lbr/com/thomas/assistente/EqualizerManager;->loudness:Landroid/media/audiofx/LoudnessEnhancer;

    if-eqz v9, :cond_6

    move v9, v5

    goto :goto_6

    :cond_6
    move v9, v6

    :goto_6
    invoke-interface {v0, v8, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 36
    invoke-interface {v0, v3, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 37
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 38
    invoke-virtual {v1}, Lbr/com/thomas/assistente/EqualizerManager;->applySaved()V
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_0

    .end local v7    # "prefs":Landroid/content/SharedPreferences;
    goto :goto_7

    .line 39
    :catch_0
    move-exception v0

    .line 40
    .local v0, "<unused var>":Ljava/lang/RuntimeException;
    iget-object v7, v1, Lbr/com/thomas/assistente/EqualizerManager;->context:Landroid/content/Context;

    invoke-virtual {v7, v4, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    .line 41
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4, v3, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 42
    invoke-direct {v1}, Lbr/com/thomas/assistente/EqualizerManager;->releaseEffects()V

    .line 44
    .end local v0    # "<unused var>":Ljava/lang/RuntimeException;
    :goto_7
    return-void

    .line 17
    :cond_7
    :goto_8
    return-void
.end method

.method public final release()V
    .locals 1

    .line 72
    invoke-direct {p0}, Lbr/com/thomas/assistente/EqualizerManager;->releaseEffects()V

    const/4 v0, 0x0

    iput v0, p0, Lbr/com/thomas/assistente/EqualizerManager;->session:I

    return-void
.end method

.method public final saveAndApply()V
    .locals 0

    .line 71
    invoke-virtual {p0}, Lbr/com/thomas/assistente/EqualizerManager;->applySaved()V

    return-void
.end method
