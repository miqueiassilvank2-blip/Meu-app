.class public final synthetic Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda138;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lbr/com/thomas/assistente/Track;


# direct methods
.method public synthetic constructor <init>(Lbr/com/thomas/assistente/Track;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda138;->f$0:Lbr/com/thomas/assistente/Track;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$$ExternalSyntheticLambda138;->f$0:Lbr/com/thomas/assistente/Track;

    check-cast p1, Lbr/com/thomas/assistente/Track;

    invoke-static {v0, p1}, Lbr/com/thomas/assistente/MainActivity;->$r8$lambda$0xoNMavg3j7AsYEEEhR9T2EUuzE(Lbr/com/thomas/assistente/Track;Lbr/com/thomas/assistente/Track;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
