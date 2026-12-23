; ============================================================================
; Function: sub_FFF552A5
; Address:  0xFFF552A5 - 0xFFF552C0 (size=27 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF55747 (sub_FFF5573B) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5BB70 (sub_FFF5BB70) [Code_Near_Call]
;   -> 0xFFF3C300 (sub_FFF3C300) [Code_Near_Jump]
; ============================================================================

sub_FFF552A5:
  ; XREF IN: 0xFFF55747(Code_Near_Call)
  FFF552A5  FB421AF20000      mov.l   #byte_F21A, r4  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF552AB  B049              movu.b  1[r4], r1
  FFF552AD  05C36800          bsr.a   sub_FFF5BB70  ; XREF OUT: 0xFFF5BB70:sub_FFF5BB70
  FFF552B1  FB421AF20000      mov.l   #byte_F21A, r4  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF552B7  8141              mov.b   r1, 4[r4]
  FFF552B9  75417B            mov.l   #7Bh, r1 ; '{'
  FFF552BC  044470FE          bra.a   sub_FFF3C300  ; XREF OUT: 0xFFF3C300:sub_FFF3C300
