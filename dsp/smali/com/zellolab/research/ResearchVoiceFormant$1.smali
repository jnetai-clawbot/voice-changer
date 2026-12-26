.class Lcom/zellolab/research/ResearchVoiceFormant$1;
.super Ljava/lang/Object;
.source "ResearchVoiceFormant.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/zellolab/research/ResearchVoiceFormant;->prepare()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 19
    const/4 v0, 0x6

    new-array v1, v0, [J

    .line 21
    :try_start_0
    const-string v2, "zlvelvet"

    invoke-static {v2}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 22
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    invoke-static {}, Lcom/zellolab/research/ResearchVoiceFormant;->access$000()J

    move-result-wide v3

    aput-wide v3, v1, v2

    aget-wide v3, v1, v2

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-eqz v3, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Native preparation failed"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 23
    :cond_1
    invoke-static {v1}, Lcom/zellolab/research/ResearchVoiceFormant;->access$102([J)[J

    .line 24
    const-string v0, "Velvet Smooth ready \u00b7 40 ms voice buffering. ZTool timing stays unchanged."

    invoke-static {v0}, Lcom/zellolab/research/ResearchVoiceFormant;->access$202(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 27
    :catch_0
    move-exception v0

    invoke-static {v1}, Lcom/zellolab/research/ResearchVoiceFormant;->access$300([J)V

    const-string v0, "Not enough memory for Velvet Smooth; it uses original Velvet."

    invoke-static {v0}, Lcom/zellolab/research/ResearchVoiceFormant;->access$202(Ljava/lang/String;)Ljava/lang/String;

    goto :goto_2

    .line 26
    :catch_1
    move-exception v0

    invoke-static {v1}, Lcom/zellolab/research/ResearchVoiceFormant;->access$300([J)V

    const-string v0, "Velvet Smooth preparation failed; it uses original Velvet."

    invoke-static {v0}, Lcom/zellolab/research/ResearchVoiceFormant;->access$202(Ljava/lang/String;)Ljava/lang/String;

    goto :goto_1

    .line 25
    :catch_2
    move-exception v0

    invoke-static {v1}, Lcom/zellolab/research/ResearchVoiceFormant;->access$300([J)V

    const-string v0, "Velvet Smooth unavailable on this device; it uses original Velvet."

    invoke-static {v0}, Lcom/zellolab/research/ResearchVoiceFormant;->access$202(Ljava/lang/String;)Ljava/lang/String;

    .line 27
    :goto_1
    nop

    .line 28
    :goto_2
    return-void
.end method
