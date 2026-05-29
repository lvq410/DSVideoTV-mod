.class Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1$1;
.super Ljava/lang/Object;
.source "FilterActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1;)V
    .locals 0

    .line 281
    iput-object p1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1$1;->this$1:Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 283
    iget-object p1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1$1;->this$1:Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1;

    iget-object p1, p1, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1;->this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->access$100(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;)Lcom/synology/dsvideo/leanback/widget/CustomCheckableImageView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/leanback/widget/CustomCheckableImageView;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 284
    iget-object p1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1$1;->this$1:Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1;

    iget-object p1, p1, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1;->this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->access$400(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;)V

    goto :goto_0

    .line 286
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1$1;->this$1:Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1;

    iget-object p1, p1, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment$1;->this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;->access$500(Lcom/synology/dsvideo/ui/FilterActivity$FilterContentFragment;)V

    :goto_0
    return-void
.end method
