.class final Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lbr/com/thomas/assistente/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "CollectionAdapter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lbr/com/thomas/assistente/MainActivity$CollectionHolder;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\nbr/com/thomas/assistente/MainActivity$CollectionAdapter\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,6841:1\n1#2:6842\n1869#3,2:6843\n*S KotlinDebug\n*F\n+ 1 MainActivity.kt\nbr/com/thomas/assistente/MainActivity$CollectionAdapter\n*L\n2340#1:6843,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\u0008\u0082\u0004\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0014\u0010\u000e\u001a\u00020\u000f2\u000c\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0011J\u0018\u0010\u0012\u001a\u00020\u00022\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u0016H\u0016J\u0008\u0010\u0017\u001a\u00020\u0016H\u0016J\u0018\u0010\u0018\u001a\u00020\u000f2\u0006\u0010\u0019\u001a\u00020\u00022\u0006\u0010\u001a\u001a\u00020\u0016H\u0016R\u0014\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0008\u001a\u00020\tX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\n\u0010\u000b\"\u0004\u0008\u000c\u0010\r\u00a8\u0006\u001b"
    }
    d2 = {
        "Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
        "Lbr/com/thomas/assistente/MainActivity$CollectionHolder;",
        "<init>",
        "(Lbr/com/thomas/assistente/MainActivity;)V",
        "items",
        "",
        "Lbr/com/thomas/assistente/MainActivity$LibraryCollection;",
        "albumsMode",
        "",
        "getAlbumsMode",
        "()Z",
        "setAlbumsMode",
        "(Z)V",
        "submit",
        "",
        "values",
        "",
        "onCreateViewHolder",
        "parent",
        "Landroid/view/ViewGroup;",
        "viewType",
        "",
        "getItemCount",
        "onBindViewHolder",
        "holder",
        "position",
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
.field private albumsMode:Z

.field private final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/MainActivity$LibraryCollection;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lbr/com/thomas/assistente/MainActivity;


# direct methods
.method public static synthetic $r8$lambda$Rowiok-DampTJqvd0MYvaQFbG3s(Lbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/MainActivity$LibraryCollection;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->onBindViewHolder$lambda$11(Lbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/MainActivity$LibraryCollection;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lbr/com/thomas/assistente/MainActivity;)V
    .locals 1
    .param p1, "this$0"    # Lbr/com/thomas/assistente/MainActivity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2301
    iput-object p1, p0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 2302
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->items:Ljava/util/List;

    .line 2301
    return-void
.end method

.method private static final onBindViewHolder$lambda$11(Lbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/MainActivity$LibraryCollection;Landroid/view/View;)V
    .locals 2
    .param p0, "this$0"    # Lbr/com/thomas/assistente/MainActivity;
    .param p1, "$item"    # Lbr/com/thomas/assistente/MainActivity$LibraryCollection;
    .param p2, "it"    # Landroid/view/View;

    .line 2341
    invoke-static {p0}, Lbr/com/thomas/assistente/MainActivity;->access$saveListPosition(Lbr/com/thomas/assistente/MainActivity;)V

    invoke-virtual {p1}, Lbr/com/thomas/assistente/MainActivity$LibraryCollection;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lbr/com/thomas/assistente/MainActivity$LibraryCollection;->getTracks()Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    invoke-static {p0, v0}, Lbr/com/thomas/assistente/MainActivity;->access$setOpenedCollection$p(Lbr/com/thomas/assistente/MainActivity;Lkotlin/Pair;)V

    invoke-virtual {p1}, Lbr/com/thomas/assistente/MainActivity$LibraryCollection;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lbr/com/thomas/assistente/MainActivity$LibraryCollection;->getTracks()Ljava/util/List;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lbr/com/thomas/assistente/MainActivity;->access$renderCollectionDetail(Lbr/com/thomas/assistente/MainActivity;Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public final getAlbumsMode()Z
    .locals 1

    .line 2303
    iget-boolean v0, p0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->albumsMode:Z

    return v0
.end method

.method public getItemCount()I
    .locals 1

    .line 2314
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 1
    .param p1, "p0"    # Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .param p2, "p1"    # I

    .line 2301
    move-object v0, p1

    check-cast v0, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;

    invoke-virtual {p0, v0, p2}, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->onBindViewHolder(Lbr/com/thomas/assistente/MainActivity$CollectionHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lbr/com/thomas/assistente/MainActivity$CollectionHolder;I)V
    .locals 17
    .param p1, "holder"    # Lbr/com/thomas/assistente/MainActivity$CollectionHolder;
    .param p2, "position"    # I

    move-object/from16 v0, p0

    const-string v1, "holder"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2316
    iget-object v1, v0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->items:Ljava/util/List;

    move/from16 v3, p2

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lbr/com/thomas/assistente/MainActivity$LibraryCollection;

    .line 2317
    .local v1, "item":Lbr/com/thomas/assistente/MainActivity$LibraryCollection;
    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getRow()Landroid/widget/LinearLayout;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 2318
    iget-boolean v4, v0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->albumsMode:Z

    const v5, -0xddddd8

    const/4 v10, 0x0

    const/4 v11, 0x6

    const/4 v12, 0x2

    const/4 v13, 0x1

    const/4 v14, 0x0

    if-eqz v4, :cond_4

    .line 2319
    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getRow()Landroid/widget/LinearLayout;

    move-result-object v4

    invoke-virtual {v4, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getRow()Landroid/widget/LinearLayout;

    move-result-object v4

    iget-object v15, v0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v15, v11}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v15

    iget-object v8, v0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v8, v11}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v8

    const/16 v16, 0x4

    iget-object v9, v0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v9, v11}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v9

    iget-object v11, v0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    const/16 v7, 0xa

    invoke-static {v11, v7}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v7

    invoke-virtual {v4, v15, v8, v9, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getRow()Landroid/widget/LinearLayout;

    move-result-object v4

    iget-object v7, v0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v7}, Lbr/com/thomas/assistente/MainActivity;->access$rowTouchBackground(Lbr/com/thomas/assistente/MainActivity;)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2320
    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getCover()Landroid/widget/ImageView;

    move-result-object v4

    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iget-object v8, v0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    move-object v9, v7

    .local v9, "$this$onBindViewHolder_u24lambda_u245\\1":Landroid/graphics/drawable/GradientDrawable;
    const/4 v11, 0x0

    .line 2321
    .local v11, "$i$a$-apply-MainActivity$CollectionAdapter$onBindViewHolder$1\\1\\2320\\0":I
    invoke-virtual {v9, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2322
    sget-object v5, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    move-object v15, v8

    check-cast v15, Landroid/content/Context;

    invoke-virtual {v5, v15}, Lbr/com/thomas/assistente/AppTheme;->coverBorder(Landroid/content/Context;)I

    move-result v5

    if-ne v5, v13, :cond_0

    invoke-static {v8, v12}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v5

    const v6, 0x66ffffff

    invoke-virtual {v9, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 2323
    :cond_0
    sget-object v5, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    invoke-virtual {v5, v15}, Lbr/com/thomas/assistente/AppTheme;->coverBorder(Landroid/content/Context;)I

    move-result v5

    if-ne v5, v12, :cond_1

    invoke-static {v8, v12}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v5

    sget-object v6, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    invoke-virtual {v6, v15}, Lbr/com/thomas/assistente/AppTheme;->accent(Landroid/content/Context;)I

    move-result v6

    invoke-virtual {v9, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 2324
    :cond_1
    sget-object v5, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    invoke-static {v5, v15, v14, v12, v10}, Lbr/com/thomas/assistente/AppTheme;->coverRadius$default(Lbr/com/thomas/assistente/AppTheme;Landroid/content/Context;ZILjava/lang/Object;)I

    move-result v5

    if-gez v5, :cond_2

    const v5, 0x461c3c00    # 9999.0f

    goto :goto_0

    :cond_2
    sget-object v5, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    invoke-static {v5, v15, v14, v12, v10}, Lbr/com/thomas/assistente/AppTheme;->coverRadius$default(Lbr/com/thomas/assistente/AppTheme;Landroid/content/Context;ZILjava/lang/Object;)I

    move-result v5

    invoke-static {v8, v5}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v5

    int-to-float v5, v5

    :goto_0
    invoke-virtual {v9, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2325
    nop

    .line 2320
    .end local v9    # "$this$onBindViewHolder_u24lambda_u245\\1":Landroid/graphics/drawable/GradientDrawable;
    .end local v11    # "$i$a$-apply-MainActivity$CollectionAdapter$onBindViewHolder$1\\1\\2320\\0":I
    check-cast v7, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4, v7}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2326
    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getCover()Landroid/widget/ImageView;

    move-result-object v4

    iget-object v5, v0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    sget-object v6, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    iget-object v7, v0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    check-cast v7, Landroid/content/Context;

    invoke-static {v6, v7, v14, v12, v10}, Lbr/com/thomas/assistente/AppTheme;->coverRadius$default(Lbr/com/thomas/assistente/AppTheme;Landroid/content/Context;ZILjava/lang/Object;)I

    move-result v6

    invoke-static {v5, v6}, Lbr/com/thomas/assistente/MainActivity;->access$roundedOutline(Lbr/com/thomas/assistente/MainActivity;I)Lbr/com/thomas/assistente/MainActivity$roundedOutline$1;

    move-result-object v5

    check-cast v5, Landroid/view/ViewOutlineProvider;

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getCover()Landroid/widget/ImageView;

    move-result-object v4

    invoke-virtual {v4, v13}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getCover()Landroid/widget/ImageView;

    move-result-object v4

    iget-object v5, v0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    sget-object v6, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    iget-object v7, v0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    check-cast v7, Landroid/content/Context;

    invoke-virtual {v6, v7}, Lbr/com/thomas/assistente/AppTheme;->coverShadow(Landroid/content/Context;)I

    move-result v6

    mul-int/lit8 v6, v6, 0x4

    invoke-static {v5, v6}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setElevation(F)V

    .line 2327
    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getRow()Landroid/widget/LinearLayout;

    move-result-object v4

    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getCover()Landroid/widget/ImageView;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v7, v0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    const/16 v8, 0x9c

    invoke-static {v7, v8}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v7

    const/4 v8, -0x1

    invoke-direct {v6, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v4, v5, v14, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 2328
    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getRow()Landroid/widget/LinearLayout;

    move-result-object v4

    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getLabels()Landroid/widget/LinearLayout;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v6, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v7, v0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    .line 6842
    move-object v8, v6

    .local v8, "$this$onBindViewHolder_u24lambda_u246\\2":Landroid/widget/LinearLayout$LayoutParams;
    const/4 v9, 0x0

    .line 2328
    .local v9, "$i$a$-apply-MainActivity$CollectionAdapter$onBindViewHolder$2\\2\\2328\\0":I
    move/from16 v10, v16

    invoke-static {v7, v10}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v11

    const/16 v15, 0x8

    invoke-static {v7, v15}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v15

    invoke-static {v7, v10}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v7

    invoke-virtual {v8, v11, v15, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .end local v8    # "$this$onBindViewHolder_u24lambda_u246\\2":Landroid/widget/LinearLayout$LayoutParams;
    .end local v9    # "$i$a$-apply-MainActivity$CollectionAdapter$onBindViewHolder$2\\2\\2328\\0":I
    sget-object v7, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v4, v5, v13, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 2329
    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getTitle()Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v1}, Lbr/com/thomas/assistente/MainActivity$LibraryCollection;->getSubtitle()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getSubtitle()Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v1}, Lbr/com/thomas/assistente/MainActivity$LibraryCollection;->getTracks()Ljava/util/List;

    move-result-object v5

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lbr/com/thomas/assistente/Track;

    if-eqz v5, :cond_3

    invoke-virtual {v5}, Lbr/com/thomas/assistente/Track;->getArtist()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_3

    goto :goto_1

    :cond_3
    const-string v5, "Desconhecido"

    :goto_1
    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_2

    .line 2331
    :cond_4
    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getRow()Landroid/widget/LinearLayout;

    move-result-object v4

    invoke-virtual {v4, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getRow()Landroid/widget/LinearLayout;

    move-result-object v4

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getRow()Landroid/widget/LinearLayout;

    move-result-object v4

    iget-object v6, v0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v6, v11}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v6

    iget-object v7, v0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    const/16 v15, 0x8

    invoke-static {v7, v15}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v7

    iget-object v8, v0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v8, v11}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v8

    iget-object v9, v0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-static {v9, v15}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v9

    invoke-virtual {v4, v6, v7, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2332
    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getCover()Landroid/widget/ImageView;

    move-result-object v4

    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 6842
    move-object v7, v6

    .local v7, "$this$onBindViewHolder_u24lambda_u247\\3":Landroid/graphics/drawable/GradientDrawable;
    const/4 v8, 0x0

    .line 2332
    .local v8, "$i$a$-apply-MainActivity$CollectionAdapter$onBindViewHolder$3\\3\\2332\\0":I
    invoke-virtual {v7, v13}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {v7, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .end local v7    # "$this$onBindViewHolder_u24lambda_u247\\3":Landroid/graphics/drawable/GradientDrawable;
    .end local v8    # "$i$a$-apply-MainActivity$CollectionAdapter$onBindViewHolder$3\\3\\2332\\0":I
    check-cast v6, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4, v6}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2333
    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getRow()Landroid/widget/LinearLayout;

    move-result-object v4

    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getCover()Landroid/widget/ImageView;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v7, v0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    sget-object v8, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    iget-object v9, v0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    check-cast v9, Landroid/content/Context;

    invoke-virtual {v8, v9}, Lbr/com/thomas/assistente/AppTheme;->coverSizeList(Landroid/content/Context;)I

    move-result v8

    invoke-static {v7, v8}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v7

    iget-object v8, v0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    sget-object v9, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    iget-object v10, v0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    check-cast v10, Landroid/content/Context;

    invoke-virtual {v9, v10}, Lbr/com/thomas/assistente/AppTheme;->coverSizeList(Landroid/content/Context;)I

    move-result v9

    invoke-static {v8, v9}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v8

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v4, v5, v14, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 2334
    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getRow()Landroid/widget/LinearLayout;

    move-result-object v4

    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getLabels()Landroid/widget/LinearLayout;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, -0x2

    invoke-direct {v6, v14, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iget-object v7, v0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    .line 6842
    move-object v8, v6

    .local v8, "$this$onBindViewHolder_u24lambda_u248\\4":Landroid/widget/LinearLayout$LayoutParams;
    const/4 v9, 0x0

    .line 2334
    .local v9, "$i$a$-apply-MainActivity$CollectionAdapter$onBindViewHolder$4\\4\\2334\\0":I
    const/16 v10, 0xe

    invoke-static {v7, v10}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v7

    iput v7, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .end local v8    # "$this$onBindViewHolder_u24lambda_u248\\4":Landroid/widget/LinearLayout$LayoutParams;
    .end local v9    # "$i$a$-apply-MainActivity$CollectionAdapter$onBindViewHolder$4\\4\\2334\\0":I
    sget-object v7, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v4, v5, v13, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 2335
    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getTitle()Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v1}, Lbr/com/thomas/assistente/MainActivity$LibraryCollection;->getTitle()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getSubtitle()Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v1}, Lbr/com/thomas/assistente/MainActivity$LibraryCollection;->getSubtitle()Ljava/lang/String;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2337
    :goto_2
    invoke-virtual {v1}, Lbr/com/thomas/assistente/MainActivity$LibraryCollection;->getTracks()Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lbr/com/thomas/assistente/Track;

    if-eqz v4, :cond_5

    iget-object v5, v0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    .line 6842
    .local v4, "it\\5":Lbr/com/thomas/assistente/Track;
    const/4 v6, 0x0

    .line 2337
    .local v6, "$i$a$-let-MainActivity$CollectionAdapter$onBindViewHolder$5\\5\\2337\\0":I
    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getCover()Landroid/widget/ImageView;

    move-result-object v7

    invoke-static {v5, v4, v7}, Lbr/com/thomas/assistente/MainActivity;->access$loadCover(Lbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/Track;Landroid/widget/ImageView;)V

    .line 2338
    .end local v4    # "it\\5":Lbr/com/thomas/assistente/Track;
    .end local v6    # "$i$a$-let-MainActivity$CollectionAdapter$onBindViewHolder$5\\5\\2337\\0":I
    :cond_5
    iget-object v4, v0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getRow()Landroid/widget/LinearLayout;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    invoke-static {v4, v5}, Lbr/com/thomas/assistente/MainActivity;->access$applyWallpaperTextShadow(Lbr/com/thomas/assistente/MainActivity;Landroid/view/View;)V

    .line 2339
    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getRow()Landroid/widget/LinearLayout;

    move-result-object v4

    new-instance v5, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    const/4 v7, -0x2

    const/4 v8, -0x1

    invoke-direct {v5, v8, v7}, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;-><init>(II)V

    check-cast v5, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2340
    const/4 v10, 0x4

    new-array v4, v10, [Landroid/view/View;

    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getCover()Landroid/widget/ImageView;

    move-result-object v5

    aput-object v5, v4, v14

    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getLabels()Landroid/widget/LinearLayout;

    move-result-object v5

    aput-object v5, v4, v13

    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getTitle()Landroid/widget/TextView;

    move-result-object v5

    aput-object v5, v4, v12

    const/4 v5, 0x3

    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getSubtitle()Landroid/widget/TextView;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$forEach\\6":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 6843
    .local v5, "$i$f$forEach\\6\\2340":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element\\6":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Landroid/view/View;

    .local v8, "it\\7":Landroid/view/View;
    const/4 v9, 0x0

    .line 2340
    .local v9, "$i$a$-forEach-MainActivity$CollectionAdapter$onBindViewHolder$6\\7\\6843\\0":I
    invoke-virtual {v8, v14}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v8, v14}, Landroid/view/View;->setFocusable(Z)V

    .line 6843
    .end local v8    # "it\\7":Landroid/view/View;
    .end local v9    # "$i$a$-forEach-MainActivity$CollectionAdapter$onBindViewHolder$6\\7\\6843\\0":I
    nop

    .end local v7    # "element\\6":Ljava/lang/Object;
    goto :goto_3

    .line 6844
    :cond_6
    nop

    .line 2341
    .end local v4    # "$this$forEach\\6":Ljava/lang/Iterable;
    .end local v5    # "$i$f$forEach\\6\\2340":I
    invoke-virtual {v2}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;->getRow()Landroid/widget/LinearLayout;

    move-result-object v4

    iget-object v5, v0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    new-instance v6, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v6, v5, v1}, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter$$ExternalSyntheticLambda0;-><init>(Lbr/com/thomas/assistente/MainActivity;Lbr/com/thomas/assistente/MainActivity$LibraryCollection;)V

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2342
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 1
    .param p1, "p0"    # Landroid/view/ViewGroup;
    .param p2, "p1"    # I

    .line 2301
    invoke-virtual {p0, p1, p2}, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lbr/com/thomas/assistente/MainActivity$CollectionHolder;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object v0
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lbr/com/thomas/assistente/MainActivity$CollectionHolder;
    .locals 11
    .param p1, "parent"    # Landroid/view/ViewGroup;
    .param p2, "viewType"    # I

    const-string v0, "parent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2306
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    move-object v2, v0

    .line 6842
    .local v2, "$this$onCreateViewHolder_u24lambda_u240\\1":Landroid/widget/LinearLayout;
    const/4 v3, 0x0

    .line 2306
    .local v3, "$i$a$-apply-MainActivity$CollectionAdapter$onCreateViewHolder$row$1\\1\\2306\\0":I
    const/16 v4, 0x40

    invoke-static {v1, v4}, Lbr/com/thomas/assistente/MainActivity;->access$dp(Lbr/com/thomas/assistente/MainActivity;I)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    invoke-static {v1}, Lbr/com/thomas/assistente/MainActivity;->access$rowTouchBackground(Lbr/com/thomas/assistente/MainActivity;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .end local v2    # "$this$onCreateViewHolder_u24lambda_u240\\1":Landroid/widget/LinearLayout;
    .end local v3    # "$i$a$-apply-MainActivity$CollectionAdapter$onCreateViewHolder$row$1\\1\\2306\\0":I
    move-object v6, v0

    .line 2307
    .local v6, "row":Landroid/widget/LinearLayout;
    new-instance v0, Lbr/com/thomas/assistente/SafeImageView;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Lbr/com/thomas/assistente/SafeImageView;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    move-object v2, v0

    .line 6842
    .local v2, "$this$onCreateViewHolder_u24lambda_u241\\2":Lbr/com/thomas/assistente/SafeImageView;
    const/4 v3, 0x0

    .line 2307
    .local v3, "$i$a$-apply-MainActivity$CollectionAdapter$onCreateViewHolder$cover$1\\2\\2307\\0":I
    sget-object v5, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v5}, Lbr/com/thomas/assistente/SafeImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-virtual {v2, v4}, Lbr/com/thomas/assistente/SafeImageView;->setClipToOutline(Z)V

    const v5, -0xddddd8

    const/16 v7, 0x10

    invoke-static {v1, v5, v7}, Lbr/com/thomas/assistente/MainActivity;->access$roundBg(Lbr/com/thomas/assistente/MainActivity;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v1}, Lbr/com/thomas/assistente/SafeImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2308
    .end local v2    # "$this$onCreateViewHolder_u24lambda_u241\\2":Lbr/com/thomas/assistente/SafeImageView;
    .end local v3    # "$i$a$-apply-MainActivity$CollectionAdapter$onCreateViewHolder$cover$1\\2\\2307\\0":I
    .local v0, "cover":Lbr/com/thomas/assistente/SafeImageView;
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    check-cast v1, Landroid/content/Context;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v1, v8

    .line 6842
    .local v1, "$this$onCreateViewHolder_u24lambda_u242\\3":Landroid/widget/LinearLayout;
    const/4 v2, 0x0

    .line 2308
    .local v2, "$i$a$-apply-MainActivity$CollectionAdapter$onCreateViewHolder$labels$1\\3\\2308\\0":I
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2309
    .end local v1    # "$this$onCreateViewHolder_u24lambda_u242\\3":Landroid/widget/LinearLayout;
    .end local v2    # "$i$a$-apply-MainActivity$CollectionAdapter$onCreateViewHolder$labels$1\\3\\2308\\0":I
    .local v8, "labels":Landroid/widget/LinearLayout;
    new-instance v9, Landroid/widget/TextView;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    check-cast v1, Landroid/content/Context;

    invoke-direct {v9, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    move-object v2, v9

    .line 6842
    .local v2, "$this$onCreateViewHolder_u24lambda_u243\\4":Landroid/widget/TextView;
    const/4 v3, 0x0

    .line 2309
    .local v3, "$i$a$-apply-MainActivity$CollectionAdapter$onCreateViewHolder$title$1\\4\\2309\\0":I
    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v5, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v5, v1}, Lbr/com/thomas/assistente/AppTheme;->textPrimary(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2310
    .end local v2    # "$this$onCreateViewHolder_u24lambda_u243\\4":Landroid/widget/TextView;
    .end local v3    # "$i$a$-apply-MainActivity$CollectionAdapter$onCreateViewHolder$title$1\\4\\2309\\0":I
    .local v9, "title":Landroid/widget/TextView;
    new-instance v10, Landroid/widget/TextView;

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    check-cast v1, Landroid/content/Context;

    invoke-direct {v10, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->this$0:Lbr/com/thomas/assistente/MainActivity;

    move-object v2, v10

    .line 6842
    .local v2, "$this$onCreateViewHolder_u24lambda_u244\\5":Landroid/widget/TextView;
    const/4 v3, 0x0

    .line 2310
    .local v3, "$i$a$-apply-MainActivity$CollectionAdapter$onCreateViewHolder$subtitle$1\\5\\2310\\0":I
    const/high16 v5, 0x41500000    # 13.0f

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v5, Lbr/com/thomas/assistente/AppTheme;->INSTANCE:Lbr/com/thomas/assistente/AppTheme;

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v5, v1}, Lbr/com/thomas/assistente/AppTheme;->textSecondary(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2311
    .end local v2    # "$this$onCreateViewHolder_u24lambda_u244\\5":Landroid/widget/TextView;
    .end local v3    # "$i$a$-apply-MainActivity$CollectionAdapter$onCreateViewHolder$subtitle$1\\5\\2310\\0":I
    .local v10, "subtitle":Landroid/widget/TextView;
    move-object v1, v9

    check-cast v1, Landroid/view/View;

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v1, v10

    check-cast v1, Landroid/view/View;

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2312
    new-instance v5, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;

    move-object v7, v0

    check-cast v7, Landroid/widget/ImageView;

    invoke-direct/range {v5 .. v10}, Lbr/com/thomas/assistente/MainActivity$CollectionHolder;-><init>(Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-object v5
.end method

.method public final setAlbumsMode(Z)V
    .locals 0
    .param p1, "<set-?>"    # Z

    .line 2303
    iput-boolean p1, p0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->albumsMode:Z

    return-void
.end method

.method public final submit(Ljava/util/List;)V
    .locals 2
    .param p1, "values"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lbr/com/thomas/assistente/MainActivity$LibraryCollection;",
            ">;)V"
        }
    .end annotation

    const-string v0, "values"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2304
    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->items:Ljava/util/List;

    move-object v1, p1

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {p0}, Lbr/com/thomas/assistente/MainActivity$CollectionAdapter;->notifyDataSetChanged()V

    return-void
.end method
