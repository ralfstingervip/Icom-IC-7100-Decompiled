; ============================================================================
; Function: sub_FFF46690
; Address:  0xFFF46690 - 0xFFF466A9 (size=25 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF465C9 (sub_FFF4655C) [Code_Near_Call]
;   <- 0xFFF480B8 (sub_FFF48087) [Code_Near_Call]
; ============================================================================

sub_FFF46690:
  ; XREF IN: 0xFFF465C9(Code_Near_Call), 0xFFF480B8(Code_Near_Call)
  FFF46690  6604              mov.l   #0, r4
  FFF46692  5B22              movu.b  r2, r2
  FFF46694  2E10              bra.b   loc_FFF466A4  ; XREF OUT: 0xFFF466A4:loc_FFF466A4
loc_FFF46696:
  ; XREF IN: 0xFFF466A6(Code_Near_Jump)
  FFF46696  5815              movu.b  [r1], r5
  FFF46698  7555F0            cmp     #-10h, r5
  FFF4669B  2905              blt.b   loc_FFF466A0  ; XREF OUT: 0xFFF466A0:loc_FFF466A0
  FFF4669D  F8145F            mov.b   #5Fh, [r1] ; '_'
loc_FFF466A0:
  ; XREF IN: 0xFFF4669B(Code_Near_Jump)
  FFF466A0  6211              add     #1, r1
  FFF466A2  6214              add     #1, r4
loc_FFF466A4:
  ; XREF IN: 0xFFF46694(Code_Near_Jump)
  FFF466A4  4724              cmp     r2, r4
  FFF466A6  29F0              blt.b   loc_FFF46696  ; XREF OUT: 0xFFF46696:loc_FFF46696
  FFF466A8  02                rts
