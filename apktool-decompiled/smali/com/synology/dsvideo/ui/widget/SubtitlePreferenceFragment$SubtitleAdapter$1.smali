.class Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter$1;
.super Ljava/lang/Object;
.source "SubtitlePreferenceFragment.java"

# interfaces
.implements Lcom/synology/dsvideo/PlayControlHelper$DownloadSubtitleListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;->onItemClick(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;

.field final synthetic val$itemToDownload:Lcom/synology/dsvideo/model/SubtitleSearchItem;

.field final synthetic val$subItem:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;Lcom/synology/dsvideo/model/SubtitleSearchItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 251
    iput-object p1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter$1;->this$1:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;

    iput-object p2, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter$1;->val$subItem:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;

    iput-object p3, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter$1;->val$itemToDownload:Lcom/synology/dsvideo/model/SubtitleSearchItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDownloadFail(Ljava/lang/Exception;)V
    .locals 1

    .line 262
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter$1;->val$subItem:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;

    const/4 v0, 0x0

    iput v0, p1, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;->downloadState:I

    .line 263
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter$1;->this$1:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;

    iget-object p1, p1, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;->this$0:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->access$200(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;)Landroid/support/v7/widget/RecyclerView$Adapter;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    return-void
.end method

.method public onSubtitleDownload(Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;)V
    .locals 2

    .line 253
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter$1;->val$subItem:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;

    const/4 v1, 0x2

    iput v1, v0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;->downloadState:I

    .line 254
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter$1;->val$subItem:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;->getId()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;->value:Ljava/lang/String;

    .line 255
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter$1;->val$itemToDownload:Lcom/synology/dsvideo/model/SubtitleSearchItem;

    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/model/SubtitleSearchItem;->setSubtitleV2Vo(Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;)V

    .line 256
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter$1;->val$itemToDownload:Lcom/synology/dsvideo/model/SubtitleSearchItem;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/model/SubtitleSearchItem;->setIsDownloaded(Z)V

    .line 257
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter$1;->this$1:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;

    iget-object p1, p1, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;->this$0:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->access$400(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object p1

    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter$1;->val$itemToDownload:Lcom/synology/dsvideo/model/SubtitleSearchItem;

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/PlayControlHelper;->setSelectedSubtitleAndSavePlayback(Lcom/synology/dsvideo/model/SubtitleItem;)V

    .line 258
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter$1;->this$1:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;

    iget-object p1, p1, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;->this$0:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->access$200(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;)Landroid/support/v7/widget/RecyclerView$Adapter;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    return-void
.end method
