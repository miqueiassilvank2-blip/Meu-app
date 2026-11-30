.class public final Lbr/com/thomas/assistente/SomWidgetProvider;
.super Landroid/appwidget/AppWidgetProvider;
.source "SomWidgetProvider.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lbr/com/thomas/assistente/SomWidgetProvider$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSomWidgetProvider.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SomWidgetProvider.kt\nbr/com/thomas/assistente/SomWidgetProvider\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,85:1\n13826#2,2:86\n*S KotlinDebug\n*F\n+ 1 SomWidgetProvider.kt\nbr/com/thomas/assistente/SomWidgetProvider\n*L\n19#1:86,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0015\n\u0002\u0008\u0002\u0018\u0000 \u000c2\u00020\u0001:\u0001\u000cB\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J \u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0016\u00a8\u0006\r"
    }
    d2 = {
        "Lbr/com/thomas/assistente/SomWidgetProvider;",
        "Landroid/appwidget/AppWidgetProvider;",
        "<init>",
        "()V",
        "onUpdate",
        "",
        "context",
        "Landroid/content/Context;",
        "manager",
        "Landroid/appwidget/AppWidgetManager;",
        "ids",
        "",
        "Companion",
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


# static fields
.field public static final ACTION_NEXT:Ljava/lang/String; = "br.com.thomas.assistente.widget.PROXIMA"

.field public static final ACTION_PREVIOUS:Ljava/lang/String; = "br.com.thomas.assistente.widget.ANTERIOR"

.field public static final ACTION_TOGGLE:Ljava/lang/String; = "br.com.thomas.assistente.widget.PLAY_PAUSE"

.field public static final Companion:Lbr/com/thomas/assistente/SomWidgetProvider$Companion;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lbr/com/thomas/assistente/SomWidgetProvider$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lbr/com/thomas/assistente/SomWidgetProvider$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lbr/com/thomas/assistente/SomWidgetProvider;->Companion:Lbr/com/thomas/assistente/SomWidgetProvider$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Landroid/appwidget/AppWidgetProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public onUpdate(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V
    .locals 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "manager"    # Landroid/appwidget/AppWidgetManager;
    .param p3, "ids"    # [I

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "manager"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ids"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    move-object v0, p3

    .local v0, "$this$forEach\\1":[I
    const/4 v1, 0x0

    .line 86
    .local v1, "$i$f$forEach\\1\\19":I
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget v4, v0, v3

    .local v4, "element\\1":I
    move v5, v4

    .local v5, "it\\2":I
    const/4 v6, 0x0

    .line 19
    .local v6, "$i$a$-forEach-SomWidgetProvider$onUpdate$1\\2\\86\\0":I
    sget-object v7, Lbr/com/thomas/assistente/SomWidgetProvider;->Companion:Lbr/com/thomas/assistente/SomWidgetProvider$Companion;

    invoke-static {v7, p1, p2, v5}, Lbr/com/thomas/assistente/SomWidgetProvider$Companion;->access$update(Lbr/com/thomas/assistente/SomWidgetProvider$Companion;Landroid/content/Context;Landroid/appwidget/AppWidgetManager;I)V

    .line 86
    .end local v5    # "it\\2":I
    .end local v6    # "$i$a$-forEach-SomWidgetProvider$onUpdate$1\\2\\86\\0":I
    nop

    .end local v4    # "element\\1":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 87
    :cond_0
    nop

    .line 20
    .end local v0    # "$this$forEach\\1":[I
    .end local v1    # "$i$f$forEach\\1\\19":I
    return-void
.end method
