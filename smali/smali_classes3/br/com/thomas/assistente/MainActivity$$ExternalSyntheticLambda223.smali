.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda223;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/ProgressDialog;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Landroid/app/ProgressDialog;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda223;->f$0:Landroid/app/ProgressDialog;

    iput-object p2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda223;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda223;->f$0:Landroid/app/ProgressDialog;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda223;->f$1:Ljava/util/List;

    invoke-static {v0, v1}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$IH58Oc32Aog5dii84h-Y3UbebCk(Landroid/app/ProgressDialog;Ljava/util/List;)V

    return-void
.end method
