; ============================================================================
; Function: sub_FFF57B6D
; Address:  0xFFF57B6D - 0xFFF57BD6 (size=105 bytes, chunks=1)
; Callers (47):
;   <- 0xFFF0A2EB (sub_FFF0A281) [Code_Near_Call]
;   <- 0xFFF0A2FC (sub_FFF0A281) [Code_Near_Call]
;   <- 0xFFF0A30D (sub_FFF0A281) [Code_Near_Call]
;   <- 0xFFF0AAEB (sub_FFF0AAE7) [Code_Near_Call]
;   <- 0xFFF0B7EB (sub_FFF0B7D5) [Code_Near_Call]
;   <- 0xFFF0B7F9 (sub_FFF0B7D5) [Code_Near_Call]
;   <- 0xFFF0B805 (sub_FFF0B7D5) [Code_Near_Call]
;   <- 0xFFF2F6A2 (sub_FFF2F639) [Code_Near_Call]
;   <- 0xFFF2F6F8 (sub_FFF2F639) [Code_Near_Call]
;   <- 0xFFF2F712 (sub_FFF2F639) [Code_Near_Call]
;   <- 0xFFF3B42E (sub_FFF3B40E) [Code_Near_Call]
;   <- 0xFFF3DAE2 (sub_FFF3DAA5) [Code_Near_Call]
;   <- 0xFFF4BCAA (sub_FFF4BC48) [Code_Near_Call]
;   <- 0xFFF4BCCF (sub_FFF4BC48) [Code_Near_Call]
;   <- 0xFFF4BEF8 (sub_FFF4BE64) [Code_Near_Call]
;   <- 0xFFF4C1C7 (sub_FFF4C198) [Code_Near_Call]
;   <- 0xFFF4C1FB (sub_FFF4C198) [Code_Near_Call]
;   <- 0xFFF4C22F (sub_FFF4C198) [Code_Near_Call]
;   <- 0xFFF4C397 (sub_FFF4C36D) [Code_Near_Call]
;   <- 0xFFF4C3DB (sub_FFF4C36D) [Code_Near_Call]
;   <- 0xFFF4C4A0 (sub_FFF4C433) [Code_Near_Call]
;   <- 0xFFF4C4AD (sub_FFF4C433) [Code_Near_Call]
;   <- 0xFFF4C4BA (sub_FFF4C433) [Code_Near_Call]
;   <- 0xFFF4C551 (sub_FFF4C53A) [Code_Near_Call]
;   <- 0xFFF4D71B (sub_FFF4D6DB) [Code_Near_Call]
;   <- 0xFFF4E046 (sub_FFF4E033) [Code_Near_Jump]
;   <- 0xFFF4E07E (sub_FFF4E06B) [Code_Near_Jump]
;   <- 0xFFF4E0B8 (sub_FFF4E0A5) [Code_Near_Jump]
;   <- 0xFFF4E2B9 (sub_FFF4E38A) [Code_Near_Call]
;   <- 0xFFF4E343 (sub_FFF4E38A) [Code_Near_Call]
;   <- 0xFFF5074D (sub_FFF5071A) [Code_Near_Call]
;   <- 0xFFF50812 (sub_FFF50768) [Code_Near_Call]
;   <- 0xFFF53C3F (sub_FFF53C1C) [Code_Near_Call]
;   <- 0xFFF53C9D (sub_FFF53C7A) [Code_Near_Call]
;   <- 0xFFF53D39 (sub_FFF53CF9) [Code_Near_Call]
;   <- 0xFFF53E3E (sub_FFF53DF6) [Code_Near_Call]
;   <- 0xFFF56EF7 (sub_FFF56ED0) [Code_Near_Jump]
;   <- 0xFFF56F07 (sub_FFF56EFB) [Code_Near_Jump]
;   <- 0xFFF56F32 (sub_FFF56F0B) [Code_Near_Jump]
;   <- 0xFFF56F5D (sub_FFF56F36) [Code_Near_Jump]
;   <- 0xFFF58EC3 (sub_FFF58EA6) [Code_Near_Jump]
;   <- 0xFFF58EE3 (sub_FFF4D1CF) [Code_Near_Jump]
;   <- 0xFFF5AE57 (sub_FFF5AE35) [Code_Near_Call]
;   <- 0xFFF5AEC3 (sub_FFF5AEB1) [Code_Near_Call]
;   <- 0xFFF5AF0A (sub_FFF5AEE3) [Code_Near_Call]
;   <- 0xFFF5AF7F (sub_FFF5AF5B) [Code_Near_Call]
;   <- 0xFFF65CC0 (sub_FFF65B7E) [Code_Near_Call]
; ============================================================================

