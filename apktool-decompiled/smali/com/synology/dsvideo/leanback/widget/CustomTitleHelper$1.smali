.class Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper$1;
.super Ljava/lang/Object;
.source "CustomTitleHelper.java"

# interfaces
.implements Landroid/support/v17/leanback/widget/BrowseFrameLayout$OnFocusSearchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper$1;->this$0:Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusSearch(Landroid/view/View;I)Landroid/view/View;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper$1;->this$0:Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->access$000(Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;)Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    move-result-object v0

    if-eq p1, v0, :cond_0

    const/16 v0, 0x21

    if-ne p2, v0, :cond_0

    .line 49
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper$1;->this$0:Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->access$000(Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;)Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    move-result-object p1

    return-object p1

    .line 51
    :cond_0
    invoke-static {p1}, Landroid/support/v4/view/ViewCompat;->getLayoutDirection(Landroid/view/View;)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    const/16 p1, 0x11

    goto :goto_1

    :cond_2
    const/16 p1, 0x42

    .line 54
    :goto_1
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper$1;->this$0:Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->access$000(Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;)Lcom/synology/dsvideo/leanback/widget/CustomTitleView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/leanback/widget/CustomTitleView;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_3

    const/16 v0, 0x82

    if-eq p2, v0, :cond_4

    :cond_3
    if-ne p2, p1, :cond_5

    .line 55
    :cond_4
    iget-object p1, p0, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper$1;->this$0:Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;->access$100(Lcom/synology/dsvideo/leanback/widget/CustomTitleHelper;)Landroid/view/ViewGroup;

    move-result-object p1

    return-object p1

    :cond_5
    const/4 p1, 0x0

    return-object p1
.end method
