; ============================================================================
; Function: sub_FFF3BE25
; Address:  0xFFF3BE25 - 0xFFF3BE33 (size=14 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF1F86A (sub_FFF239AC) [Code_Near_Call]
;   <- 0xFFF2B826 (sub_FFF2B808) [Code_Near_Call]
;   <- 0xFFF2B88F (sub_FFF2B87B) [Code_Near_Call]
;   <- 0xFFF2BAC1 (sub_FFF2B8AD) [Code_Near_Call]
;   <- 0xFFF2BEC9 (sub_FFF2BEC1) [Code_Near_Call]
;   <- 0xFFF2DE40 (sub_FFF2DE2F) [Code_Near_Call]
;   <- 0xFFF2E626 (sub_FFF38DB3) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3BD1D (sub_FFF3BD1D) [Code_Near_Call]
; ============================================================================

sub_FFF3BE25:
  ; XREF IN: 0xFFF1F86A(Code_Near_Call), 0xFFF2B826(Code_Near_Call), 0xFFF2B88F(Code_Near_Call), 0xFFF2BAC1(Code_Near_Call), 0xFFF2BEC9(Code_Near_Call), 0xFFF2DE40(Code_Near_Call), 0xFFF2E626(Code_Near_Call)
  FFF3BE25  5F11              movu.w  r1, r1
  FFF3BE27  39F6FE            bsr.w   sub_FFF3BD1D  ; XREF OUT: 0xFFF3BD1D:sub_FFF3BD1D
  FFF3BE2A  B495              movu.b  12h[r1], r5
  FFF3BE2C  6DD5              shll    #1Dh, r5
  FFF3BE2E  69E5              shlr    #1Eh, r5
  FFF3BE30  5B51              movu.b  r5, r1
  FFF3BE32  02                rts
