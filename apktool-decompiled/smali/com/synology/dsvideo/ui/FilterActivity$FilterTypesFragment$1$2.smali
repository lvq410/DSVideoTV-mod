.class Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1$2;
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

    .line 117
    iput-object p1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1$2;->this$1:Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 119
    invoke-static {}, Lcom/synology/dsvideo/data/FilterShareData;->getInstance()Lcom/synology/dsvideo/data/FilterShareData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/data/FilterShareData;->getLibrary()Lcom/synology/dsvideo/model/vo/Library;

    move-result-object p1

    .line 120
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/Library;->getFilterData()Lcom/synology/dsvideo/model/FilterData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/FilterData;->resetFilters()V

    .line 121
    iget-object p1, p0, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1$2;->this$1:Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1;

    iget-object p1, p1, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment$1;->this$0:Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;->access$000(Lcom/synology/dsvideo/ui/FilterActivity$FilterTypesFragment;)V

    return-void
.end method
