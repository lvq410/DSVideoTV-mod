.class Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1$1;
.super Ljava/lang/Object;
.source "FilterActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1;)V
    .locals 0

    .line 110
    iput-object p1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1$1;->this$1:Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 112
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1$1;->this$1:Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1;

    iget-object v0, v0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1;->this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/synology/dsvideo/ui/FilterVideosActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 113
    iget-object v0, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1$1;->this$1:Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1;

    iget-object v0, v0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1;->this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Landroid/support/v4/util/Pair;

    invoke-static {v0, v1}, Landroid/support/v4/app/ActivityOptionsCompat;->makeSceneTransitionAnimation(Landroid/app/Activity;[Landroid/support/v4/util/Pair;)Landroid/support/v4/app/ActivityOptionsCompat;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/ActivityOptionsCompat;->toBundle()Landroid/os/Bundle;

    move-result-object v0

    .line 114
    iget-object v1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1$1;->this$1:Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1;

    iget-object v1, v1, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1;->this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;

    invoke-virtual {v1, p1, v0}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    return-void
.end method
