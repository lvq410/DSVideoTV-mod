.class Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;
.super Ljava/lang/Object;
.source "VideoGridFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/VideoGridFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "FolderStackItem"
.end annotation


# instance fields
.field folderId:Ljava/lang/String;

.field position:I


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 374
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 375
    iput-object p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;->folderId:Ljava/lang/String;

    const/4 p1, 0x0

    .line 376
    iput p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;->position:I

    return-void
.end method


# virtual methods
.method public getFolderId()Ljava/lang/String;
    .locals 1

    .line 388
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;->folderId:Ljava/lang/String;

    return-object v0
.end method

.method public getPosition()I
    .locals 1

    .line 384
    iget v0, p0, Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;->position:I

    return v0
.end method

.method public setPosition(I)V
    .locals 0

    .line 380
    iput p1, p0, Lcom/synology/dsvideo/ui/VideoGridFragment$FolderStackItem;->position:I

    return-void
.end method
