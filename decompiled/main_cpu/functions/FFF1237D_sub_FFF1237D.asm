; ============================================================================
; Function: sub_FFF1237D
; Address:  0xFFF1237D - 0xFFF123A0 (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF11DFA (sub_FFF11D3E) [Code_Near_Call]
; ============================================================================

sub_FFF1237D:
  ; XREF IN: 0xFFF11DFA(Code_Near_Call)
  FFF1237D  FB52748D0000      mov.l   #byte_8D74, r5  ; XREF OUT: 0x00008D74:byte_8D74
  FFF12383  F456              btst    #6, [r5].b
  FFF12385  211A              bne.b   loc_FFF1239F  ; XREF OUT: 0xFFF1239F:loc_FFF1239F
  FFF12387  FB42748D0000      mov.l   #byte_8D74, r4  ; XREF OUT: 0x00008D74:byte_8D74
  FFF1238D  B04D              movu.b  1[r4], r5
  FFF1238F  6105              cmp     #0, r5
  FFF12391  200E              beq.b   loc_FFF1239F  ; XREF OUT: 0xFFF1239F:loc_FFF1239F
  FFF12393  FB5243DA0000      mov.l   #byte_DA43, r5  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF12399  3CD300            mov.b   #0, 13h[r5]
  FFF1239C  3C4100            mov.b   #0, 1[r4]
loc_FFF1239F:
  ; XREF IN: 0xFFF12385(Code_Near_Jump), 0xFFF12391(Code_Near_Jump)
  FFF1239F  02                rts
