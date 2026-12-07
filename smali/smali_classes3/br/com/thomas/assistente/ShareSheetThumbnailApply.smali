.class public Lbr/com/thomas/assistente/ShareSheetThumbnailApply;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "ShareSheetThumbnailApply.java"

.field private final image:Landroid/widget/ImageView;
.field private final bitmap:Landroid/graphics/Bitmap;

.method public constructor <init>(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V
    .locals 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    :try_start_0
    iput-object p1, p0, Lbr/com/thomas/assistente/ShareSheetThumbnailApply;->image:Landroid/widget/ImageView;
    iput-object p2, p0, Lbr/com/thomas/assistente/ShareSheetThumbnailApply;->bitmap:Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    return-void
.end method

.method public run()V
    .locals 12
    :try_start_0
    iget-object v0, p0, Lbr/com/thomas/assistente/ShareSheetThumbnailApply;->image:Landroid/widget/ImageView;
    iget-object v1, p0, Lbr/com/thomas/assistente/ShareSheetThumbnailApply;->bitmap:Landroid/graphics/Bitmap;
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    return-void
.end method
