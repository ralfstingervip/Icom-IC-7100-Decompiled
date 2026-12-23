; ============================================================================
; Function: sub_FFF5055F
; Address:  0xFFF5055F - 0xFFF50579 (size=26 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF505F3 (sub_FFF505CB) [Code_Near_Call]
;   <- 0xFFF50600 (sub_FFF505CB) [Code_Near_Call]
; ============================================================================

sub_FFF5055F:
  ; XREF IN: 0xFFF505F3(Code_Near_Call), 0xFFF50600(Code_Near_Call)
  FFF5055F  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF50565  5845              movu.b  [r4], r5
  FFF50567  6105              cmp     #0, r5
  FFF50569  200D              beq.b   loc_FFF50576  ; XREF OUT: 0xFFF50576:loc_FFF50576
  FFF5056B  FB52E0E90000      mov.l   #byte_E9E0, r5  ; XREF OUT: 0x0000E9E0:byte_E9E0
  FFF50571  6611              mov.l   #1, r1
  FFF50573  F454              btst    #4, [r5].b
  FFF50575  13                beq.s   loc_FFF50578  ; XREF OUT: 0xFFF50578:loc_FFF50578
loc_FFF50576:
  ; XREF IN: 0xFFF50569(Code_Near_Jump)
  FFF50576  6601              mov.l   #0, r1
loc_FFF50578:
  ; XREF IN: 0xFFF50575(Code_Near_Jump)
  FFF50578  02                rts
