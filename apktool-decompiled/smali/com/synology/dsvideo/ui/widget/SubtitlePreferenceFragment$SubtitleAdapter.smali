.class public Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;
.super Landroid/support/v7/widget/RecyclerView$Adapter;
.source "SubtitlePreferenceFragment.java"

# interfaces
.implements Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SubtitleAdapter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/support/v7/widget/RecyclerView$Adapter<",
        "Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;",
        ">;",
        "Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder$OnItemClickListener;"
    }
.end annotation


# instance fields
.field private final mSubItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;


# direct methods
.method public constructor <init>(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;",
            ">;)V"
        }
    .end annotation

    .line 165
    iput-object p1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;->this$0:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;

    invoke-direct {p0}, Landroid/support/v7/widget/RecyclerView$Adapter;-><init>()V

    .line 166
    iput-object p2, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;->mSubItems:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 216
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;->mSubItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroid/support/v7/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 161
    check-cast p1, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;->onBindViewHolder(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;I)V
    .locals 5

    .line 179
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;->mSubItems:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;

    .line 180
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;->getWidgetView()Landroid/widget/RadioButton;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setVisibility(I)V

    .line 181
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;->getProgressBar()Landroid/widget/ProgressBar;

    move-result-object v0

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 182
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;->getWidgetView()Landroid/widget/RadioButton;

    move-result-object v0

    iget-object v3, p2, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;->value:Ljava/lang/String;

    iget-object v4, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;->this$0:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;

    invoke-static {v4}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->access$300(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 183
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;->getTitleView()Landroid/widget/TextView;

    move-result-object v0

    iget-object v3, p2, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;->title:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 185
    iget v0, p2, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;->type:I

    const/4 v3, 0x2

    if-eq v0, v3, :cond_3

    const/4 v3, 0x3

    if-eq v0, v3, :cond_1

    if-eq v0, v2, :cond_0

    goto :goto_0

    .line 209
    :cond_0
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;->getWidgetView()Landroid/widget/RadioButton;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/widget/RadioButton;->setVisibility(I)V

    goto :goto_0

    .line 197
    :cond_1
    iget p2, p2, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;->downloadState:I

    const/4 v0, 0x1

    if-eq p2, v0, :cond_2

    goto :goto_0

    .line 201
    :cond_2
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;->getWidgetView()Landroid/widget/RadioButton;

    move-result-object p2

    invoke-virtual {p2, v2}, Landroid/widget/RadioButton;->setVisibility(I)V

    .line 202
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;->getProgressBar()Landroid/widget/ProgressBar;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_0

    .line 191
    :cond_3
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;->getWidgetView()Landroid/widget/RadioButton;

    move-result-object p2

    invoke-virtual {p2, v2}, Landroid/widget/RadioButton;->setVisibility(I)V

    .line 192
    iget-object p2, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;->this$0:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;

    invoke-static {p2}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->access$000(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 193
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;->getProgressBar()Landroid/widget/ProgressBar;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :cond_4
    :goto_0
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroid/support/v7/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 161
    invoke-virtual {p0, p1, p2}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;
    .locals 2

    .line 171
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c00ac

    const/4 v1, 0x0

    .line 172
    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 174
    new-instance p2, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;

    invoke-direct {p2, p1, p0}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;-><init>(Landroid/view/View;Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder$OnItemClickListener;)V

    return-object p2
.end method

.method public onItemClick(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;)V
    .locals 7

    .line 221
    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;->getAdapterPosition()I

    move-result p1

    .line 222
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;->mSubItems:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;

    .line 223
    iget v0, p1, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;->type:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    return-void

    .line 227
    :cond_0
    iget v0, p1, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;->type:I

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    const/4 v2, 0x1

    if-eq v0, v2, :cond_6

    const/4 v3, 0x2

    if-eq v0, v3, :cond_5

    const/4 v4, 0x3

    if-eq v0, v4, :cond_1

    goto/16 :goto_0

    .line 241
    :cond_1
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;->this$0:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->access$400(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->getSearchSubs()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/synology/dsvideo/model/SubtitleSearchItem;

    .line 242
    iget-object v5, p1, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;->value:Ljava/lang/String;

    invoke-virtual {v4}, Lcom/synology/dsvideo/model/SubtitleSearchItem;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    move-object v1, v4

    :cond_3
    if-eqz v1, :cond_9

    .line 248
    iget v0, p1, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;->downloadState:I

    if-nez v0, :cond_4

    .line 250
    iput v2, p1, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;->downloadState:I

    .line 251
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;->this$0:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->access$400(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object v0

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/SubtitleSearchItem;->getSubtitleSearchObject()Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;

    move-result-object v2

    new-instance v3, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter$1;

    invoke-direct {v3, p0, p1, v1}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter$1;-><init>(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;Lcom/synology/dsvideo/model/SubtitleSearchItem;)V

    invoke-virtual {v0, v2, v3}, Lcom/synology/dsvideo/PlayControlHelper;->downloadSubtitle(Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;Lcom/synology/dsvideo/PlayControlHelper$DownloadSubtitleListener;)V

    goto :goto_0

    .line 266
    :cond_4
    iget p1, p1, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;->downloadState:I

    if-ne p1, v3, :cond_9

    .line 267
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;->this$0:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->access$400(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/synology/dsvideo/PlayControlHelper;->setSelectedSubtitleAndSavePlayback(Lcom/synology/dsvideo/model/SubtitleItem;)V

    goto :goto_0

    .line 272
    :cond_5
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;->this$0:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->access$500(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;)V

    goto :goto_0

    .line 232
    :cond_6
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;->this$0:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->access$400(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->getSubtitleItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/dsvideo/model/SubtitleItem;

    .line 233
    invoke-virtual {v1}, Lcom/synology/dsvideo/model/SubtitleItem;->getId()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p1, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubItem;->value:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 234
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;->this$0:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->access$400(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/synology/dsvideo/PlayControlHelper;->setSelectedSubtitleAndSavePlayback(Lcom/synology/dsvideo/model/SubtitleItem;)V

    goto :goto_0

    .line 229
    :cond_8
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;->this$0:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->access$400(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/synology/dsvideo/PlayControlHelper;->setSelectedSubtitleAndSavePlayback(Lcom/synology/dsvideo/model/SubtitleItem;)V

    .line 275
    :cond_9
    :goto_0
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;->this$0:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->getPreference()Landroid/support/v7/preference/DialogPreference;

    move-result-object p1

    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;->this$0:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;->access$400(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->getSelectedSubtitleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/support/v7/preference/DialogPreference;->setSummary(Ljava/lang/CharSequence;)V

    .line 276
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$SubtitleAdapter;->notifyDataSetChanged()V

    return-void
.end method
