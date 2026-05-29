.class Lcom/synology/sylib/history/ui/ProfileListAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "ProfileListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/history/ui/ProfileListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewHolder"
.end annotation


# instance fields
.field shortCut:Landroid/widget/ImageView;

.field final synthetic this$0:Lcom/synology/sylib/history/ui/ProfileListAdapter;

.field title:Landroid/widget/TextView;

.field value:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Lcom/synology/sylib/history/ui/ProfileListAdapter;)V
    .locals 0

    .line 182
    iput-object p1, p0, Lcom/synology/sylib/history/ui/ProfileListAdapter$ViewHolder;->this$0:Lcom/synology/sylib/history/ui/ProfileListAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/sylib/history/ui/ProfileListAdapter;Lcom/synology/sylib/history/ui/ProfileListAdapter$1;)V
    .locals 0

    .line 182
    invoke-direct {p0, p1}, Lcom/synology/sylib/history/ui/ProfileListAdapter$ViewHolder;-><init>(Lcom/synology/sylib/history/ui/ProfileListAdapter;)V

    return-void
.end method
