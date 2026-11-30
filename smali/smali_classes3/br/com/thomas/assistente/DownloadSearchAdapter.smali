.class public final Lbr/com/thomas/assistente/DownloadSearchAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "DownloadSearchAdapter.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;,
        Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDownloadSearchAdapter.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DownloadSearchAdapter.kt\nbr/com/thomas/assistente/DownloadSearchAdapter\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,193:1\n1#2:194\n774#3:195\n865#3,2:196\n*S KotlinDebug\n*F\n+ 1 DownloadSearchAdapter.kt\nbr/com/thomas/assistente/DownloadSearchAdapter\n*L\n128#1:195\n128#1:196,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000X\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010 \n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0007\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0002)*B\u00db\u0001\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\u0012\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00080\u0006\u0012\u0012\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\n0\u0006\u0012\u000c\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\n0\u000c\u0012\u0012\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u000e0\u0006\u0012\u0012\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u000e0\u0006\u0012\u0012\u0010\u0010\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u000e0\u0006\u0012\u0018\u0010\u0011\u001a\u0014\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u000e0\u0012\u0012\u0012\u0010\u0014\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00080\u0006\u0012\u0012\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u000e0\u0006\u0012\u0016\u0008\u0002\u0010\u0016\u001a\u0010\u0012\u0004\u0012\u00020\u0007\u0012\u0006\u0012\u0004\u0018\u00010\u00080\u0006\u00a2\u0006\u0004\u0008\u0017\u0010\u0018J\u0018\u0010 \u001a\u00020\u00022\u0006\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020$H\u0016J\u0018\u0010%\u001a\u00020\u000e2\u0006\u0010&\u001a\u00020\u00022\u0006\u0010\'\u001a\u00020$H\u0016J\u0008\u0010(\u001a\u00020$H\u0016R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00080\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\n0\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\n0\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u000e0\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u000f\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u000e0\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0010\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u000e0\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R \u0010\u0011\u001a\u0014\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u000e0\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0014\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00080\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0015\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u000e0\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0016\u001a\u0010\u0012\u0004\u0012\u00020\u0007\u0012\u0006\u0012\u0004\u0018\u00010\u00080\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R0\u0010\u001b\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u001a2\u000c\u0010\u0019\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u001a@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001c\u0010\u001d\"\u0004\u0008\u001e\u0010\u001f\u00a8\u0006+"
    }
    d2 = {
        "Lbr/com/thomas/assistente/DownloadSearchAdapter;",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
        "Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;",
        "activity",
        "Lbr/com/thomas/assistente/MainActivity;",
        "status",
        "Lkotlin/Function1;",
        "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
        "",
        "selected",
        "",
        "selectionMode",
        "Lkotlin/Function0;",
        "click",
        "",
        "longClick",
        "download",
        "loadImage",
        "Lkotlin/Function2;",
        "Lbr/com/thomas/assistente/SafeImageView;",
        "previewState",
        "previewTap",
        "errorMessage",
        "<init>",
        "(Lbr/com/thomas/assistente/MainActivity;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V",
        "value",
        "",
        "items",
        "getItems",
        "()Ljava/util/List;",
        "setItems",
        "(Ljava/util/List;)V",
        "onCreateViewHolder",
        "parent",
        "Landroid/view/ViewGroup;",
        "viewType",
        "",
        "onBindViewHolder",
        "holder",
        "position",
        "getItemCount",
        "ResultHolder",
        "SoundBarsView",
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
.field private final activity:Lbr/com/thomas/assistente/MainActivity;

.field private final click:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final download:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final errorMessage:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            ">;"
        }
    .end annotation
.end field

