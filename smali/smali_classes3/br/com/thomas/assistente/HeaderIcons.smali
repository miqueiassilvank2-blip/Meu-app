.class public final Lbr/com/thomas/assistente/HeaderIcons;
.super Ljava/lang/Object;

.source "HeaderIcons.kt"

.method public static getConfig()Landroid/graphics/Bitmap;
    .locals 12

    :try_start_0
    const-string v0, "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"
    const/4 v1, 0x0
    invoke-static {v0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B
    move-result-object v2
    const/4 v3, 0x0
    array-length v4, v2
    invoke-static {v2, v3, v4}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;
    move-result-object v5
    return-object v5
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0
    const/4 v1, 0x0
    return-object v1
.end method

.method public static getSearch()Landroid/graphics/Bitmap;
    .locals 12

    :try_start_0
    const-string v0, "iVBORw0KGgoAAAANSUhEUgAAAEAAAAA8CAMAAADhV0xWAAABwlBMVEX///8WYzsQYTcTXzgTWTYPWTETWjUTYjoZa0AWWTcSWDQVWjYQUzMSXjoUXjoUajsUaz4UXzgRVTIQTi4SVjIRXThNgmRDmHEbbUVTrIN51K2A7LyE88WC9cl89cNpp4x86r12+MZn9sNj9LxZ9LlV9blt+cWE+cmL88mBxqR84rJS9LU89bI397E0+bM7+rND+blL+rpN9bR8+cmS68ZpzZ0NSy109L1U+bY78aYs9as1+6009Kk35Z01y4oxtHk22I4s5pot9KUm96hn9buW9tIUVDQZakI2lmkVZz0kr3Q52ZYUXTZj46VD9LVm6blJq300zY5C9a6h8tNVhGUXakFF+a87+qxQ9a6Iz7MtiV1F6Klb+r1fpoJC/LN1vp0poGo886uCy64705mT982L6sMYaEE67aQioWpfknYomGdoq4w8q3henYEYaD81uX+M+suX075M9Liv8tRU0Jyg7c8usHim+deh0biN1bhon3tY3KdM+rVoo4ed5sON+tQ6lWlB5pxbupAt+q0XaEBOrHtc+cEk/LR1tpYmn2kd+68vvIFD3qVAcVc18KYaaD8UTzMx7aRT46UWZT0UYDoNSyvpImBLAAAAAXRSTlMAQObYZgAAAAFvck5UAc+id5oAAANMSURBVEjHpZeLX9JQFMcvCCjj4UxD85m8DWU8UiRAFAQVFUXTpeAUNU0zNTXLpDTIt5Zl/L8NwWTbXYz5+3z4fHbOzvnu3N17x7kA0CUQ5lSSkbBEmCcRKCCxpLRMiiCI7E73V1kLkQolYrZsuUIhKPSEXJwc5hchXLKzKmOORVku555PVlGupDrQimLSM6pAH5ZPEvJqeMQjP59QySsfAAXjokjJc3MhkPEEAFl25sr55gNQdVtAEQsIWsJjtrsCVXV1dYHFLSV/8CmoeVJbV1/f0FhX26T6DyCTDBsB2vS0Wa3R6nRajd5gbGFHkMlSyO5UPWs2tbaZMYvVgpnbbPbn7WyADgSUMr3tjk7nC5fb0+X1ert7fH5nb6CJjRAEfcznO2xuzNbVn7UGQoN+NzthCAIY7gzrRkbzXkjEN9Y4/pKtggm6a7RzUl/XT3FF8FeBKa5DmI7iMeMMbVI8k5rxGY4ALxE2zNLD5uJjjfMcAQsu0yJz3gddptcqOGCJVu0yroE86w0+ZlzhBFjF4vq3zLg1Z7zhHRywTnVsEGE7BIAux2FuKMC2CYmsibIC6EMgAbPMuDVbuIEFQFtIA07C8J4Zt2HZCrTDAfRp7MYc28z3vWPRfFjhBtjFTR8/0cNGtVb7HuAGQD1E8/Znqm96PxELfGEBLNFdc3jC8JWy96Z3EoR9CmUBrDN83QRJyNs6a/sxjDhoAZwBh9+IhN6YzC39w+SItS2F6Vk+KUHwHUAIeOtWzDGcPDpK7muOrZjZfGKOLZ7CARMQL9rlNpvDOrVafazbasWwwa7UyUnCeMoZQC6cSDScU9xzhoLd1Pm5rf6UO4Acx0XkMhq9XNiduzUvfH6/bbP2ijuAlBJF0X9G6EfKrVucv2IA+gBHhZZduPZg6icdUMoVAEJOl0t3sHdFAwyJuRPcKZdpk7oeroGyiPYg9Cvl7qUAkEr4vzObznp8vykf50xyUS3aqveQYmeS5Q9ocW5u+7M//AHZBpF/CWJRPod3Afxb3ftmmU+zDoAkr13nQ7ipyreKJ0iqqLZSUdSRh3LcyKmYQxeiUEK8cgU3BNuxL3NLJhHJECSdTlfCAzrSiEgkKzRYUTCj6ztlroM5QUr8C/Mlnl+IR/rfAAAAAElFTkSuQmCC"
    const/4 v1, 0x0
    invoke-static {v0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B
    move-result-object v2
    const/4 v3, 0x0
    array-length v4, v2
    invoke-static {v2, v3, v4}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;
    move-result-object v5
    return-object v5
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0
    const/4 v1, 0x0
    return-object v1
.end method

.method public static getSort()Landroid/graphics/Bitmap;
    .locals 12

    :try_start_0
    const-string v0, "iVBORw0KGgoAAAANSUhEUgAAAEAAAAA8CAMAAADhV0xWAAABfVBMVEX///8XYDsTWzcVXjoWZD0ZZj4UVDQRWzUUXjkWZT0QUS4UXDcNVS4PXTURXzcUZTsTUzESWDQXbEETWzUWaj8RXTcRZjwzmmw+wH85q3s4iGIMWTA7qHk77aY2+602/K05/K01/Ks8+64++7E1/K00+q00+7BI+bZY3ao2sHss+6wl+6cx+6wk+6od+6lV9rtClWsbaEIyzI4z5pox6Jo46J1C5KJIyJYnflYUd0YYakIYdkgXe0kWcUUteFZB05VA35xB4Z074Zs735tO3aI/p3dUw5EyvYUs+7BO5qc/jGdM9rQ09qxj77djto8q+Kcw97A69a1u8b0nlGUrlmgrm2cunmxy8b518cFCxYtNnnRC9rIaa0JE9K1Z9bMr9apY1qFcvpJZ97sz1ZMxz5A80JFm9bpq2KlZ7bQ2l20xnGtgzJtr9cRSv44u35h29cZUtYcWaUErun4b+6UV/KQQVzUP/qRN8qsNXzUVXjk7+rJU9LNU46gTYToZXDscwbUcAAAAAXRSTlMAQObYZgAAAAFvck5UAc+id5oAAAK3SURBVEjH3ZcJc9JAAEa3gRJouNUiSMNNZSkFa6UaKnhRsFBbWsRaDLVFrfcBRcHrt7tJOJIAuRhnHN8MQ3Y338vukpBdAITMYTqdnmOegfnSD9DpMMMckAA3mnAcSLKAE8S0U8wEBhRhtpgn1GJK4wxWm11c5TArj7Pni8ah5vL9ThCz5dGYHaNjo1N9Ho1i+ItiF7TkUb/t/YOL2vLIwH2ZNEwAhxmbrQP9LuCaZpDXBaP2PBe+NIvABMAiPosAXwQW+0wCC9ALKlyXp+H2TBJcsQkF3iXS5/f7Aj6GQID0+4OhUCgYjkSjy1cndkEP5vnFGAlhnAeEcCUCYSKxGieTqcmCa/yic+06x/o6+jAHNxBsTXrDqUAwgZu3JG80eYEM/6HASVFUhtrcpKjbAzKZUXN2bEJ1QkE2l75zF3GP5T7Hg/ygeSO9ZZcWFIJFGI5Gw8y9k0ig2wgWi8Xow22u1VMq7zySFniXyisBkgxAuIvCJCK6B8s550BQ2ZcRANdB9XGtVj1gqNYYqtUqBYaCJ3ICSf4Jgewc/HXBoZzA+3TIkXtMkKxPEDzjF910ZQBdamwpEOiFgljlmGP3uFyuP+e15E+2geeUFeRdAoHwL63QbK4hXjQRL3kn5huvzlLeZOUwZc3VX7+ZKpjKW5o+PXtX2nv/4SOs7x+pF4AYHWx8Wk6EgquRnc+8+i/ApkwAWuVIHbbPz+MNfr5jA5jSd2MLPZ/tr+1v/DzAraCr+OXagsV4ghbkQQ+wb2iFFL6TP06EVczVVSwwYj9FeVaAqVhjZUVlLqtxlTiKqumCaAD9pPJpFDFYb3cJbflf3eFcUFryRt72Scty3englxwOtXlCNG5M5TwYx54AO2FVHjcPtwqCThgVbrym7w87OIH3JJ/OBbxH9Doys2PAfk/BYBjP/gGBs4RvCv9JzwAAAABJRU5ErkJggg=="
    const/4 v1, 0x0
    invoke-static {v0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B
    move-result-object v2
    const/4 v3, 0x0
    array-length v4, v2
    invoke-static {v2, v3, v4}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;
    move-result-object v5
    return-object v5
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0
    const/4 v1, 0x0
    return-object v1
.end method
