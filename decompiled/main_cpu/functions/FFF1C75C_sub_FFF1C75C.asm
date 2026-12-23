; ============================================================================
; Function: sub_FFF1C75C
; Address:  0xFFF1C75C - 0xFFF1C774 (size=24 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0C1F8 (sub_FFF0C1E9) [Code_Near_Jump]
;   <- 0xFFF0C20B (sub_FFF0C1FC) [Code_Near_Jump]
;   <- 0xFFF1C030 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF0C17D (sub_FFF0C17D) [Code_Near_Call]
;   -> 0xFFF0C2E0 (sub_FFF0C2E0) [Code_Near_Jump]
; ============================================================================

sub_FFF1C75C:
  ; XREF IN: 0xFFF0C1F8(Code_Near_Jump), 0xFFF0C20B(Code_Near_Jump), 0xFFF1C030(Code_Near_Call)
  FFF1C75C  0521FAFE          bsr.a   sub_FFF0C17D  ; XREF OUT: 0xFFF0C17D:sub_FFF0C17D
  FFF1C760  6101              cmp     #0, r1
  FFF1C762  210C              bne.b   loc_FFF1C76E  ; XREF OUT: 0xFFF1C76E:loc_FFF1C76E
  FFF1C764  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF1C76A  594169            movu.b  69h[r4], r1
  FFF1C76D  0B                bra.s   loc_FFF1C770  ; XREF OUT: 0xFFF1C770:loc_FFF1C770
loc_FFF1C76E:
  ; XREF IN: 0xFFF1C762(Code_Near_Jump)
  FFF1C76E  6631              mov.l   #3, r1
loc_FFF1C770:
  ; XREF IN: 0xFFF1C76D(Code_Near_Jump)
  FFF1C770  0470FBFE          bra.a   sub_FFF0C2E0  ; XREF OUT: 0xFFF0C2E0:sub_FFF0C2E0
