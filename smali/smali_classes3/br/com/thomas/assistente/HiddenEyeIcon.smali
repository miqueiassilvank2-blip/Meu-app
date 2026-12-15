.class public final Lbr/com/thomas/assistente/HiddenEyeIcon;
.super Ljava/lang/Object;

.method public static getBitmap()Landroid/graphics/Bitmap;
    .locals 12
    :try_start_hidden_eye
    const-string v0, "iVBORw0KGgoAAAANSUhEUgAAAEAAAAAxCAMAAABdyV+IAAAAYFBMVEX///8I+DwI+ToH+TwG+TsH9jwI+TsH+jsJ+DwI+jwK+D0I+j0H+ToH+joJ+DoF+TgK+T0G+TkL+z0I+DsJ9zwJ+TwH+TgH+TkI+jsL+T0K+TsI+TwJ+D8H+TsJ+DsH+DgKnJxaAAAAAXRSTlMAQObYZgAAAAFvck5UAc+id5oAAAKfSURBVEjHpVZhl5wgDNSQi0aRyrrpsde79v//ywZw91al6+sjH3w+wCHJjANN00JTFwbNWxUAIXZtFULPiFSF0HZciTCMiJWtNIh2O2KJrBkBumlyBsieIVhE89QWmECDcugb4g97UuWM3g25JfbCkD7y1jk3gsccHl6ytXgP1/TmmLkzRMN9SghMRjGv0iAgn+ctFNaR9egRzIss2u5EEPQzlvaCL+sA5uYEgmB6sYvxcELYe+zue3F7SU+ibzq1d8asnX3EYJQjc/i8HdGmlUr+SudVC/Jeu29ku3bWPky7sZ7I+z5vq8pJnb5CHEyxK5q0CtqMEZN3d34iAq1ZeZLgdWC3n8Sfp39GpGchtyK0pDcXvLCI94eajWqC/vG99kmld1vXaXLMwtcSwvLI/8CdCjnrxTKJKpuP6jG8uojuX+D+QSdwAjjy1tjgsU/p0nicbT5gRZi1CSKusGTCEEszgS5SmF6ExkTMEhEKGQzAnHB/MYehgEAiWYWkVdyO348ccl6fWmQo5UAglMimCx92EACxb3fWWPZHw8dKZxaEHBJQJxf7QP10/LWTK/2OzzdFOCYfpzsM03NWKrmdl8yS5g3xXGiw/iRueyBGYW3VcJM2I9BBRKCLTWnQbRqxcmC1Wdv2GfKhYDuE+t8W0o0O8bxdPCl80dRap0mMhakbfRdMTpU/XptyqAEJuyPEoi6VhWJUla9suf2tfOI072WjhmVTf1RS4+sjjrQOYjC0FRYF/ye71NKcRR9dV720c+lwvWbza62n/vTbeyEgHpMfIwaN5NLRpc53f4QsJtwP5RC+sij/+ybU9sttnm9074epvsdYPDv4zgIQTR3CDOzqECjgNNQh6DEjdQjCl8qL7Veovdi6UMnF59Nt7y/PRB0nvmxk+AAAAABJRU5ErkJggg=="
    const/4 v1, 0x0
    invoke-static {v0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B
    move-result-object v2
    const/4 v3, 0x0
    array-length v4, v2
    invoke-static {v2, v3, v4}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;
    move-result-object v0
    :try_end_hidden_eye
    .catch Ljava/lang/Throwable; {:try_start_hidden_eye .. :try_end_hidden_eye} :hidden_eye_catch
    return-object v0
    :hidden_eye_catch
    move-exception v0
    const/4 v0, 0x0
    return-object v0
.end method
