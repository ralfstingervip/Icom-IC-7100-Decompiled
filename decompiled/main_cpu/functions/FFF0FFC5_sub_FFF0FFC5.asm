; ============================================================================
; Function: sub_FFF0FFC5
; Address:  0xFFF0FFC5 - 0xFFF0FFDE (size=25 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F696 (sub_FFF0F487) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF11D35 (sub_FFF11D35) [Code_Near_Call]
;   -> 0xFFF0FF68 (sub_FFF0FF68) [Code_Near_Jump]
;   -> 0xFFF11A3B (sub_FFF11A3B) [Code_Near_Jump]
; ============================================================================

sub_FFF0FFC5:
  ; XREF IN: 0xFFF0F696(Code_Near_Call)
  FFF0FFC5  05701D00          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF0FFC9  6101              cmp     #0, r1
  FFF0FFCB  210F              bne.b   loc_FFF0FFDA  ; XREF OUT: 0xFFF0FFDA:loc_FFF0FFDA
  FFF0FFCD  FB1210C10000      mov.l   #byte_C110, r1  ; XREF OUT: 0x0000C110:byte_C110
  FFF0FFD3  7543FF            mov.l   #-1, r3
  FFF0FFD6  6602              mov.l   #0, r2
  FFF0FFD8  2E90              bra.b   sub_FFF0FF68  ; XREF OUT: 0xFFF0FF68:sub_FFF0FF68
loc_FFF0FFDA:
  ; XREF IN: 0xFFF0FFCB(Code_Near_Jump)
  FFF0FFDA  04611A00          bra.a   sub_FFF11A3B  ; XREF OUT: 0xFFF11A3B:sub_FFF11A3B
