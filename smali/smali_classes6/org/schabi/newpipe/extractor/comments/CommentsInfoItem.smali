.class public Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;
.super Lorg/schabi/newpipe/extractor/InfoItem;
.source "CommentsInfoItem.java"


# static fields
.field public static final NO_LIKE_COUNT:I = -0x1

.field public static final NO_STREAM_POSITION:I = -0x1

.field public static final UNKNOWN_REPLY_COUNT:I = -0x1


# instance fields
.field private commentId:Ljava/lang/String;

.field private commentText:Lorg/schabi/newpipe/extractor/stream/Description;
    .annotation runtime Ljavax/annotation/Nonnull;
    .end annotation
.end field

.field private creatorReply:Z

.field private heartedByUploader:Z

.field private isChannelOwner:Z

.field private isEdited:Z

.field private likeCount:I

.field private pinned:Z

.field private replies:Lorg/schabi/newpipe/extractor/Page;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private replyCount:I

.field private streamPosition:I

.field private textualLikeCount:Ljava/lang/String;

.field private textualUploadDate:Ljava/lang/String;

.field private uploadDate:Lorg/schabi/newpipe/extractor/localization/DateWrapper;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private uploaderAvatars:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/schabi/newpipe/extractor/Image;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nonnull;
    .end annotation
.end field

.field private uploaderName:Ljava/lang/String;

.field private uploaderUrl:Ljava/lang/String;

.field private uploaderVerified:Z


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1, "serviceId"    # I
    .param p2, "url"    # Ljava/lang/String;
    .param p3, "name"    # Ljava/lang/String;

    .line 45
    sget-object v0, Lorg/schabi/newpipe/extractor/InfoItem$InfoType;->COMMENT:Lorg/schabi/newpipe/extractor/InfoItem$InfoType;

    invoke-direct {p0, v0, p1, p2, p3}, Lorg/schabi/newpipe/extractor/InfoItem;-><init>(Lorg/schabi/newpipe/extractor/InfoItem$InfoType;ILjava/lang/String;Ljava/lang/String;)V

    .line 16
    sget-object v0, Lorg/schabi/newpipe/extractor/stream/Description;->EMPTY_DESCRIPTION:Lorg/schabi/newpipe/extractor/stream/Description;

    iput-object v0, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->commentText:Lorg/schabi/newpipe/extractor/stream/Description;

    .line 19
    nop

    .line 20
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object v0, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->uploaderAvatars:Ljava/util/List;

    .line 46
    return-void
.end method


# virtual methods
.method public getCommentId()Ljava/lang/String;
    .locals 1

    .line 49
    iget-object v0, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->commentId:Ljava/lang/String;

    return-object v0
.end method

.method public getCommentText()Lorg/schabi/newpipe/extractor/stream/Description;
    .locals 1
    .annotation runtime Ljavax/annotation/Nonnull;
    .end annotation

    .line 58
    iget-object v0, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->commentText:Lorg/schabi/newpipe/extractor/stream/Description;

    return-object v0
.end method

.method public getLikeCount()I
    .locals 1

    .line 112
    iget v0, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->likeCount:I

    return v0
.end method

.method public getReplies()Lorg/schabi/newpipe/extractor/Page;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 179
    iget-object v0, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->replies:Lorg/schabi/newpipe/extractor/Page;

    return-object v0
.end method

.method public getReplyCount()I
    .locals 1

    .line 170
    iget v0, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->replyCount:I

    return v0
.end method

.method public getStreamPosition()I
    .locals 1

    .line 162
    iget v0, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->streamPosition:I

    return v0
.end method

.method public getTextualLikeCount()Ljava/lang/String;
    .locals 1

    .line 120
    iget-object v0, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->textualLikeCount:Ljava/lang/String;

    return-object v0
.end method

.method public getTextualUploadDate()Ljava/lang/String;
    .locals 1

    .line 91
    iget-object v0, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->textualUploadDate:Ljava/lang/String;

    return-object v0
.end method

.method public getUploadDate()Lorg/schabi/newpipe/extractor/localization/DateWrapper;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 100
    iget-object v0, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->uploadDate:Lorg/schabi/newpipe/extractor/localization/DateWrapper;

    return-object v0
.end method

.method public getUploaderAvatars()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/schabi/newpipe/extractor/Image;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nonnull;
    .end annotation

    .line 75
    iget-object v0, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->uploaderAvatars:Ljava/util/List;

    return-object v0
.end method

.method public getUploaderName()Ljava/lang/String;
    .locals 1

    .line 66
    iget-object v0, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->uploaderName:Ljava/lang/String;

    return-object v0
.end method

.method public getUploaderUrl()Ljava/lang/String;
    .locals 1

    .line 83
    iget-object v0, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->uploaderUrl:Ljava/lang/String;

    return-object v0
.end method

.method public hasCreatorReply()Z
    .locals 1

    .line 196
    iget-boolean v0, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->creatorReply:Z

    return v0
.end method

.method public isChannelOwner()Z
    .locals 1

    .line 187
    iget-boolean v0, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->isChannelOwner:Z

    return v0
.end method

.method public isEdited()Z
    .locals 1

    .line 204
    iget-boolean v0, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->isEdited:Z

    return v0
.end method

.method public isHeartedByUploader()Z
    .locals 1

    .line 132
    iget-boolean v0, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->heartedByUploader:Z

    return v0
