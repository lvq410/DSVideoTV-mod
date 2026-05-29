.class Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1;
.super Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;
.source "FilterActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->onCreateActionsStylist()Landroid/support/v17/leanback/widget/GuidedActionsStylist;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;)V
    .locals 0

    .line 250
    iput-object p1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1;->this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;

    invoke-direct {p0}, Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 5

    .line 261
    invoke-super {p0, p1, p2}, Lcom/synology/dsvideo/ui/widget/CustomGuidedActionsStylist;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 263
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1;->getActionsGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p2

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->setFocusable(Z)V

    .line 264
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1;->getActionsGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->setFocusableInTouchMode(Z)V

    .line 265
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1;->getActionsGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p2

    invoke-virtual {p2}, Landroid/support/v17/leanback/widget/VerticalGridView;->requestFocus()Z

    const p2, 0x7f0a00a3

    .line 267
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const v1, 0x7f0a00a4

    .line 268
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 269
    iget-object v2, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1;->this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;

    const v3, 0x7f0a009e

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/synology/dsvideo/leanback/widget/CustomCheckableImageView;

    invoke-static {v2, v3}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->access$102(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;Lcom/synology/dsvideo/leanback/widget/CustomCheckableImageView;)Lcom/synology/dsvideo/leanback/widget/CustomCheckableImageView;

    .line 272
    new-instance v2, Landroid/util/TypedValue;

    invoke-direct {v2}, Landroid/util/TypedValue;-><init>()V

    .line 273
    iget-object v3, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1;->this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;

    invoke-virtual {v3}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    invoke-virtual {v3}, Landroid/support/v4/app/FragmentActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    const v4, 0x101021a

    invoke-virtual {v3, v4, v2, v0}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 274
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1;->this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    iget v2, v2, Landroid/util/TypedValue;->resourceId:I

    invoke-static {v0, v2}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 276
    :goto_0
    iget-object v2, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1;->this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;

    invoke-static {v2}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->access$100(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;)Lcom/synology/dsvideo/leanback/widget/CustomCheckableImageView;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/synology/dsvideo/leanback/widget/CustomCheckableImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 277
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1;->this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->access$100(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;)Lcom/synology/dsvideo/leanback/widget/CustomCheckableImageView;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/synology/dsvideo/leanback/widget/CustomCheckableImageView;->setVisibility(I)V

    .line 278
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1;->this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->access$200(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;)V

    .line 279
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 280
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1;->this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->access$300(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 281
    new-instance v0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1$1;-><init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method public onProvideItemLayoutId()I
    .locals 1

    const v0, 0x7f0c0039

    return v0
.end method

.method public onProvideLayoutId()I
    .locals 1

    const v0, 0x7f0c002e

    return v0
.end method
