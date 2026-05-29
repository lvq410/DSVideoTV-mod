.class public Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;
.super Landroid/support/v7/widget/RecyclerView$ViewHolder;
.source "SubtitlePreferenceFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ViewHolder"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder$OnItemClickListener;
    }
.end annotation


# instance fields
.field private final mContainer:Landroid/view/ViewGroup;

.field private final mListener:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder$OnItemClickListener;

.field private final mProgressBar:Landroid/widget/ProgressBar;

.field private final mTitleView:Landroid/widget/TextView;

.field private final mWidgetView:Landroid/widget/RadioButton;


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder$OnItemClickListener;)V
    .locals 2

    .line 292
    invoke-direct {p0, p1}, Landroid/support/v7/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a012e

    .line 293
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;->mProgressBar:Landroid/widget/ProgressBar;

    const v0, 0x7f0a0043

    .line 294
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;->mWidgetView:Landroid/widget/RadioButton;

    const v0, 0x7f0a0055

    .line 295
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;->mContainer:Landroid/view/ViewGroup;

    const v1, 0x1020016

    .line 296
    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;->mTitleView:Landroid/widget/TextView;

    .line 297
    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 298
    iput-object p2, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;->mListener:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder$OnItemClickListener;

    return-void
.end method


# virtual methods
.method public getContainer()Landroid/view/ViewGroup;
    .locals 1

    .line 314
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;->mContainer:Landroid/view/ViewGroup;

    return-object v0
.end method

.method public getProgressBar()Landroid/widget/ProgressBar;
    .locals 1

    .line 302
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;->mProgressBar:Landroid/widget/ProgressBar;

    return-object v0
.end method

.method public getTitleView()Landroid/widget/TextView;
    .locals 1

    .line 310
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;->mTitleView:Landroid/widget/TextView;

    return-object v0
.end method

.method public getWidgetView()Landroid/widget/RadioButton;
    .locals 1

    .line 306
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;->mWidgetView:Landroid/widget/RadioButton;

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 319
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;->mListener:Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder$OnItemClickListener;

    invoke-interface {p1, p0}, Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder$OnItemClickListener;->onItemClick(Lcom/synology/dsvideo/ui/widget/SubtitlePreferenceFragment$ViewHolder;)V

    return-void
.end method
