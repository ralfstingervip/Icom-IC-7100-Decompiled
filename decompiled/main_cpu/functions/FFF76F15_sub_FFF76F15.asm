; ============================================================================
; Function: sub_FFF76F15
; Address:  0xFFF76F15 - 0xFFF76F3C (size=39 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF76FDA (sub_FFF76FC0) [Code_Near_Call]
;   <- 0xFFF76FF0 (sub_FFF76FC0) [Code_Near_Call]
;   <- 0xFFF77006 (sub_FFF76FC0) [Code_Near_Call]
;   <- 0xFFF773B7 (sub_FFF773A0) [Code_Near_Jump]
;   <- 0xFFF773E3 (sub_FFF773D6) [Code_Near_Jump]
;   <- 0xFFF77428 (sub_FFF7741B) [Code_Near_Jump]
;   <- 0xFFF77475 (sub_FFF77464) [Code_Near_Jump]
;   <- 0xFFF774AF (sub_FFF774A0) [Code_Near_Jump]
;   <- 0xFFF780AE (sub_FFF78099) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF7A54B (sub_FFF7A54B) [Code_Near_Call]
; ============================================================================

sub_FFF76F15:
  ; XREF IN: 0xFFF76FDA(Code_Near_Call), 0xFFF76FF0(Code_Near_Call), 0xFFF77006(Code_Near_Call), 0xFFF773B7(Code_Near_Jump), 0xFFF773E3(Code_Near_Jump), 0xFFF77428(Code_Near_Jump), 0xFFF77475(Code_Near_Jump), 0xFFF774AF(Code_Near_Jump), ... (+1)
  FFF76F15  6E67              pushm   r6-r7
  FFF76F17  FB42EC2B0000      mov.l   #byte_2BEC, r4  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF76F1D  EC45              mov.l   [r4], r5
  FFF76F1F  EF17              mov.l   r1, r7
  FFF76F21  AADE              mov.l   2Ch[r5], r6
  FFF76F23  2E12              bra.b   loc_FFF76F35  ; XREF OUT: 0xFFF76F35:loc_FFF76F35
loc_FFF76F25:
  ; XREF IN: 0xFFF76F37(Code_Near_Jump)
  FFF76F25  06856702          cmp     8[r6].l, r7
  FFF76F29  1A                bne.s   loc_FFF76F33  ; XREF OUT: 0xFFF76F33:loc_FFF76F33
  FFF76F2A  3E6200            mov.l   #0, 8[r6]
  FFF76F2D  A869              mov.l   4[r6], r1
  FFF76F2F  051C3600          bsr.a   sub_FFF7A54B  ; XREF OUT: 0xFFF7A54B:sub_FFF7A54B
loc_FFF76F33:
  ; XREF IN: 0xFFF76F29(Code_Near_Jump)
  FFF76F33  A96E              mov.l   14h[r6], r6
loc_FFF76F35:
  ; XREF IN: 0xFFF76F23(Code_Near_Jump)
  FFF76F35  6106              cmp     #0, r6
  FFF76F37  21EE              bne.b   loc_FFF76F25  ; XREF OUT: 0xFFF76F25:loc_FFF76F25
  FFF76F39  3F6702            rtsd    #8, r6-r7
