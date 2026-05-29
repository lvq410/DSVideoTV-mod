.class Lcom/synology/sylib/history/ui/ProfileActivity$2;
.super Ljava/lang/Object;
.source "ProfileActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/sylib/history/ui/ProfileActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z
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

    .line 156
    iput-object p1, p0, Lcom/synology/sylib/history/ui/ProfileActivity$2;->this$0:Lcom/synology/sylib/history/ui/ProfileActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 159
    iget-object p1, p0, Lcom/synology/sylib/history/ui/ProfileActivity$2;->this$0:Lcom/synology/sylib/history/ui/ProfileActivity;

    invoke-static {p1}, Lcom/synology/sylib/history/ui/ProfileActivity;->access$100(Lcom/synology/sylib/history/ui/ProfileActivity;)Lcom/synology/sylib/history/ShareHistoryManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/sylib/history/ShareHistoryManager;->deleteAllHistory()V

    .line 160
    iget-object p1, p0, Lcom/synology/sylib/history/ui/ProfileActivity$2;->this$0:Lcom/synology/sylib/history/ui/ProfileActivity;

    invoke-static {p1}, Lcom/synology/sylib/history/ui/ProfileActivity;->access$200(Lcom/synology/sylib/history/ui/ProfileActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 161
    iget-object p1, p0, Lcom/synology/sylib/history/ui/ProfileActivity$2;->this$0:Lcom/synology/sylib/history/ui/ProfileActivity;

    invoke-static {p1}, Lcom/synology/sylib/history/ui/ProfileActivity;->access$300(Lcom/synology/sylib/history/ui/ProfileActivity;)V

    return-void
.end method
