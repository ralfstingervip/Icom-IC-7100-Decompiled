; ============================================================================
; Function: sub_FFF3BD76
; Address:  0xFFF3BD76 - 0xFFF3BD89 (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF22DD2 (sub_FFF22E6C) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3BD1D (sub_FFF3BD1D) [Code_Near_Call]
; ============================================================================

sub_FFF3BD76:
  ; XREF IN: 0xFFF22DD2(Code_Near_Call)
  FFF3BD76  5F11              movu.w  r1, r1
  FFF3BD78  39A5FF            bsr.w   sub_FFF3BD1D  ; XREF OUT: 0xFFF3BD1D:sub_FFF3BD1D
  FFF3BD7B  B415              movu.b  10h[r1], r5
  FFF3BD7D  6DA5              shll    #1Ah, r5
  FFF3BD7F  69E5              shlr    #1Eh, r5
  FFF3BD81  5B54              movu.b  r5, r4
  FFF3BD83  6134              cmp     #3, r4
  FFF3BD85  FCDB10            sceq.l  r1
  FFF3BD88  02                rts
