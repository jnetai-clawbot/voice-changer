.class public final Lcom/zellolab/research/ResearchVoiceCatalog;
.super Ljava/lang/Object;
.source "ResearchVoiceCatalog.java"


# static fields
.field public static final COUNT:I = 0x21

.field public static final EFFECTS:[Ljava/lang/String;

.field private static final IDS:[I

.field private static final NAMES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 34

    .line 6
    const/16 v0, 0x21

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/zellolab/research/ResearchVoiceCatalog;->IDS:[I

    .line 8
    const-string v32, "Tremor"

    const-string v33, "Velvet Smooth"

    const-string v1, "Robot"

    const-string v2, "Privacy Natural"

    const-string v3, "Privacy Strong"

    const-string v4, "Privacy Extreme"

    const-string v5, "Anonymous"

    const-string v6, "Monster"

    const-string v7, "Alien"

    const-string v8, "Demon"

    const-string v9, "Helium"

    const-string v10, "Giant"

    const-string v11, "Ghost"

    const-string v12, "Radio"

    const-string v13, "AI Synth"

    const-string v14, "Glitch"

    const-string v15, "Studio Clean"

    const-string v16, "Warm Broadcast"

    const-string v17, "Bright Presence"

    const-string v18, "Deep Narrator"

    const-string v19, "Velvet Low"

    const-string v20, "Crystal High"

    const-string v21, "Bass Robot"

    const-string v22, "Space Droid"

    const-string v23, "Cyber Chorus"

    const-string v24, "Haunted Hall"

    const-string v25, "Cave Giant"

    const-string v26, "Telephone"

    const-string v27, "Megaphone"

    const-string v28, "Walkie Crunch"

    const-string v29, "Vintage Tape"

    const-string v30, "Underwater"

    const-string v31, "Dream Shimmer"

    filled-new-array/range {v1 .. v33}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/zellolab/research/ResearchVoiceCatalog;->NAMES:[Ljava/lang/String;

    .line 14
    const-string v10, "Vibrato"

    const-string v11, "Phaser"

    const-string v1, "Off"

    const-string v2, "Room Reverb"

    const-string v3, "Hall Reverb"

    const-string v4, "Plate Reverb"

    const-string v5, "Echo"

    const-string v6, "Slapback"

    const-string v7, "Flanger"

    const-string v8, "Chorus"

    const-string v9, "Tremolo"

    filled-new-array/range {v1 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/zellolab/research/ResearchVoiceCatalog;->EFFECTS:[Ljava/lang/String;

    return-void

    :array_0
    .array-data 4
        0x1
        0x3
        0x4
        0x16
        0x15
        0x2
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
        0xb
        0xc
        0x17
        0x18
        0x19
        0x1a
        0x1b
        0x1c
        0x1d
        0x1e
        0x1f
        0x20
        0x21
        0x22
        0x23
        0x24
        0x25
        0x26
        0x27
        0x28
        0x29
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static choices()[Ljava/lang/String;
    .locals 4

    .line 18
    const/16 v0, 0x22

    new-array v0, v0, [Ljava/lang/String;

    .line 19
    sget-object v1, Lcom/zellolab/research/ResearchVoiceCatalog;->NAMES:[Ljava/lang/String;

    const/4 v2, 0x0

    const/16 v3, 0x21

    invoke-static {v1, v2, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 20
    const-string v1, "Effects & preview"

    aput-object v1, v0, v3

    .line 21
    return-object v0
.end method

.method public static id(I)I
    .locals 1

    .line 23
    if-ltz p0, :cond_0

    const/16 v0, 0x21

    if-ge p0, v0, :cond_0

    sget-object v0, Lcom/zellolab/research/ResearchVoiceCatalog;->IDS:[I

    aget p0, v0, p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    :goto_0
    return p0
.end method

.method public static index(I)I
    .locals 3

    .line 25
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x21

    if-ge v1, v2, :cond_1

    sget-object v2, Lcom/zellolab/research/ResearchVoiceCatalog;->IDS:[I

    aget v2, v2, v1

    if-ne v2, p0, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 26
    :cond_1
    return v0
.end method

.method public static name(I)Ljava/lang/String;
    .locals 1

    .line 32
    if-nez p0, :cond_0

    const-string p0, "Off"

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/zellolab/research/ResearchVoiceCatalog;->NAMES:[Ljava/lang/String;

    invoke-static {p0}, Lcom/zellolab/research/ResearchVoiceCatalog;->index(I)I

    move-result p0

    aget-object p0, v0, p0

    :goto_0
    return-object p0
.end method

.method public static shortName(I)Ljava/lang/String;
    .locals 3

    .line 34
    if-nez p0, :cond_0

    const-string p0, "OFF"

    return-object p0

    .line 35
    :cond_0
    const/16 v0, 0x29

    if-ne p0, v0, :cond_1

    const-string p0, "VELVET+"

    return-object p0

    .line 36
    :cond_1
    const/4 v0, 0x3

    if-ne p0, v0, :cond_2

    const-string p0, "NATURAL"

    return-object p0

    .line 37
    :cond_2
    const/4 v0, 0x4

    if-ne p0, v0, :cond_3

    const-string p0, "STRONG"

    return-object p0

    .line 38
    :cond_3
    const/16 v0, 0x16

    if-ne p0, v0, :cond_4

    const-string p0, "EXTREME"

    return-object p0

    .line 39
    :cond_4
    invoke-static {p0}, Lcom/zellolab/research/ResearchVoiceCatalog;->name(I)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 40
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x9

    if-gt v0, v1, :cond_5

    goto :goto_1

    :cond_5
    const/16 v0, 0x20

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-lez v2, :cond_6

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    goto :goto_0

    :cond_6
    move v0, v1

    :goto_0
    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :goto_1
    return-object p0
.end method

.method public static valid(I)Z
    .locals 5

    .line 29
    sget-object v0, Lcom/zellolab/research/ResearchVoiceCatalog;->IDS:[I

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget v4, v0, v3

    if-ne v4, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 30
    :cond_1
    return v2
.end method