.end method

.method public isPinned()Z
    .locals 1

    .line 136
    iget-boolean v0, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->pinned:Z

    return v0
.end method

.method public isUploaderVerified()Z
    .locals 1

    .line 148
    iget-boolean v0, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->uploaderVerified:Z

    return v0
.end method

.method public setChannelOwner(Z)V
    .locals 0
    .param p1, "channelOwner"    # Z

    .line 183
    iput-boolean p1, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->isChannelOwner:Z

    .line 184
    return-void
.end method

.method public setCommentId(Ljava/lang/String;)V
    .locals 0
    .param p1, "commentId"    # Ljava/lang/String;

    .line 53
    iput-object p1, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->commentId:Ljava/lang/String;

    .line 54
    return-void
.end method

.method public setCommentText(Lorg/schabi/newpipe/extractor/stream/Description;)V
    .locals 0
    .param p1, "commentText"    # Lorg/schabi/newpipe/extractor/stream/Description;
        .annotation runtime Ljavax/annotation/Nonnull;
        .end annotation
    .end param

    .line 62
    iput-object p1, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->commentText:Lorg/schabi/newpipe/extractor/stream/Description;

    .line 63
    return-void
.end method

.method public setCreatorReply(Z)V
    .locals 0
    .param p1, "creatorReply"    # Z

    .line 192
    iput-boolean p1, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->creatorReply:Z

    .line 193
    return-void
.end method

.method public setEdited(Z)V
    .locals 0
    .param p1, "edited"    # Z

    .line 200
    iput-boolean p1, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->isEdited:Z

    .line 201
    return-void
.end method

.method public setHeartedByUploader(Z)V
    .locals 0
    .param p1, "isHeartedByUploader"    # Z

    .line 128
    iput-boolean p1, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->heartedByUploader:Z

    .line 129
    return-void
.end method

.method public setLikeCount(I)V
    .locals 0
    .param p1, "likeCount"    # I

    .line 116
    iput p1, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->likeCount:I

    .line 117
    return-void
.end method

.method public setPinned(Z)V
    .locals 0
    .param p1, "pinned"    # Z

    .line 140
    iput-boolean p1, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->pinned:Z

    .line 141
    return-void
.end method

.method public setReplies(Lorg/schabi/newpipe/extractor/Page;)V
    .locals 0
    .param p1, "replies"    # Lorg/schabi/newpipe/extractor/Page;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    .line 174
    iput-object p1, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->replies:Lorg/schabi/newpipe/extractor/Page;

    .line 175
    return-void
.end method

.method public setReplyCount(I)V
    .locals 0
    .param p1, "replyCount"    # I

    .line 166
    iput p1, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->replyCount:I

    .line 167
    return-void
.end method

.method public setStreamPosition(I)V
    .locals 0
    .param p1, "streamPosition"    # I

    .line 152
    iput p1, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->streamPosition:I

    .line 153
    return-void
.end method

.method public setTextualLikeCount(Ljava/lang/String;)V
    .locals 0
    .param p1, "textualLikeCount"    # Ljava/lang/String;

    .line 124
    iput-object p1, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->textualLikeCount:Ljava/lang/String;

    .line 125
    return-void
.end method

.method public setTextualUploadDate(Ljava/lang/String;)V
    .locals 0
    .param p1, "textualUploadDate"    # Ljava/lang/String;

    .line 95
    iput-object p1, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->textualUploadDate:Ljava/lang/String;

    .line 96
    return-void
.end method

.method public setUploadDate(Lorg/schabi/newpipe/extractor/localization/DateWrapper;)V
    .locals 0
    .param p1, "uploadDate"    # Lorg/schabi/newpipe/extractor/localization/DateWrapper;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    .line 104
    iput-object p1, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->uploadDate:Lorg/schabi/newpipe/extractor/localization/DateWrapper;

    .line 105
    return-void
.end method

.method public setUploaderAvatars(Ljava/util/List;)V
    .locals 0
    .param p1    # Ljava/util/List;
        .annotation runtime Ljavax/annotation/Nonnull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/schabi/newpipe/extractor/Image;",
            ">;)V"
        }
    .end annotation

    .line 79
    .local p1, "uploaderAvatars":Ljava/util/List;, "Ljava/util/List<Lorg/schabi/newpipe/extractor/Image;>;"
    iput-object p1, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->uploaderAvatars:Ljava/util/List;

    .line 80
    return-void
.end method

.method public setUploaderName(Ljava/lang/String;)V
    .locals 0
    .param p1, "uploaderName"    # Ljava/lang/String;

    .line 70
    iput-object p1, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->uploaderName:Ljava/lang/String;

    .line 71
    return-void
.end method

.method public setUploaderUrl(Ljava/lang/String;)V
    .locals 0
    .param p1, "uploaderUrl"    # Ljava/lang/String;

    .line 87
    iput-object p1, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->uploaderUrl:Ljava/lang/String;

    .line 88
    return-void
.end method

.method public setUploaderVerified(Z)V
    .locals 0
    .param p1, "uploaderVerified"    # Z

    .line 144
    iput-boolean p1, p0, Lorg/schabi/newpipe/extractor/comments/CommentsInfoItem;->uploaderVerified:Z

    .line 145
    return-void
.end method
