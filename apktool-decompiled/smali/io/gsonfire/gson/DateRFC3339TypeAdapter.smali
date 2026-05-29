.class public final Lio/gsonfire/gson/DateRFC3339TypeAdapter;
.super Lcom/google/gson/TypeAdapter;
.source "DateRFC3339TypeAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/gson/TypeAdapter<",
        "Ljava/util/Date;",
        ">;"
    }
.end annotation


# instance fields
.field private final dateFormat:Lio/gsonfire/util/RFC3339DateFormat;


# direct methods
.method public constructor <init>(Ljava/util/TimeZone;Z)V
    .locals 1

    .line 30
    invoke-direct {p0}, Lcom/google/gson/TypeAdapter;-><init>()V

    .line 31
    new-instance v0, Lio/gsonfire/util/RFC3339DateFormat;

    invoke-direct {v0, p1, p2}, Lio/gsonfire/util/RFC3339DateFormat;-><init>(Ljava/util/TimeZone;Z)V

    iput-object v0, p0, Lio/gsonfire/gson/DateRFC3339TypeAdapter;->dateFormat:Lio/gsonfire/util/RFC3339DateFormat;

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 1

    .line 23
    invoke-direct {p0}, Lcom/google/gson/TypeAdapter;-><init>()V

    .line 24
    new-instance v0, Lio/gsonfire/util/RFC3339DateFormat;

    invoke-direct {v0, p1}, Lio/gsonfire/util/RFC3339DateFormat;-><init>(Z)V

    iput-object v0, p0, Lio/gsonfire/gson/DateRFC3339TypeAdapter;->dateFormat:Lio/gsonfire/util/RFC3339DateFormat;

    return-void
.end method


# virtual methods
.method public bridge synthetic read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 16
    invoke-virtual {p0, p1}, Lio/gsonfire/gson/DateRFC3339TypeAdapter;->read(Lcom/google/gson/stream/JsonReader;)Ljava/util/Date;

    move-result-object p1

    return-object p1
.end method

.method public read(Lcom/google/gson/stream/JsonReader;)Ljava/util/Date;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    invoke-virtual {p1}, Lcom/google/gson/stream/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    .line 43
    :try_start_0
    iget-object v0, p0, Lio/gsonfire/gson/DateRFC3339TypeAdapter;->dateFormat:Lio/gsonfire/util/RFC3339DateFormat;

    invoke-virtual {v0, p1}, Lio/gsonfire/util/RFC3339DateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p1
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception v0

    .line 45
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Could not parse date "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public bridge synthetic write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 16
    check-cast p2, Ljava/util/Date;

    invoke-virtual {p0, p1, p2}, Lio/gsonfire/gson/DateRFC3339TypeAdapter;->write(Lcom/google/gson/stream/JsonWriter;Ljava/util/Date;)V

    return-void
.end method

.method public write(Lcom/google/gson/stream/JsonWriter;Ljava/util/Date;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    iget-object v0, p0, Lio/gsonfire/gson/DateRFC3339TypeAdapter;->dateFormat:Lio/gsonfire/util/RFC3339DateFormat;

    invoke-virtual {v0, p2}, Lio/gsonfire/util/RFC3339DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/google/gson/stream/JsonWriter;->value(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;

    return-void
.end method
