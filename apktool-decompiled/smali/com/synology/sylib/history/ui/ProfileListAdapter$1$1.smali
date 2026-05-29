.class Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1;
.super Ljava/lang/Object;
.source "ProfileListAdapter.java"

# interfaces
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/sylib/history/ui/ProfileListAdapter$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/synology/sylib/history/ui/ProfileListAdapter$1;


# direct methods
.method constructor <init>(Lcom/synology/sylib/history/ui/ProfileListAdapter$1;)V
    .locals 0

    .line 131
    iput-object p1, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1;->this$1:Lcom/synology/sylib/history/ui/ProfileListAdapter$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 134
    new-instance p1, Landroid/support/v7/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1;->this$1:Lcom/synology/sylib/history/ui/ProfileListAdapter$1;

    iget-object v0, v0, Lcom/synology/sylib/history/ui/ProfileListAdapter$1;->this$0:Lcom/synology/sylib/history/ui/ProfileListAdapter;

    invoke-static {v0}, Lcom/synology/sylib/history/ui/ProfileListAdapter;->access$100(Lcom/synology/sylib/history/ui/ProfileListAdapter;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/support/v7/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v0, Lcom/synology/sylib/history/R$string;->str_login_address_ever_login:I

    .line 135
    invoke-virtual {p1, v0}, Landroid/support/v7/app/AlertDialog$Builder;->setTitle(I)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object p1

    sget v0, Lcom/synology/sylib/history/R$string;->str_delete_selected_confirm:I

    .line 136
    invoke-virtual {p1, v0}, Landroid/support/v7/app/AlertDialog$Builder;->setMessage(I)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1;->this$1:Lcom/synology/sylib/history/ui/ProfileListAdapter$1;

    iget-object v0, v0, Lcom/synology/sylib/history/ui/ProfileListAdapter$1;->this$0:Lcom/synology/sylib/history/ui/ProfileListAdapter;

    .line 137
    invoke-static {v0}, Lcom/synology/sylib/history/ui/ProfileListAdapter;->access$100(Lcom/synology/sylib/history/ui/ProfileListAdapter;)Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/synology/sylib/history/R$string;->str_yes:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1$1;

    invoke-direct {v1, p0}, Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1$1;-><init>(Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1;)V

    invoke-virtual {p1, v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1;->this$1:Lcom/synology/sylib/history/ui/ProfileListAdapter$1;

    iget-object v0, v0, Lcom/synology/sylib/history/ui/ProfileListAdapter$1;->this$0:Lcom/synology/sylib/history/ui/ProfileListAdapter;

    .line 145
    invoke-static {v0}, Lcom/synology/sylib/history/ui/ProfileListAdapter;->access$100(Lcom/synology/sylib/history/ui/ProfileListAdapter;)Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/synology/sylib/history/R$string;->str_no:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/support/v7/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object p1

    .line 146
    invoke-virtual {p1}, Landroid/support/v7/app/AlertDialog$Builder;->show()Landroid/support/v7/app/AlertDialog;

    const/4 p1, 0x1

    return p1
.end method
