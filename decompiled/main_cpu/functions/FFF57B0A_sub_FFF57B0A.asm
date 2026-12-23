; ============================================================================
; Function: sub_FFF57B0A
; Address:  0xFFF57B0A - 0xFFF57B6D (size=99 bytes, chunks=1)
; Callers (40):
;   <- 0xFFF075A2 (sub_FFF07582) [Code_Near_Call]
;   <- 0xFFF34296 (sub_FFF341FC) [Code_Near_Call]
;   <- 0xFFF3431D (sub_FFF342B3) [Code_Near_Call]
;   <- 0xFFF3439E (sub_FFF34336) [Code_Near_Call]
;   <- 0xFFF3449A (sub_FFF34425) [Code_Near_Call]
;   <- 0xFFF346BE (sub_FFF3469E) [Code_Near_Call]
;   <- 0xFFF4C109 (sub_FFF4C0BF) [Code_Near_Call]
;   <- 0xFFF4C2C2 (sub_FFF4C291) [Code_Near_Call]
;   <- 0xFFF4C2D2 (sub_FFF4C291) [Code_Near_Call]
;   <- 0xFFF4C2E8 (sub_FFF4C291) [Code_Near_Call]
;   <- 0xFFF4CA8B (sub_FFF4CA6D) [Code_Near_Call]
;   <- 0xFFF4CA98 (sub_FFF4CA6D) [Code_Near_Call]
;   <- 0xFFF4CAA5 (sub_FFF4CA6D) [Code_Near_Call]
;   <- 0xFFF4E060 (sub_FFF4E05E) [Code_Near_Jump]
;   <- 0xFFF4E099 (sub_FFF4E096) [Code_Near_Jump]
;   <- 0xFFF4E0D3 (sub_FFF4E0D0) [Code_Near_Jump]
;   <- 0xFFF4E144 (sub_FFF4E101) [Code_Near_Call]
;   <- 0xFFF4E1CE (sub_FFF4E101) [Code_Near_Call]
;   <- 0xFFF4E215 (sub_FFF4E101) [Code_Near_Call]
;   <- 0xFFF506FF (sub_FFF506CC) [Code_Near_Call]
;   <- 0xFFF508FD (sub_FFF50768) [Code_Near_Call]
;   <- 0xFFF53F87 (sub_FFF53F5F) [Code_Near_Call]
;   <- 0xFFF586BE (sub_FFF58694) [Code_Near_Call]
;   <- 0xFFF5873F (sub_FFF5872F) [Code_Near_Call]
;   <- 0xFFF58800 (sub_FFF587F0) [Code_Near_Call]
;   <- 0xFFF592D0 (sub_FFF592AE) [Code_Near_Call]
;   <- 0xFFF593D9 (sub_FFF5934D) [Code_Near_Call]
;   <- 0xFFF59449 (sub_FFF5934D) [Code_Near_Call]
;   <- 0xFFF59AF2 (sub_FFF59AB8) [Code_Near_Call]
;   <- 0xFFF59B3E (sub_FFF59AB8) [Code_Near_Call]
;   <- 0xFFF59B61 (sub_FFF59AB8) [Code_Near_Call]
;   <- 0xFFF59B74 (sub_FFF59AB8) [Code_Near_Call]
;   <- 0xFFF59B87 (sub_FFF59AB8) [Code_Near_Call]
;   <- 0xFFF59BB1 (sub_FFF59B9F) [Code_Near_Call]
;   <- 0xFFF59BBE (sub_FFF59B9F) [Code_Near_Call]
;   <- 0xFFF59BF0 (sub_FFF59B9F) [Code_Near_Call]
;   <- 0xFFF59BFF (sub_FFF59B9F) [Code_Near_Call]
;   <- 0xFFF59C0E (sub_FFF59B9F) [Code_Near_Call]
;   <- 0xFFF59C51 (sub_FFF59C15) [Code_Near_Call]
;   <- 0xFFF5ADC6 (sub_FFF5ACEE) [Code_Near_Call]
; ============================================================================

sub_FFF57B0A:
  ; XREF IN: 0xFFF075A2(Code_Near_Call), 0xFFF34296(Code_Near_Call), 0xFFF3431D(Code_Near_Call), 0xFFF3439E(Code_Near_Call), 0xFFF3449A(Code_Near_Call), 0xFFF346BE(Code_Near_Call), 0xFFF4C109(Code_Near_Call), 0xFFF4C2C2(Code_Near_Call), ... (+32)
  FFF57B0A  B02D              movu.b  1[r2], r5
  FFF57B0C  5824              movu.b  [r2], r4
  FFF57B0E  6A65              shar    #6, r5
  FFF57B10  6C14              shll    #1, r4
  FFF57B12  6415              and     #1, r5
  FFF57B14  4B54              add     r5, r4
  FFF57B16  C314              mov.b   r4, [r1]
  FFF57B18  B0A5              movu.b  2[r2], r5
  FFF57B1A  B02C              movu.b  1[r2], r4
  FFF57B1C  6A55              shar    #5, r5
  FFF57B1E  6C24              shll    #2, r4
  FFF57B20  6435              and     #3, r5
  FFF57B22  4B54              add     r5, r4
  FFF57B24  801C              mov.b   r4, 1[r1]
  FFF57B26  B0AD              movu.b  3[r2], r5
  FFF57B28  B0A4              movu.b  2[r2], r4
  FFF57B2A  6A45              shar    #4, r5
  FFF57B2C  6C34              shll    #3, r4
  FFF57B2E  6475              and     #7, r5
  FFF57B30  4B54              add     r5, r4
  FFF57B32  8094              mov.b   r4, 2[r1]
  FFF57B34  B125              movu.b  4[r2], r5
  FFF57B36  B0AC              movu.b  3[r2], r4
  FFF57B38  6A35              shar    #3, r5
  FFF57B3A  6C44              shll    #4, r4
  FFF57B3C  64F5              and     #0Fh, r5
  FFF57B3E  4B54              add     r5, r4
  FFF57B40  809C              mov.b   r4, 3[r1]
  FFF57B42  B12D              movu.b  5[r2], r5
  FFF57B44  B124              movu.b  4[r2], r4
  FFF57B46  6A25              shar    #2, r5
  FFF57B48  6C54              shll    #5, r4
  FFF57B4A  75251F            and     #1Fh, r5
  FFF57B4D  4B54              add     r5, r4
  FFF57B4F  8114              mov.b   r4, 4[r1]
  FFF57B51  B1A5              movu.b  6[r2], r5
  FFF57B53  B12C              movu.b  5[r2], r4
  FFF57B55  6A15              shar    #1, r5
  FFF57B57  6C64              shll    #6, r4
  FFF57B59  75253F            and     #3Fh, r5 ; '?'
  FFF57B5C  4B54              add     r5, r4
  FFF57B5E  811C              mov.b   r4, 5[r1]
  FFF57B60  B1A5              movu.b  6[r2], r5
  FFF57B62  B1AC              movu.b  7[r2], r4
  FFF57B64  6C75              shll    #7, r5
  FFF57B66  7A74              bclr    #7, r4
  FFF57B68  4B45              add     r4, r5
  FFF57B6A  8195              mov.b   r5, 6[r1]
  FFF57B6C  02                rts
