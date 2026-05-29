.class Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$2;
.super Ljava/lang/Object;
.source "VideoDetailsDescriptionPresenter.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$vh:Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter;Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 130
    iput-object p1, p0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$2;->this$0:Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter;

    iput-object p2, p0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$2;->val$vh:Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 132
    iget-object v0, p0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$2;->val$vh:Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;

    iget-object v0, v0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mSummary:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$2;->val$vh:Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;

    iget-object v1, v1, Lcom/synology/dsvideo/presenter/VideoDetailsDescriptionPresenter$ViewHolder;->mSummary:Landroid/widget/TextView;

    invoke-static {v1}, Lcom/synology/dsvideo/Utils;->hasTextViewEllipsized(Landroid/widget/TextView;)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setFocusable(Z)V

    return-void
.end method
