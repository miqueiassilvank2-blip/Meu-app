.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda224;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/ProgressDialog;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Landroid/app/ProgressDialog;ILjava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda224;->f$0:Landroid/app/ProgressDialog;

    iput p2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda224;->f$1:I

    iput-object p3, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda224;->f$2:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda224;->f$0:Landroid/app/ProgressDialog;

    iget v1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda224;->f$1:I

    iget-object v2, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda224;->f$2:Ljava/util/List;

    invoke-static {v0, v1, v2}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$K2l5Pm2riSL6Bg9meLpmuU2Gcfg(Landroid/app/ProgressDialog;ILjava/util/List;)V

    return-void
.end method
