.class public Lorg/schabi/newpipe/extractor/exceptions/SignInConfirmNotBotException;
.super Lorg/schabi/newpipe/extractor/exceptions/ParsingException;
.source "SignInConfirmNotBotException.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0
    .param p1, "message"    # Ljava/lang/String;

    .line 9
    invoke-direct {p0, p1}, Lorg/schabi/newpipe/extractor/exceptions/ParsingException;-><init>(Ljava/lang/String;)V

    .line 10
    return-void
.end method
