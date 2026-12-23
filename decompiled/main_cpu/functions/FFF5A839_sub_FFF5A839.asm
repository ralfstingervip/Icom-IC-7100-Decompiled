; ============================================================================
; Function: sub_FFF5A839
; Address:  0xFFF5A839 - 0xFFF5A847 (size=14 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF3F083 (sub_FFF3EFFB) [Code_Near_Call]
;   <- 0xFFF4D291 (sub_FFF4D28F) [Code_Near_Call]
;   <- 0xFFF4D349 (sub_FFF4D2B3) [Code_Near_Call]
;   <- 0xFFF56CD4 (sub_FFF56CD2) [Code_Near_Call]
;   <- 0xFFF5A5FD (sub_FFF5A5F7) [Code_Near_Call]
; ============================================================================

sub_FFF5A839:
  ; XREF IN: 0xFFF3F083(Code_Near_Call), 0xFFF4D291(Code_Near_Call), 0xFFF4D349(Code_Near_Call), 0xFFF56CD4(Code_Near_Call), 0xFFF5A5FD(Code_Near_Call)
  FFF5A839  5B11              movu.b  r1, r1
  FFF5A83B  FB5298FB0000      mov.l   #byte_FB98, r5  ; XREF OUT: 0x0000FB98:byte_FB98
  FFF5A841  6101              cmp     #0, r1
  FFF5A843  FCFC51            bmne    #7, [r5].b
  FFF5A846  02                rts
