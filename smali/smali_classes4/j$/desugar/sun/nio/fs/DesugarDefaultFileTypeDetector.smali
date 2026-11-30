.class public Lj$/desugar/sun/nio/fs/DesugarDefaultFileTypeDetector;
.super Ljava/lang/Object;
.source "DesugarDefaultFileTypeDetector.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create()Ljava/nio/file/spi/FileTypeDetector;
    .locals 2

    .line 36
    invoke-static {}, Ljava/nio/file/FileSystems;->getDefault()Ljava/nio/file/FileSystem;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/file/FileSystem;->provider()Ljava/nio/file/spi/FileSystemProvider;

    move-result-object v0

    .line 37
    .local v0, "provider":Ljava/nio/file/spi/FileSystemProvider;
    move-object v1, v0

    check-cast v1, Lj$/desugar/sun/nio/fs/DesugarLinuxFileSystemProvider;

    invoke-virtual {v1}, Lj$/desugar/sun/nio/fs/DesugarLinuxFileSystemProvider;->getFileTypeDetector()Ljava/nio/file/spi/FileTypeDetector;

    move-result-object v1

    return-object v1
.end method
