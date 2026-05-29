.class Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1;
.super Landroid/support/v17/leanback/widget/GuidedActionsStylist;
.source "FilterActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->onCreateActionsStylist()Landroid/support/v17/leanback/widget/GuidedActionsStylist;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1;->this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;

    invoke-direct {p0}, Landroid/support/v17/leanback/widget/GuidedActionsStylist;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    .line 106
    invoke-super {p0, p1, p2}, Landroid/support/v17/leanback/widget/GuidedActionsStylist;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 108
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1;->getActionsGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p2

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->setFocusable(Z)V

    .line 109
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1;->getActionsGridView()Landroid/support/v17/leanback/widget/VerticalGridView;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/support/v17/leanback/widget/VerticalGridView;->setFocusableInTouchMode(Z)V

    const p2, 0x7f0a0112

    .line 110
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1$1;-><init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a0135

    .line 117
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1$2;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1$2;-><init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method public onProvideLayoutId()I
    .locals 1

    const v0, 0x7f0c002f

    return v0
.end method
