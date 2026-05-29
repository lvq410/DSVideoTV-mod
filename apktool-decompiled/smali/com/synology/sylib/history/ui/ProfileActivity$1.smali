.class Lcom/synology/sylib/history/ui/ProfileActivity$1;
.super Ljava/lang/Object;
.source "ProfileActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/sylib/history/ui/ProfileActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/sylib/history/ui/ProfileActivity;


# direct methods
.method constructor <init>(Lcom/synology/sylib/history/ui/ProfileActivity;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lcom/synology/sylib/history/ui/ProfileActivity$1;->this$0:Lcom/synology/sylib/history/ui/ProfileActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 101
    iget-object p1, p0, Lcom/synology/sylib/history/ui/ProfileActivity$1;->this$0:Lcom/synology/sylib/history/ui/ProfileActivity;

    invoke-static {p1}, Lcom/synology/sylib/history/ui/ProfileActivity;->access$000(Lcom/synology/sylib/history/ui/ProfileActivity;)Lcom/synology/sylib/history/ui/ProfileListAdapter;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/synology/sylib/history/ui/ProfileListAdapter;->getItem(I)Lcom/synology/sylib/history/ui/ProfileModel;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 102
    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileModel;->getType()Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;

    move-result-object p2

    sget-object p3, Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;->PROFILE_HEADER:Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;

    if-ne p2, p3, :cond_0

    goto :goto_0

    .line 105
    :cond_0
    iget-object p2, p0, Lcom/synology/sylib/history/ui/ProfileActivity$1;->this$0:Lcom/synology/sylib/history/ui/ProfileActivity;

    invoke-virtual {p2, p1}, Lcom/synology/sylib/history/ui/ProfileActivity;->onSelectProfile(Lcom/synology/sylib/history/ui/ProfileModel;)V

    :cond_1
    :goto_0
    return-void
.end method
