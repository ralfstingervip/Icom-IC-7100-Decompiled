; ============================================================================
; Function: sub_FFF493D6
; Address:  0xFFF493D6 - 0xFFF493EC (size=22 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4949B (sub_FFF4947C) [Code_Near_Call]
;   <- 0xFFF494A2 (sub_FFF4947C) [Code_Near_Call]
; ============================================================================

sub_FFF493D6:
  ; XREF IN: 0xFFF4949B(Code_Near_Call), 0xFFF494A2(Code_Near_Call)
  FFF493D6  B115              movu.b  4[r1], r5
  FFF493D8  B89C              movu.w  6[r1], r4
  FFF493DA  771560EA00        mul     #0EA60h, r5
  FFF493DF  4B54              add     r5, r4
  FFF493E1  B09D              movu.b  3[r1], r5
  FFF493E3  771580EE36        mul     #36EE80h, r5
  FFF493E8  FF2145            add     r4, r5, r1
  FFF493EB  02                rts