.field private final loadImage:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            "Lbr/com/thomas/assistente/SafeImageView;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final longClick:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final previewState:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final previewTap:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final selected:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final selectionMode:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final status:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$KJR3lDZwUqzQK6Jz7UdgAI-reVQ(Ljava/lang/String;Ljava/lang/String;Lbr/com/thomas/assistente/DownloadSearchAdapter;Lbr/com/thomas/assistente/YouTubeSearch$Item;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lbr/com/thomas/assistente/DownloadSearchAdapter;->onBindViewHolder$lambda$18(Ljava/lang/String;Ljava/lang/String;Lbr/com/thomas/assistente/DownloadSearchAdapter;Lbr/com/thomas/assistente/YouTubeSearch$Item;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$QX7_k3Z6gUi02yx673hkwXP3-Ko(ZLbr/com/thomas/assistente/DownloadSearchAdapter;Lbr/com/thomas/assistente/YouTubeSearch$Item;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lbr/com/thomas/assistente/DownloadSearchAdapter;->onBindViewHolder$lambda$19(ZLbr/com/thomas/assistente/DownloadSearchAdapter;Lbr/com/thomas/assistente/YouTubeSearch$Item;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_5b6T-hlu25FvreQYK877FJvAME(Lbr/com/thomas/assistente/DownloadSearchAdapter;Lbr/com/thomas/assistente/YouTubeSearch$Item;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lbr/com/thomas/assistente/DownloadSearchAdapter;->onBindViewHolder$lambda$21(Lbr/com/thomas/assistente/DownloadSearchAdapter;Lbr/com/thomas/assistente/YouTubeSearch$Item;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bhpA_K39a_0vsFpLP5zJ9ogKoa8(Lbr/com/thomas/assistente/DownloadSearchAdapter;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lbr/com/thomas/assistente/DownloadSearchAdapter;->onBindViewHolder$lambda$18$lambda$16(Lbr/com/thomas/assistente/DownloadSearchAdapter;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$c2e4kIFNDMxkqMQpR7Hwj1QT4mg(Lbr/com/thomas/assistente/DownloadSearchAdapter;Lbr/com/thomas/assistente/YouTubeSearch$Item;Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lbr/com/thomas/assistente/DownloadSearchAdapter;->onBindViewHolder$lambda$20(Lbr/com/thomas/assistente/DownloadSearchAdapter;Lbr/com/thomas/assistente/YouTubeSearch$Item;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$k5SZiWZHlHm6aPeY2DHiVVqLxTo(Lbr/com/thomas/assistente/DownloadSearchAdapter;Lbr/com/thomas/assistente/YouTubeSearch$Item;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lbr/com/thomas/assistente/DownloadSearchAdapter;->onBindViewHolder$lambda$18$lambda$17(Lbr/com/thomas/assistente/DownloadSearchAdapter;Lbr/com/thomas/assistente/YouTubeSearch$Item;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public constructor <init>(Lbr/com/thomas/assistente/MainActivity;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .param p1, "activity"    # Lbr/com/thomas/assistente/MainActivity;
    .param p2, "status"    # Lkotlin/jvm/functions/Function1;
    .param p3, "selected"    # Lkotlin/jvm/functions/Function1;
    .param p4, "selectionMode"    # Lkotlin/jvm/functions/Function0;
    .param p5, "click"    # Lkotlin/jvm/functions/Function1;
    .param p6, "longClick"    # Lkotlin/jvm/functions/Function1;
    .param p7, "download"    # Lkotlin/jvm/functions/Function1;
    .param p8, "loadImage"    # Lkotlin/jvm/functions/Function2;
    .param p9, "previewState"    # Lkotlin/jvm/functions/Function1;
    .param p10, "previewTap"    # Lkotlin/jvm/functions/Function1;
    .param p11, "errorMessage"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lbr/com/thomas/assistente/MainActivity;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            "-",
            "Lbr/com/thomas/assistente/SafeImageView;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "status"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "selected"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "selectionMode"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "click"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "longClick"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "download"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "loadImage"

    invoke-static {p8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "previewState"

    invoke-static {p9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "previewTap"

    invoke-static {p10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "errorMessage"

    invoke-static {p11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 16
    iput-object p1, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    .line 17
    iput-object p2, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->status:Lkotlin/jvm/functions/Function1;

    .line 18
    iput-object p3, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->selected:Lkotlin/jvm/functions/Function1;

    .line 19
    iput-object p4, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->selectionMode:Lkotlin/jvm/functions/Function0;

    .line 20
    iput-object p5, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->click:Lkotlin/jvm/functions/Function1;

    .line 21
    iput-object p6, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->longClick:Lkotlin/jvm/functions/Function1;

    .line 22
    iput-object p7, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->download:Lkotlin/jvm/functions/Function1;

    .line 23
    iput-object p8, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->loadImage:Lkotlin/jvm/functions/Function2;

    .line 24
    iput-object p9, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->previewState:Lkotlin/jvm/functions/Function1;

    .line 25
    iput-object p10, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->previewTap:Lkotlin/jvm/functions/Function1;

    .line 26
    iput-object p11, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->errorMessage:Lkotlin/jvm/functions/Function1;

    .line 28
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->items:Ljava/util/List;

    .line 15
    return-void
.end method

.method public synthetic constructor <init>(Lbr/com/thomas/assistente/MainActivity;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 13

    .line 15
    move/from16 v0, p12

    and-int/lit16 v0, v0, 0x400

    if-eqz v0, :cond_0

    .line 26
    sget-object v0, Lbr/com/thomas/assistente/DownloadSearchAdapter$1;->INSTANCE:Lbr/com/thomas/assistente/DownloadSearchAdapter$1;

    check-cast v0, Lkotlin/jvm/functions/Function1;

    move-object v12, v0

    goto :goto_0

    .line 15
    :cond_0
    move-object/from16 v12, p11

    :goto_0
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    invoke-direct/range {v1 .. v12}, Lbr/com/thomas/assistente/DownloadSearchAdapter;-><init>(Lbr/com/thomas/assistente/MainActivity;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    .line 27
    return-void
.end method

.method private static final onBindViewHolder$lambda$18(Ljava/lang/String;Ljava/lang/String;Lbr/com/thomas/assistente/DownloadSearchAdapter;Lbr/com/thomas/assistente/YouTubeSearch$Item;Landroid/view/View;)V
    .locals 14
    .param p0, "$state"    # Ljava/lang/String;
    .param p1, "$warning"    # Ljava/lang/String;
    .param p2, "this$0"    # Lbr/com/thomas/assistente/DownloadSearchAdapter;
    .param p3, "$item"    # Lbr/com/thomas/assistente/YouTubeSearch$Item;
    .param p4, "it"    # Landroid/view/View;

    .line 152
    move-object/from16 v0, p2

    move-object/from16 v1, p3

    const-string v2, "done"

    invoke-static {p0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    const-string v4, "Fechar"

    if-eqz v2, :cond_0

    if-eqz p1, :cond_0

    .line 153
    new-instance v2, Landroid/app/AlertDialog$Builder;

    iget-object v5, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    check-cast v5, Landroid/content/Context;

    invoke-direct {v2, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 154
    move-object v5, p1

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v2, v5}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 155
    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v2, v4, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 156
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto/16 :goto_1

    .line 157
    :cond_0
    const-string v2, "error"

    invoke-static {p0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 158
    if-nez p1, :cond_1

    const-string v2, ""

    goto :goto_0

    :cond_1
    move-object v2, p1

    :goto_0
    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 194
    const/4 v2, 0x0

    .line 158
    .local v2, "$i$a$-ifBlank-DownloadSearchAdapter$onBindViewHolder$4$message$1\\1\\158\\0":I
    nop

    .end local v2    # "$i$a$-ifBlank-DownloadSearchAdapter$onBindViewHolder$4$message$1\\1\\158\\0":I
    const-string v2, "N\u00e3o foi poss\u00edvel baixar este \u00e1udio."

    :cond_2
    check-cast v2, Ljava/lang/String;

    .line 159
    .local v2, "message":Ljava/lang/String;
    new-instance v5, Landroid/widget/TextView;

    iget-object v6, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    check-cast v6, Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v6, v5

    .local v6, "$this$onBindViewHolder_u24lambda_u2418_u24lambda_u2414\\2":Landroid/widget/TextView;
    const/4 v7, 0x0

    .line 160
    .local v7, "$i$a$-apply-DownloadSearchAdapter$onBindViewHolder$4$text$1\\2\\159\\0":I
    move-object v8, v2

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 161
    const/4 v8, 0x1

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 162
    iget-object v9, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    const/16 v10, 0x10

    invoke-virtual {v9, v10}, Lbr/com/thomas/assistente/MainActivity;->searchDp$app_debug(I)I

    move-result v9

    iget-object v11, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    const/16 v12, 0xc

    invoke-virtual {v11, v12}, Lbr/com/thomas/assistente/MainActivity;->searchDp$app_debug(I)I

    move-result v11

    .line 163
    iget-object v13, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    invoke-virtual {v13, v10}, Lbr/com/thomas/assistente/MainActivity;->searchDp$app_debug(I)I

    move-result v10

    iget-object v13, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    invoke-virtual {v13, v12}, Lbr/com/thomas/assistente/MainActivity;->searchDp$app_debug(I)I

    move-result v12

    .line 162
    invoke-virtual {v6, v9, v11, v10, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 164
    nop

    .line 159
    .end local v6    # "$this$onBindViewHolder_u24lambda_u2418_u24lambda_u2414\\2":Landroid/widget/TextView;
    .end local v7    # "$i$a$-apply-DownloadSearchAdapter$onBindViewHolder$4$text$1\\2\\159\\0":I
    nop

    .line 165
    .local v5, "text":Landroid/widget/TextView;
    new-instance v6, Landroid/widget/ScrollView;

    iget-object v7, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    check-cast v7, Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    move-object v7, v6

    .local v7, "$this$onBindViewHolder_u24lambda_u2418_u24lambda_u2415\\3":Landroid/widget/ScrollView;
    const/4 v9, 0x0

    .line 166
    .local v9, "$i$a$-apply-DownloadSearchAdapter$onBindViewHolder$4$scroll$1\\3\\165\\0":I
    move-object v10, v5

    check-cast v10, Landroid/view/View;

    invoke-virtual {v7, v10}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 167
    invoke-virtual {v7, v8}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 168
    nop

    .line 165
    .end local v7    # "$this$onBindViewHolder_u24lambda_u2418_u24lambda_u2415\\3":Landroid/widget/ScrollView;
    .end local v9    # "$i$a$-apply-DownloadSearchAdapter$onBindViewHolder$4$scroll$1\\3\\165\\0":I
    nop

    .line 169
    .local v6, "scroll":Landroid/widget/ScrollView;
    new-instance v7, Landroid/app/AlertDialog$Builder;

    iget-object v8, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    check-cast v8, Landroid/content/Context;

    invoke-direct {v7, v8}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 170
    const-string v8, "Falha no download"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v7, v8}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v7

    .line 171
    move-object v8, v6

    check-cast v8, Landroid/view/View;

    invoke-virtual {v7, v8}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v7

    .line 172
    const-string v8, "Copiar"

    check-cast v8, Ljava/lang/CharSequence;

    new-instance v9, Lbr/com/thomas/assistente/DownloadSearchAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v9, v0, v2}, Lbr/com/thomas/assistente/DownloadSearchAdapter$$ExternalSyntheticLambda0;-><init>(Lbr/com/thomas/assistente/DownloadSearchAdapter;Ljava/lang/String;)V

    invoke-virtual {v7, v8, v9}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v7

    .line 178
    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v7, v4, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 179
    const-string v4, "Tentar de novo"

    check-cast v4, Ljava/lang/CharSequence;

    new-instance v7, Lbr/com/thomas/assistente/DownloadSearchAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v7, v0, v1}, Lbr/com/thomas/assistente/DownloadSearchAdapter$$ExternalSyntheticLambda1;-><init>(Lbr/com/thomas/assistente/DownloadSearchAdapter;Lbr/com/thomas/assistente/YouTubeSearch$Item;)V

    invoke-virtual {v3, v4, v7}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 180
    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .end local v2    # "message":Ljava/lang/String;
    .end local v5    # "text":Landroid/widget/TextView;
    .end local v6    # "scroll":Landroid/widget/ScrollView;
    goto :goto_1

    .line 181
    :cond_3
    const-string v2, "ready"

    invoke-static {p0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->download:Lkotlin/jvm/functions/Function1;

    invoke-interface {v2, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    :cond_4
    :goto_1
    return-void
.end method

.method private static final onBindViewHolder$lambda$18$lambda$16(Lbr/com/thomas/assistente/DownloadSearchAdapter;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 1
    .param p0, "this$0"    # Lbr/com/thomas/assistente/DownloadSearchAdapter;
    .param p1, "$message"    # Ljava/lang/String;

    .line 173
    iget-object p2, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    .line 174
    const-class p3, Landroid/content/ClipboardManager;

    .line 173
    invoke-virtual {p2, p3}, Lbr/com/thomas/assistente/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/content/ClipboardManager;

    .line 175
    .local p2, "clipboard":Landroid/content/ClipboardManager;
    if-eqz p2, :cond_0

    .line 176
    const-string p3, "Erro do download"

    check-cast p3, Ljava/lang/CharSequence;

    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p3, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p3

    .line 175
    invoke-virtual {p2, p3}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 177
    :cond_0
    return-void
.end method

.method private static final onBindViewHolder$lambda$18$lambda$17(Lbr/com/thomas/assistente/DownloadSearchAdapter;Lbr/com/thomas/assistente/YouTubeSearch$Item;Landroid/content/DialogInterface;I)V
    .locals 0
    .param p0, "this$0"    # Lbr/com/thomas/assistente/DownloadSearchAdapter;
    .param p1, "$item"    # Lbr/com/thomas/assistente/YouTubeSearch$Item;

    .line 179
    iget-object p2, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->download:Lkotlin/jvm/functions/Function1;

    invoke-interface {p2, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final onBindViewHolder$lambda$19(ZLbr/com/thomas/assistente/DownloadSearchAdapter;Lbr/com/thomas/assistente/YouTubeSearch$Item;Landroid/view/View;)V
    .locals 1
    .param p0, "$choosing"    # Z
    .param p1, "this$0"    # Lbr/com/thomas/assistente/DownloadSearchAdapter;
    .param p2, "$item"    # Lbr/com/thomas/assistente/YouTubeSearch$Item;
    .param p3, "it"    # Landroid/view/View;

    .line 183
    if-eqz p0, :cond_0

    iget-object v0, p1, Lbr/com/thomas/assistente/DownloadSearchAdapter;->click:Lkotlin/jvm/functions/Function1;

    goto :goto_0

    :cond_0
    iget-object v0, p1, Lbr/com/thomas/assistente/DownloadSearchAdapter;->previewTap:Lkotlin/jvm/functions/Function1;

    :goto_0
    invoke-interface {v0, p2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static final onBindViewHolder$lambda$20(Lbr/com/thomas/assistente/DownloadSearchAdapter;Lbr/com/thomas/assistente/YouTubeSearch$Item;Landroid/view/View;)Z
    .locals 1
    .param p0, "this$0"    # Lbr/com/thomas/assistente/DownloadSearchAdapter;
    .param p1, "$item"    # Lbr/com/thomas/assistente/YouTubeSearch$Item;
    .param p2, "it"    # Landroid/view/View;

    .line 184
    iget-object v0, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->longClick:Lkotlin/jvm/functions/Function1;

    invoke-interface {v0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x1

    return v0
.end method

.method private static final onBindViewHolder$lambda$21(Lbr/com/thomas/assistente/DownloadSearchAdapter;Lbr/com/thomas/assistente/YouTubeSearch$Item;Landroid/view/View;)V
    .locals 1
    .param p0, "this$0"    # Lbr/com/thomas/assistente/DownloadSearchAdapter;
    .param p1, "$item"    # Lbr/com/thomas/assistente/YouTubeSearch$Item;
    .param p2, "it"    # Landroid/view/View;

    .line 185
    iget-object v0, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->click:Lkotlin/jvm/functions/Function1;

    invoke-interface {v0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 191
    iget-object v0, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public final getItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            ">;"
        }
    .end annotation

    .line 28
    iget-object v0, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->items:Ljava/util/List;

    return-object v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 1
    .param p1, "p0"    # Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .param p2, "p1"    # I

    .line 15
    move-object v0, p1

    check-cast v0, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;

    invoke-virtual {p0, v0, p2}, Lbr/com/thomas/assistente/DownloadSearchAdapter;->onBindViewHolder(Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;I)V
    .locals 20
    .param p1, "holder"    # Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;
    .param p2, "position"    # I

    move-object/from16 v0, p0

    const-string v1, "holder"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 117
    iget-object v1, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->items:Ljava/util/List;

    move/from16 v3, p2

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lbr/com/thomas/assistente/YouTubeSearch$Item;

    .line 118
    .local v1, "item":Lbr/com/thomas/assistente/YouTubeSearch$Item;
    invoke-virtual {v2}, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->getTitle()Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v1}, Lbr/com/thomas/assistente/YouTubeSearch$Item;->getTitle()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 119
    iget-object v4, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->previewState:Lkotlin/jvm/functions/Function1;

    invoke-interface {v4, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 120
    .local v4, "preview":Ljava/lang/String;
    invoke-virtual {v2}, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->getTitle()Landroid/widget/TextView;

    move-result-object v5

    const-string v6, "playing"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    const-string v8, "paused"

    if-nez v7, :cond_1

    invoke-static {v4, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    goto :goto_0

    :cond_0
    sget-object v7, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    iget-object v9, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    check-cast v9, Landroid/content/Context;

    invoke-virtual {v7, v9}, Lbr/com/thomas/assistente/AppTheme;->textPrimary(Landroid/content/Context;)I

    move-result v7

    goto :goto_1

    :cond_1
    :goto_0
    sget-object v7, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    iget-object v9, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    check-cast v9, Landroid/content/Context;

    invoke-virtual {v7, v9}, Lbr/com/thomas/assistente/AppTheme;->accent(Landroid/content/Context;)I

    move-result v7

    :goto_1
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 121
    invoke-virtual {v2}, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->getPreviewMark()Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;

    move-result-object v5

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    const/16 v9, 0x8

    const/4 v10, 0x0

    if-nez v7, :cond_3

    invoke-static {v4, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_2

    :cond_2
    move v7, v9

    goto :goto_3

    :cond_3
    :goto_2
    move v7, v10

    :goto_3
    invoke-virtual {v5, v7}, Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;->setVisibility(I)V

    .line 122
    invoke-virtual {v2}, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->getPreviewMark()Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;

    move-result-object v5

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    invoke-virtual {v5, v7}, Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;->setPlaying(Z)V

    .line 123
    invoke-virtual {v2}, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->getPreviewMark()Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;

    move-result-object v5

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    const v6, 0x3f733333    # 0.95f

    goto :goto_4

    :cond_4
    const v6, 0x3f19999a    # 0.6f

    :goto_4
    invoke-virtual {v5, v6}, Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;->setAlpha(F)V

    .line 124
    invoke-virtual {v2}, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->getPreviewMark()Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;

    move-result-object v5

    invoke-virtual {v5}, Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;->invalidate()V

    .line 125
    invoke-virtual {v2}, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->getLoading()Landroid/widget/ProgressBar;

    move-result-object v5

    const-string v6, "loading"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    move v6, v10

    goto :goto_5

    :cond_5
    move v6, v9

    :goto_5
    invoke-virtual {v5, v6}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 126
    invoke-virtual {v2}, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->getDetail()Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v1}, Lbr/com/thomas/assistente/YouTubeSearch$Item;->getChannel()Ljava/lang/String;

    move-result-object v6

    .line 127
    invoke-virtual {v1}, Lbr/com/thomas/assistente/YouTubeSearch$Item;->getDurationSeconds()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->longValue()J

    move-result-wide v11

    .line 194
    nop

    .local v11, "it\\1":J
    const/4 v8, 0x0

    .line 127
    .local v8, "$i$a$-takeIf-DownloadSearchAdapter$onBindViewHolder$1\\1\\127\\0":I
    const-wide/16 v13, 0x0

    cmp-long v13, v11, v13

    if-lez v13, :cond_6

    const/4 v13, 0x1

    goto :goto_6

    :cond_6
    move v13, v10

    .end local v8    # "$i$a$-takeIf-DownloadSearchAdapter$onBindViewHolder$1\\1\\127\\0":I
    .end local v11    # "it\\1":J
    :goto_6
    const/4 v8, 0x0

    if-eqz v13, :cond_7

    goto :goto_7

    :cond_7
    move-object v7, v8

    :goto_7
    if-eqz v7, :cond_8

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    .line 194
    nop

    .local v7, "it\\2":J
    const/4 v11, 0x0

    .line 127
    .local v11, "$i$a$-let-DownloadSearchAdapter$onBindViewHolder$2\\2\\127\\0":I
    iget-object v12, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    invoke-virtual {v12, v7, v8}, Lbr/com/thomas/assistente/MainActivity;->searchDuration$app_debug(J)Ljava/lang/String;

    move-result-object v8

    .end local v7    # "it\\2":J
    .end local v11    # "$i$a$-let-DownloadSearchAdapter$onBindViewHolder$2\\2\\127\\0":I
    :cond_8
    filled-new-array {v6, v8}, [Ljava/lang/String;

    move-result-object v6

    .line 126
    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    .line 128
    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->filterNotNull(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$filter\\3":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 195
    .local v7, "$i$f$filter\\3\\128":I
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination\\4":Ljava/util/Collection;
    move-object v11, v6

    .local v11, "$this$filterTo\\4":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 196
    .local v12, "$i$f$filterTo\\4\\195":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_9
    :goto_8
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_a

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .local v14, "element\\4":Ljava/lang/Object;
    move-object v15, v14

    check-cast v15, Ljava/lang/String;

    .local v15, "it\\5":Ljava/lang/String;
    const/16 v16, 0x0

    .line 128
    .local v16, "$i$a$-filter-DownloadSearchAdapter$onBindViewHolder$3\\5\\196\\0":I
    move-object/from16 v17, v15

    check-cast v17, Ljava/lang/CharSequence;

    invoke-static/range {v17 .. v17}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v17

    .line 196
    .end local v15    # "it\\5":Ljava/lang/String;
    .end local v16    # "$i$a$-filter-DownloadSearchAdapter$onBindViewHolder$3\\5\\196\\0":I
    if-nez v17, :cond_9

    invoke-interface {v8, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 197
    .end local v14    # "element\\4":Ljava/lang/Object;
    :cond_a
    nop

    .end local v8    # "destination\\4":Ljava/util/Collection;
    .end local v11    # "$this$filterTo\\4":Ljava/lang/Iterable;
    .end local v12    # "$i$f$filterTo\\4\\195":I
    check-cast v8, Ljava/util/List;

    .line 195
    nop

    .end local v6    # "$this$filter\\3":Ljava/lang/Iterable;
    .end local v7    # "$i$f$filter\\3\\128":I
    move-object v11, v8

    check-cast v11, Ljava/lang/Iterable;

    .line 128
    const-string v6, " \u00b7 "

    move-object v12, v6

    check-cast v12, Ljava/lang/CharSequence;

    const/16 v18, 0x3e

    const/16 v19, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v11 .. v19}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    .line 126
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 129
    iget-object v5, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->selectionMode:Lkotlin/jvm/functions/Function0;

    invoke-interface {v5}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    .line 130
    .local v5, "choosing":Z
    invoke-virtual {v2}, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->getCheck()Landroid/widget/CheckBox;

    move-result-object v6

    if-eqz v5, :cond_b

    move v7, v10

    goto :goto_9

    :cond_b
    move v7, v9

    :goto_9
    invoke-virtual {v6, v7}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 131
    invoke-virtual {v2}, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->getCheck()Landroid/widget/CheckBox;

    move-result-object v6

    iget-object v7, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->selected:Lkotlin/jvm/functions/Function1;

    invoke-interface {v7, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 132
    invoke-virtual {v2}, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->getImage()Lbr/com/thomas/assistente/SafeImageView;

    move-result-object v6

    invoke-virtual {v1}, Lbr/com/thomas/assistente/YouTubeSearch$Item;->getUrl()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lbr/com/thomas/assistente/SafeImageView;->setTag(Ljava/lang/Object;)V

    .line 133
    iget-object v6, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->loadImage:Lkotlin/jvm/functions/Function2;

    invoke-virtual {v2}, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->getImage()Lbr/com/thomas/assistente/SafeImageView;

    move-result-object v7

    invoke-interface {v6, v1, v7}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    iget-object v6, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->status:Lkotlin/jvm/functions/Function1;

    invoke-interface {v6, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 135
    .local v6, "state":Ljava/lang/String;
    iget-object v7, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->errorMessage:Lkotlin/jvm/functions/Function1;

    invoke-interface {v7, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 136
    .local v7, "warning":Ljava/lang/String;
    invoke-virtual {v2}, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->getSpinner()Landroid/widget/ProgressBar;

    move-result-object v8

    const-string v11, "downloading"

    invoke-static {v6, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_c

    move v12, v10

    goto :goto_a

    :cond_c
    move v12, v9

    :goto_a
    invoke-virtual {v8, v12}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 137
    invoke-virtual {v2}, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->getAction()Landroid/widget/TextView;

    move-result-object v8

    invoke-static {v6, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_d

    goto :goto_b

    :cond_d
    move v9, v10

    :goto_b
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 138
    const-string v8, "done"

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    const-string v10, "error"

    if-eqz v9, :cond_e

    if-eqz v7, :cond_e

    .line 139
    invoke-virtual {v2}, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->getAction()Landroid/widget/TextView;

    move-result-object v9

    const-string v11, "!"

    check-cast v11, Ljava/lang/CharSequence;

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_f

    .line 140
    :cond_e
    invoke-virtual {v2}, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->getAction()Landroid/widget/TextView;

    move-result-object v9

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v11

    sparse-switch v11, :sswitch_data_0

    :goto_c
    goto :goto_d

    :sswitch_0
    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_f

    goto :goto_c

    .line 143
    :cond_f
    const-string v11, "Falha"

    goto :goto_e

    .line 140
    :sswitch_1
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_10

    goto :goto_c

    .line 142
    :cond_10
    const-string v11, "\u2713"

    goto :goto_e

    .line 140
    :sswitch_2
    const-string v11, "queued"

    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_11

    goto :goto_c

    .line 141
    :cond_11
    const-string v11, "\u25f7"

    goto :goto_e

    .line 144
    :goto_d
    const-string v11, "\u2193"

    :goto_e
    check-cast v11, Ljava/lang/CharSequence;

    .line 140
    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 146
    :goto_f
    invoke-virtual {v2}, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->getAction()Landroid/widget/TextView;

    move-result-object v9

    invoke-static {v6, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_13

    .line 147
    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_12

    if-eqz v7, :cond_12

    goto :goto_10

    :cond_12
    const/high16 v10, 0x41980000    # 19.0f

    goto :goto_11

    :cond_13
    :goto_10
    const/high16 v10, 0x41700000    # 15.0f

    .line 146
    :goto_11
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 148
    invoke-virtual {v2}, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->getAction()Landroid/widget/TextView;

    move-result-object v9

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_14

    if-eqz v7, :cond_14

    .line 149
    const/16 v10, -0x4ba6

    goto :goto_12

    :cond_14
    sget-object v10, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    iget-object v11, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    check-cast v11, Landroid/content/Context;

    invoke-virtual {v10, v11}, Lbr/com/thomas/assistente/AppTheme;->accent(Landroid/content/Context;)I

    move-result v10

    .line 148
    :goto_12
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 150
    invoke-virtual {v2}, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->getAction()Landroid/widget/TextView;

    move-result-object v9

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_15

    if-nez v7, :cond_15

    const v8, 0x3ee66666    # 0.45f

    goto :goto_13

    :cond_15
    const/high16 v8, 0x3f800000    # 1.0f

    :goto_13
    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setAlpha(F)V

    .line 151
    invoke-virtual {v2}, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->getAction()Landroid/widget/TextView;

    move-result-object v8

    new-instance v9, Lbr/com/thomas/assistente/DownloadSearchAdapter$$ExternalSyntheticLambda2;

    invoke-direct {v9, v6, v7, v0, v1}, Lbr/com/thomas/assistente/DownloadSearchAdapter$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;Ljava/lang/String;Lbr/com/thomas/assistente/DownloadSearchAdapter;Lbr/com/thomas/assistente/YouTubeSearch$Item;)V

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 183
    invoke-virtual {v2}, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->getRow()Landroid/view/View;

    move-result-object v8

    new-instance v9, Lbr/com/thomas/assistente/DownloadSearchAdapter$$ExternalSyntheticLambda3;

    invoke-direct {v9, v5, v0, v1}, Lbr/com/thomas/assistente/DownloadSearchAdapter$$ExternalSyntheticLambda3;-><init>(ZLbr/com/thomas/assistente/DownloadSearchAdapter;Lbr/com/thomas/assistente/YouTubeSearch$Item;)V

    invoke-virtual {v8, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 184
    invoke-virtual {v2}, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->getRow()Landroid/view/View;

    move-result-object v8

    new-instance v9, Lbr/com/thomas/assistente/DownloadSearchAdapter$$ExternalSyntheticLambda4;

    invoke-direct {v9, v0, v1}, Lbr/com/thomas/assistente/DownloadSearchAdapter$$ExternalSyntheticLambda4;-><init>(Lbr/com/thomas/assistente/DownloadSearchAdapter;Lbr/com/thomas/assistente/YouTubeSearch$Item;)V

    invoke-virtual {v8, v9}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 185
    invoke-virtual {v2}, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->getCheck()Landroid/widget/CheckBox;

    move-result-object v8

    new-instance v9, Lbr/com/thomas/assistente/DownloadSearchAdapter$$ExternalSyntheticLambda5;

    invoke-direct {v9, v0, v1}, Lbr/com/thomas/assistente/DownloadSearchAdapter$$ExternalSyntheticLambda5;-><init>(Lbr/com/thomas/assistente/DownloadSearchAdapter;Lbr/com/thomas/assistente/YouTubeSearch$Item;)V

    invoke-virtual {v8, v9}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 186
    invoke-virtual {v2}, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;->getRow()Landroid/view/View;

    move-result-object v8

    new-instance v9, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    const/4 v10, -0x1

    const/4 v11, -0x2

    invoke-direct {v9, v10, v11}, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;-><init>(II)V

    move-object v10, v9

    .local v10, "$this$onBindViewHolder_u24lambda_u2422\\6":Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
    const/4 v11, 0x0

    .line 187
    .local v11, "$i$a$-apply-DownloadSearchAdapter$onBindViewHolder$8\\6\\186\\0":I
    iget-object v12, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    const/4 v13, 0x6

    invoke-virtual {v12, v13}, Lbr/com/thomas/assistente/MainActivity;->searchDp$app_debug(I)I

    move-result v12

    iput v12, v10, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->bottomMargin:I

    .line 188
    nop

    .line 186
    .end local v10    # "$this$onBindViewHolder_u24lambda_u2422\\6":Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
    .end local v11    # "$i$a$-apply-DownloadSearchAdapter$onBindViewHolder$8\\6\\186\\0":I
    check-cast v9, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v8, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 189
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x388bf68d -> :sswitch_2
        0x2f2382 -> :sswitch_1
        0x5c4d208 -> :sswitch_0
    .end sparse-switch
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 1
    .param p1, "p0"    # Landroid/view/ViewGroup;
    .param p2, "p1"    # I

    .line 15
    invoke-virtual {p0, p1, p2}, Lbr/com/thomas/assistente/DownloadSearchAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object v0
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;
    .locals 21
    .param p1, "parent"    # Landroid/view/ViewGroup;
    .param p2, "viewType"    # I

    move-object/from16 v0, p0

    const-string v1, "parent"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 55
    iget-object v1, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    .line 56
    .local v1, "ctx":Lbr/com/thomas/assistente/MainActivity;
    new-instance v3, Landroid/widget/LinearLayout;

    move-object v4, v1

    check-cast v4, Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v4, v3

    .local v4, "$this$onCreateViewHolder_u24lambda_u240\\1":Landroid/widget/LinearLayout;
    const/4 v5, 0x0

    .line 57
    .local v5, "$i$a$-apply-DownloadSearchAdapter$onCreateViewHolder$row$1\\1\\56\\0":I
    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 58
    const/16 v7, 0x10

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 59
    iget-object v8, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    const/16 v9, 0x40

    invoke-virtual {v8, v9}, Lbr/com/thomas/assistente/MainActivity;->searchDp$app_debug(I)I

    move-result v8

    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 60
    iget-object v8, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    const/4 v9, 0x4

    invoke-virtual {v8, v9}, Lbr/com/thomas/assistente/MainActivity;->searchDp$app_debug(I)I

    move-result v8

    iget-object v10, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    invoke-virtual {v10, v9}, Lbr/com/thomas/assistente/MainActivity;->searchDp$app_debug(I)I

    move-result v10

    iget-object v11, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    invoke-virtual {v11, v9}, Lbr/com/thomas/assistente/MainActivity;->searchDp$app_debug(I)I

    move-result v11

    iget-object v12, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    invoke-virtual {v12, v9}, Lbr/com/thomas/assistente/MainActivity;->searchDp$app_debug(I)I

    move-result v9

    invoke-virtual {v4, v8, v10, v11, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 61
    nop

    .line 56
    .end local v4    # "$this$onCreateViewHolder_u24lambda_u240\\1":Landroid/widget/LinearLayout;
    .end local v5    # "$i$a$-apply-DownloadSearchAdapter$onCreateViewHolder$row$1\\1\\56\\0":I
    nop

    .line 62
    .local v3, "row":Landroid/widget/LinearLayout;
    new-instance v4, Landroid/widget/CheckBox;

    move-object v5, v1

    check-cast v5, Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    move-object v5, v4

    .local v5, "$this$onCreateViewHolder_u24lambda_u241\\2":Landroid/widget/CheckBox;
    const/4 v8, 0x0

    .line 63
    .local v8, "$i$a$-apply-DownloadSearchAdapter$onCreateViewHolder$check$1\\2\\62\\0":I
    sget-object v9, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    move-object v10, v1

    check-cast v10, Landroid/content/Context;

    invoke-virtual {v9, v10}, Lbr/com/thomas/assistente/AppTheme;->accent(Landroid/content/Context;)I

    move-result v9

    invoke-static {v9}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v9

    invoke-virtual {v5, v9}, Landroid/widget/CheckBox;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 64
    const/16 v9, 0x8

    invoke-virtual {v5, v9}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 65
    nop

    .line 62
    .end local v5    # "$this$onCreateViewHolder_u24lambda_u241\\2":Landroid/widget/CheckBox;
    .end local v8    # "$i$a$-apply-DownloadSearchAdapter$onCreateViewHolder$check$1\\2\\62\\0":I
    move-object v13, v4

    .line 66
    .local v13, "check":Landroid/widget/CheckBox;
    move-object v4, v13

    check-cast v4, Landroid/view/View;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v8, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    const/16 v10, 0x24

    invoke-virtual {v8, v10}, Lbr/com/thomas/assistente/MainActivity;->searchDp$app_debug(I)I

    move-result v8

    iget-object v10, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    const/16 v11, 0x30

    invoke-virtual {v10, v11}, Lbr/com/thomas/assistente/MainActivity;->searchDp$app_debug(I)I

    move-result v10

    invoke-direct {v5, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v5, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    new-instance v12, Lbr/com/thomas/assistente/SafeImageView;

    move-object v4, v1

    check-cast v4, Landroid/content/Context;

    invoke-direct {v12, v4}, Lbr/com/thomas/assistente/SafeImageView;-><init>(Landroid/content/Context;)V

    move-object v4, v12

    .local v4, "$this$onCreateViewHolder_u24lambda_u242\\3":Lbr/com/thomas/assistente/SafeImageView;
    const/4 v5, 0x0

    .line 68
    .local v5, "$i$a$-apply-DownloadSearchAdapter$onCreateViewHolder$image$1\\3\\67\\0":I
    sget-object v8, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v8}, Lbr/com/thomas/assistente/SafeImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 69
    iget-object v8, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    sget-object v10, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    move-object v11, v1

    check-cast v11, Landroid/content/Context;

    invoke-virtual {v10, v11}, Lbr/com/thomas/assistente/AppTheme;->surface(Landroid/content/Context;)I

    move-result v10

    sget-object v11, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    move-object v14, v1

    check-cast v14, Landroid/content/Context;

    const/4 v15, 0x0

    const/4 v7, 0x2

    invoke-static {v11, v14, v6, v7, v15}, Lbr/com/thomas/assistente/AppTheme;->coverRadius$default(Lbr/com/thomas/assistente/AppTheme;Landroid/content/Context;ZILjava/lang/Object;)I

    move-result v11

    invoke-virtual {v8, v10, v11}, Lbr/com/thomas/assistente/MainActivity;->searchRoundBg$app_debug(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    check-cast v8, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4, v8}, Lbr/com/thomas/assistente/SafeImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 70
    const/4 v8, 0x1

    invoke-virtual {v4, v8}, Lbr/com/thomas/assistente/SafeImageView;->setClipToOutline(Z)V

    .line 71
    nop

    .line 67
    .end local v4    # "$this$onCreateViewHolder_u24lambda_u242\\3":Lbr/com/thomas/assistente/SafeImageView;
    .end local v5    # "$i$a$-apply-DownloadSearchAdapter$onCreateViewHolder$image$1\\3\\67\\0":I
    nop

    .line 72
    .local v12, "image":Lbr/com/thomas/assistente/SafeImageView;
    new-instance v4, Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;

    move-object v5, v1

    check-cast v5, Landroid/content/Context;

    invoke-direct {v4, v5}, Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;-><init>(Landroid/content/Context;)V

    move-object v5, v4

    .local v5, "$this$onCreateViewHolder_u24lambda_u243\\4":Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;
    const/4 v10, 0x0

    .line 73
    .local v10, "$i$a$-apply-DownloadSearchAdapter$onCreateViewHolder$previewMark$1\\4\\72\\0":I
    invoke-virtual {v5, v9}, Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;->setVisibility(I)V

    .line 74
    iget-object v11, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    const/high16 v14, -0x67000000

    const/16 v15, 0x28

    invoke-virtual {v11, v14, v15}, Lbr/com/thomas/assistente/MainActivity;->searchRoundBg$app_debug(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    check-cast v11, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v5, v11}, Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 75
    nop

    .line 72
    .end local v5    # "$this$onCreateViewHolder_u24lambda_u243\\4":Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;
    .end local v10    # "$i$a$-apply-DownloadSearchAdapter$onCreateViewHolder$previewMark$1\\4\\72\\0":I
    move-object/from16 v18, v4

    .line 76
    .local v18, "previewMark":Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;
    new-instance v4, Landroid/widget/FrameLayout;

    move-object v5, v1

    check-cast v5, Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 77
    .local v4, "imageFrame":Landroid/widget/FrameLayout;
    move-object v5, v12

    check-cast v5, Landroid/view/View;

    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v10, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    check-cast v10, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v4, v5, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    move-object/from16 v5, v18

    check-cast v5, Landroid/view/View;

    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    check-cast v10, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v4, v5, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 79
    move-object v5, v4

    check-cast v5, Landroid/view/View;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v11, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    const/16 v14, 0x38

    invoke-virtual {v11, v14}, Lbr/com/thomas/assistente/MainActivity;->searchDp$app_debug(I)I

    move-result v11

    iget-object v15, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    invoke-virtual {v15, v14}, Lbr/com/thomas/assistente/MainActivity;->searchDp$app_debug(I)I

    move-result v14

    invoke-direct {v10, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v10, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v3, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 80
    new-instance v5, Landroid/widget/LinearLayout;

    move-object v10, v1

    check-cast v10, Landroid/content/Context;

    invoke-direct {v5, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v10, v5

    .local v10, "$this$onCreateViewHolder_u24lambda_u244\\5":Landroid/widget/LinearLayout;
    const/4 v11, 0x0

    .line 81
    .local v11, "$i$a$-apply-DownloadSearchAdapter$onCreateViewHolder$info$1\\5\\80\\0":I
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 82
    const/16 v14, 0x10

    invoke-virtual {v10, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 83
    iget-object v14, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    const/16 v15, 0xc

    invoke-virtual {v14, v15}, Lbr/com/thomas/assistente/MainActivity;->searchDp$app_debug(I)I

    move-result v14

    iget-object v15, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    invoke-virtual {v15, v9}, Lbr/com/thomas/assistente/MainActivity;->searchDp$app_debug(I)I

    move-result v15

    invoke-virtual {v10, v14, v6, v15, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 84
    nop

    .line 80
    .end local v10    # "$this$onCreateViewHolder_u24lambda_u244\\5":Landroid/widget/LinearLayout;
    .end local v11    # "$i$a$-apply-DownloadSearchAdapter$onCreateViewHolder$info$1\\5\\80\\0":I
    nop

    .line 85
    .local v5, "info":Landroid/widget/LinearLayout;
    new-instance v14, Landroid/widget/TextView;

    move-object v10, v1

    check-cast v10, Landroid/content/Context;

    invoke-direct {v14, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v10, v14

    .local v10, "$this$onCreateViewHolder_u24lambda_u245\\6":Landroid/widget/TextView;
    const/4 v11, 0x0

    .line 86
    .local v11, "$i$a$-apply-DownloadSearchAdapter$onCreateViewHolder$title$1\\6\\85\\0":I
    const/high16 v15, 0x41700000    # 15.0f

    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setTextSize(F)V

    .line 87
    sget-object v15, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    move-object v9, v1

    check-cast v9, Landroid/content/Context;

    invoke-virtual {v15, v9}, Lbr/com/thomas/assistente/AppTheme;->textPrimary(Landroid/content/Context;)I

    move-result v9

    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 88
    sget-object v9, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    move-object v15, v1

    check-cast v15, Landroid/content/Context;

    invoke-virtual {v9, v15}, Lbr/com/thomas/assistente/AppTheme;->font(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 89
    invoke-virtual {v10, v7}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 90
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v10, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 91
    nop

    .line 85
    .end local v10    # "$this$onCreateViewHolder_u24lambda_u245\\6":Landroid/widget/TextView;
    .end local v11    # "$i$a$-apply-DownloadSearchAdapter$onCreateViewHolder$title$1\\6\\85\\0":I
    nop

    .line 92
    .local v14, "title":Landroid/widget/TextView;
    new-instance v15, Landroid/widget/TextView;

    move-object v7, v1

    check-cast v7, Landroid/content/Context;

    invoke-direct {v15, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v7, v15

    .local v7, "$this$onCreateViewHolder_u24lambda_u246\\7":Landroid/widget/TextView;
    const/4 v9, 0x0

    .line 93
    .local v9, "$i$a$-apply-DownloadSearchAdapter$onCreateViewHolder$detail$1\\7\\92\\0":I
    const/high16 v10, 0x41400000    # 12.0f

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 94
    sget-object v10, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    move-object v11, v1

    check-cast v11, Landroid/content/Context;

    invoke-virtual {v10, v11}, Lbr/com/thomas/assistente/AppTheme;->textSecondary(Landroid/content/Context;)I

    move-result v10

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 95
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 96
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 97
    nop

    .line 92
    .end local v7    # "$this$onCreateViewHolder_u24lambda_u246\\7":Landroid/widget/TextView;
    .end local v9    # "$i$a$-apply-DownloadSearchAdapter$onCreateViewHolder$detail$1\\7\\92\\0":I
    nop

    .line 98
    .local v15, "detail":Landroid/widget/TextView;
    move-object v7, v14

    check-cast v7, Landroid/view/View;

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 99
    move-object v7, v15

    check-cast v7, Landroid/view/View;

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 100
    move-object v7, v5

    check-cast v7, Landroid/view/View;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v8, v6, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    check-cast v8, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v3, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 101
    new-instance v6, Landroid/widget/ProgressBar;

    move-object v7, v1

    check-cast v7, Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    move-object v7, v6

    .line 194
    .local v7, "$this$onCreateViewHolder_u24lambda_u247\\8":Landroid/widget/ProgressBar;
    const/4 v8, 0x0

    .line 101
    .local v8, "$i$a$-apply-DownloadSearchAdapter$onCreateViewHolder$spinner$1\\8\\101\\0":I
    const/16 v9, 0x8

    invoke-virtual {v7, v9}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 102
    .end local v7    # "$this$onCreateViewHolder_u24lambda_u247\\8":Landroid/widget/ProgressBar;
    .end local v8    # "$i$a$-apply-DownloadSearchAdapter$onCreateViewHolder$spinner$1\\8\\101\\0":I
    .local v6, "spinner":Landroid/widget/ProgressBar;
    new-instance v7, Landroid/widget/TextView;

    move-object v8, v1

    check-cast v8, Landroid/content/Context;

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v8, v7

    .local v8, "$this$onCreateViewHolder_u24lambda_u248\\9":Landroid/widget/TextView;
    const/4 v9, 0x0

    .line 103
    .local v9, "$i$a$-apply-DownloadSearchAdapter$onCreateViewHolder$action$1\\9\\102\\0":I
    const/16 v10, 0x11

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 104
    const/high16 v11, 0x41980000    # 19.0f

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 105
    sget-object v11, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    move-object v10, v1

    check-cast v10, Landroid/content/Context;

    invoke-virtual {v11, v10}, Lbr/com/thomas/assistente/AppTheme;->accent(Landroid/content/Context;)I

    move-result v10

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 106
    iget-object v10, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    sget-object v11, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    move-object/from16 v20, v1

    .end local v1    # "ctx":Lbr/com/thomas/assistente/MainActivity;
    .local v20, "ctx":Lbr/com/thomas/assistente/MainActivity;
    move-object/from16 v1, v20

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v11, v1}, Lbr/com/thomas/assistente/AppTheme;->surface(Landroid/content/Context;)I

    move-result v1

    const/16 v11, 0x28

    invoke-virtual {v10, v1, v11}, Lbr/com/thomas/assistente/MainActivity;->searchRoundBg$app_debug(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 107
    const-string v1, "Baixar"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 108
    nop

    .line 102
    .end local v8    # "$this$onCreateViewHolder_u24lambda_u248\\9":Landroid/widget/TextView;
    .end local v9    # "$i$a$-apply-DownloadSearchAdapter$onCreateViewHolder$action$1\\9\\102\\0":I
    nop

    .line 109
    .local v7, "action":Landroid/widget/TextView;
    move-object v1, v6

    check-cast v1, Landroid/view/View;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v9, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    const/16 v10, 0x26

    invoke-virtual {v9, v10}, Lbr/com/thomas/assistente/MainActivity;->searchDp$app_debug(I)I

    move-result v9

    iget-object v11, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    invoke-virtual {v11, v10}, Lbr/com/thomas/assistente/MainActivity;->searchDp$app_debug(I)I

    move-result v10

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v8, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v3, v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 110
    move-object v1, v7

    check-cast v1, Landroid/view/View;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v9, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    const/16 v10, 0x2a

    invoke-virtual {v9, v10}, Lbr/com/thomas/assistente/MainActivity;->searchDp$app_debug(I)I

    move-result v9

    iget-object v11, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    invoke-virtual {v11, v10}, Lbr/com/thomas/assistente/MainActivity;->searchDp$app_debug(I)I

    move-result v10

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v8, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v3, v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 111
    new-instance v1, Landroid/widget/ProgressBar;

    move-object/from16 v8, v20

    check-cast v8, Landroid/content/Context;

    invoke-direct {v1, v8}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    move-object v8, v1

    .line 194
    .local v8, "$this$onCreateViewHolder_u24lambda_u249\\10":Landroid/widget/ProgressBar;
    const/4 v9, 0x0

    .line 111
    .local v9, "$i$a$-apply-DownloadSearchAdapter$onCreateViewHolder$loading$1\\10\\111\\0":I
    const/16 v10, 0x8

    invoke-virtual {v8, v10}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 112
    .end local v8    # "$this$onCreateViewHolder_u24lambda_u249\\10":Landroid/widget/ProgressBar;
    .end local v9    # "$i$a$-apply-DownloadSearchAdapter$onCreateViewHolder$loading$1\\10\\111\\0":I
    .local v1, "loading":Landroid/widget/ProgressBar;
    move-object v8, v1

    check-cast v8, Landroid/view/View;

    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v10, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    const/16 v11, 0x16

    invoke-virtual {v10, v11}, Lbr/com/thomas/assistente/MainActivity;->searchDp$app_debug(I)I

    move-result v10

    move-object/from16 v16, v1

    .end local v1    # "loading":Landroid/widget/ProgressBar;
    .local v16, "loading":Landroid/widget/ProgressBar;
    iget-object v1, v0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->activity:Lbr/com/thomas/assistente/MainActivity;

    invoke-virtual {v1, v11}, Lbr/com/thomas/assistente/MainActivity;->searchDp$app_debug(I)I

    move-result v1

    const/16 v11, 0x11

    invoke-direct {v9, v10, v1, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    check-cast v9, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v4, v8, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    new-instance v10, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;

    move-object v11, v3

    check-cast v11, Landroid/view/View;

    move-object/from16 v17, v6

    move-object/from16 v19, v16

    move-object/from16 v16, v7

    .end local v6    # "spinner":Landroid/widget/ProgressBar;
    .end local v7    # "action":Landroid/widget/TextView;
    .local v16, "action":Landroid/widget/TextView;
    .local v17, "spinner":Landroid/widget/ProgressBar;
    .local v19, "loading":Landroid/widget/ProgressBar;
    invoke-direct/range {v10 .. v19}, Lbr/com/thomas/assistente/DownloadSearchAdapter$ResultHolder;-><init>(Landroid/view/View;Lbr/com/thomas/assistente/SafeImageView;Landroid/widget/CheckBox;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Lbr/com/thomas/assistente/DownloadSearchAdapter$SoundBarsView;Landroid/widget/ProgressBar;)V

    return-object v10
.end method

.method public final setItems(Ljava/util/List;)V
    .locals 1
    .param p1, "value"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/YouTubeSearch$Item;",
            ">;)V"
        }
    .end annotation

    const-string v0, "value"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    iput-object p1, p0, Lbr/com/thomas/assistente/DownloadSearchAdapter;->items:Ljava/util/List;

    invoke-virtual {p0}, Lbr/com/thomas/assistente/DownloadSearchAdapter;->notifyDataSetChanged()V

    return-void
.end method