sub_FFF57B6D:
  ; XREF IN: 0xFFF0A2EB(Code_Near_Call), 0xFFF0A2FC(Code_Near_Call), 0xFFF0A30D(Code_Near_Call), 0xFFF0AAEB(Code_Near_Call), 0xFFF0B7EB(Code_Near_Call), 0xFFF0B7F9(Code_Near_Call), 0xFFF0B805(Code_Near_Call), 0xFFF2F6A2(Code_Near_Call), ... (+39)
  FFF57B6D  5825              movu.b  [r2], r5
  FFF57B6F  6A15              shar    #1, r5
  FFF57B71  C315              mov.b   r5, [r1]
  FFF57B73  5825              movu.b  [r2], r5
  FFF57B75  6415              and     #1, r5
  FFF57B77  FDC654            shll    #6, r5, r4
  FFF57B7A  B02D              movu.b  1[r2], r5
  FFF57B7C  6A25              shar    #2, r5
  FFF57B7E  4B54              add     r5, r4
  FFF57B80  801C              mov.b   r4, 1[r1]
  FFF57B82  B02D              movu.b  1[r2], r5
  FFF57B84  6435              and     #3, r5
  FFF57B86  FDC554            shll    #5, r5, r4
  FFF57B89  B0A5              movu.b  2[r2], r5
  FFF57B8B  6A35              shar    #3, r5
  FFF57B8D  4B54              add     r5, r4
  FFF57B8F  8094              mov.b   r4, 2[r1]
  FFF57B91  B0A5              movu.b  2[r2], r5
  FFF57B93  6475              and     #7, r5
  FFF57B95  FDC454            shll    #4, r5, r4
  FFF57B98  B0AD              movu.b  3[r2], r5
  FFF57B9A  6A45              shar    #4, r5
  FFF57B9C  4B54              add     r5, r4
  FFF57B9E  809C              mov.b   r4, 3[r1]
  FFF57BA0  B0AD              movu.b  3[r2], r5
  FFF57BA2  64F5              and     #0Fh, r5
  FFF57BA4  FDC354            shll    #3, r5, r4
  FFF57BA7  B125              movu.b  4[r2], r5
  FFF57BA9  6A55              shar    #5, r5
  FFF57BAB  4B54              add     r5, r4
  FFF57BAD  8114              mov.b   r4, 4[r1]
  FFF57BAF  B125              movu.b  4[r2], r5
  FFF57BB1  75251F            and     #1Fh, r5
  FFF57BB4  FDC254            shll    #2, r5, r4
  FFF57BB7  B12D              movu.b  5[r2], r5
  FFF57BB9  6A65              shar    #6, r5
  FFF57BBB  4B54              add     r5, r4
  FFF57BBD  811C              mov.b   r4, 5[r1]
  FFF57BBF  B12D              movu.b  5[r2], r5
  FFF57BC1  75253F            and     #3Fh, r5 ; '?'
  FFF57BC4  FDC154            shll    #1, r5, r4
  FFF57BC7  B1A5              movu.b  6[r2], r5
  FFF57BC9  6A75              shar    #7, r5
  FFF57BCB  4B54              add     r5, r4
  FFF57BCD  8194              mov.b   r4, 6[r1]
  FFF57BCF  B1A5              movu.b  6[r2], r5
  FFF57BD1  7A75              bclr    #7, r5
  FFF57BD3  819D              mov.b   r5, 7[r1]
  FFF57BD5  02                rts
