.class Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$1;
.super Ljava/lang/Object;
.source "SubtitlePreferenceFragment.java"

# interfaces
.implements Lcom/synology/dsvideo/PlayControlHelper$SearchSubtitleListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->searchSubtitle()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$1;->this$0:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSearchFail(Ljava/lang/Exception;)V
    .locals 1

    .line 108
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$1;->this$0:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->access$002(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;Z)Z

    .line 109
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$1;->this$0:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->access$200(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;)Landroid/support/v7/widget/RecyclerView$Adapter;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v7/widget/RecyclerView$Adapter;->notifyDataSetChanged()V

    return-void
.end method

.method public onSubtitleSearch(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/model/SubtitleSearchItem;",
            ">;)V"
        }
    .end annotation

    .line 99
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$1;->this$0:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->access$002(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;Z)Z

    .line 100
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$1;->this$0:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->access$100(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;)V

    return-void
.end method
