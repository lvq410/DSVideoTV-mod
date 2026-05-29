.class Lcom/synology/sylib/history/ui/ProfileListAdapter$1;
.super Ljava/lang/Object;
.source "ProfileListAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/sylib/history/ui/ProfileListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/sylib/history/ui/ProfileListAdapter;

.field final synthetic val$profileModel:Lcom/synology/sylib/history/ui/ProfileModel;


# direct methods
.method constructor <init>(Lcom/synology/sylib/history/ui/ProfileListAdapter;Lcom/synology/sylib/history/ui/ProfileModel;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter$1;->this$0:Lcom/synology/sylib/history/ui/ProfileListAdapter;

    iput-object p2, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter$1;->val$profileModel:Lcom/synology/sylib/history/ui/ProfileModel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 129
    new-instance v0, Landroid/widget/PopupMenu;

    iget-object v1, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter$1;->this$0:Lcom/synology/sylib/history/ui/ProfileListAdapter;

    invoke-static {v1}, Lcom/synology/sylib/history/ui/ProfileListAdapter;->access$100(Lcom/synology/sylib/history/ui/ProfileListAdapter;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 130
    sget p1, Lcom/synology/sylib/history/R$menu;->menu_history_popup_delete:I

    invoke-virtual {v0, p1}, Landroid/widget/PopupMenu;->inflate(I)V

    .line 131
    new-instance p1, Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1;

    invoke-direct {p1, p0}, Lcom/synology/sylib/history/ui/ProfileListAdapter$1$1;-><init>(Lcom/synology/sylib/history/ui/ProfileListAdapter$1;)V

    invoke-virtual {v0, p1}, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V

    .line 150
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->show()V

    return-void
.end method
