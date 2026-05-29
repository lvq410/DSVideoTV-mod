.class Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1$1;
.super Ljava/lang/Object;
.source "ProfileListAdapter.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1;->onMenuItemClick(Landroid/view/MenuItem;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1;


# direct methods
.method constructor <init>(Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1;)V
    .locals 0

    .line 137
    iput-object p1, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1$1;->this$2:Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 140
    iget-object p1, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1$1;->this$2:Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1;

    iget-object p1, p1, Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1;->this$1:Lcom/synology/sylib/history/ui/ProfileListAdapter$1;

    iget-object p1, p1, Lcom/synology/sylib/history/ui/ProfileListAdapter$1;->this$0:Lcom/synology/sylib/history/ui/ProfileListAdapter;

    iget-object p2, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1$1;->this$2:Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1;

    iget-object p2, p2, Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1;->this$1:Lcom/synology/sylib/history/ui/ProfileListAdapter$1;

    iget-object p2, p2, Lcom/synology/sylib/history/ui/ProfileListAdapter$1;->val$profileModel:Lcom/synology/sylib/history/ui/ProfileModel;

    invoke-virtual {p1, p2}, Lcom/synology/sylib/history/ui/ProfileListAdapter;->remove(Ljava/lang/Object;)V

    .line 141
    iget-object p1, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1$1;->this$2:Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1;

    iget-object p1, p1, Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1;->this$1:Lcom/synology/sylib/history/ui/ProfileListAdapter$1;

    iget-object p1, p1, Lcom/synology/sylib/history/ui/ProfileListAdapter$1;->this$0:Lcom/synology/sylib/history/ui/ProfileListAdapter;

    invoke-virtual {p1}, Lcom/synology/sylib/history/ui/ProfileListAdapter;->notifyDataSetChanged()V

    .line 142
    iget-object p1, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1$1;->this$2:Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1;

    iget-object p1, p1, Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1;->this$1:Lcom/synology/sylib/history/ui/ProfileListAdapter$1;

    iget-object p1, p1, Lcom/synology/sylib/history/ui/ProfileListAdapter$1;->this$0:Lcom/synology/sylib/history/ui/ProfileListAdapter;

    invoke-static {p1}, Lcom/synology/sylib/history/ui/ProfileListAdapter;->access$100(Lcom/synology/sylib/history/ui/ProfileListAdapter;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/synology/sylib/history/ui/ProfileActivity;

    iget-object p2, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1$1;->this$2:Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1;

    iget-object p2, p2, Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1;->this$1:Lcom/synology/sylib/history/ui/ProfileListAdapter$1;

    iget-object p2, p2, Lcom/synology/sylib/history/ui/ProfileListAdapter$1;->val$profileModel:Lcom/synology/sylib/history/ui/ProfileModel;

    invoke-virtual {p1, p2}, Lcom/synology/sylib/history/ui/ProfileActivity;->onDeleteSelectedHistory(Lcom/synology/sylib/history/ui/ProfileModel;)V

    return-void
.end method
