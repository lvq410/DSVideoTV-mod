.class final Lcom/synology/sylib/util/ExternalStorageUtils$1;
.super Ljava/lang/Object;
.source "ExternalStorageUtils.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/sylib/util/ExternalStorageUtils;->showCurrentPathToUser(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 161
    iput-object p1, p0, Lcom/synology/sylib/util/ExternalStorageUtils$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 164
    iget-object p1, p0, Lcom/synology/sylib/util/ExternalStorageUtils$1;->val$context:Landroid/content/Context;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/synology/sylib/util/ExternalStorageUtils;->access$000(Landroid/content/Context;Z)V

    return-void
.end method
