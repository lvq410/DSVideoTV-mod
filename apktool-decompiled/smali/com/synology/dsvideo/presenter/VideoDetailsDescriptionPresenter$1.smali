.class Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$1;
.super Ljava/lang/Object;
.source "VideoDetailsDescriptionPresenter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter;->onBindViewHolder(Landroid/support/v17/leanback/widget/Presenter$ViewHolder;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter;

.field final synthetic val$movie:Lcom/synology/dsvideo/model/VideoItem;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter;Lcom/synology/dsvideo/model/VideoItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 110
    iput-object p1, p0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$1;->this$0:Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter;

    iput-object p2, p0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$1;->val$movie:Lcom/synology/dsvideo/model/VideoItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 112
    iget-object p1, p0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$1;->this$0:Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter;

    invoke-static {p1}, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter;->access$000(Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter;)Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$Callbacks;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 113
    iget-object p1, p0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$1;->this$0:Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter;

    invoke-static {p1}, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter;->access$000(Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter;)Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$Callbacks;

    move-result-object p1

    iget-object v0, p0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$1;->val$movie:Lcom/synology/dsvideo/model/VideoItem;

    invoke-interface {p1, v0}, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$Callbacks;->onReadMore(Lcom/synology/dsvideo/model/VideoItem;)V

    :cond_0
    return-void
.end method
