; ============================================================================
; Function: sub_FFF77CAA
; Address:  0xFFF77CAA - 0xFFF77CE9 (size=63 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF775C9 (sub_FFF774B3) [Code_Near_Call]
;   <- 0xFFF775D3 (sub_FFF774B3) [Code_Near_Call]
;   <- 0xFFF7760A (sub_FFF774B3) [Code_Near_Call]
;   <- 0xFFF77614 (sub_FFF774B3) [Code_Near_Call]
;   <- 0xFFF794BE (sub_FFF7949F) [Code_Near_Call]
;   <- 0xFFF794CD (sub_FFF7949F) [Code_Near_Call]
;   <- 0xFFF794DC (sub_FFF7949F) [Code_Near_Call]
;   <- 0xFFF79863 (sub_FFF797BA) [Code_Near_Call]
;   <- 0xFFF7986D (sub_FFF797BA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7700C (sub_FFF7700C) [Code_Near_Call]
; ============================================================================

sub_FFF77CAA:
  ; XREF IN: 0xFFF775C9(Code_Near_Call), 0xFFF775D3(Code_Near_Call), 0xFFF7760A(Code_Near_Call), 0xFFF77614(Code_Near_Call), 0xFFF794BE(Code_Near_Call), 0xFFF794CD(Code_Near_Call), 0xFFF794DC(Code_Near_Call), 0xFFF79863(Code_Near_Call), ... (+1)
  FFF77CAA  6E68              pushm   r6-r8
  FFF77CAC  EF38              mov.l   r3, r8
  FFF77CAE  EF27              mov.l   r2, r7
  FFF77CB0  EC16              mov.l   [r1], r6
  FFF77CB2  2E27              bra.b   loc_FFF77CD9  ; XREF OUT: 0xFFF77CD9:loc_FFF77CD9
loc_FFF77CB4:
  ; XREF IN: 0xFFF77CDB(Code_Near_Jump)
  FFF77CB4  EC65              mov.l   [r6], r5
  FFF77CB6  6105              cmp     #0, r5
  FFF77CB8  291F              blt.b   loc_FFF77CD7  ; XREF OUT: 0xFFF77CD7:loc_FFF77CD7
  FFF77CBA  6107              cmp     #0, r7
  FFF77CBC  2906              blt.b   loc_FFF77CC2  ; XREF OUT: 0xFFF77CC2:loc_FFF77CC2
  FFF77CBE  4775              cmp     r7, r5
  FFF77CC0  2117              bne.b   loc_FFF77CD7  ; XREF OUT: 0xFFF77CD7:loc_FFF77CD7
loc_FFF77CC2:
  ; XREF IN: 0xFFF77CBC(Code_Near_Jump)
  FFF77CC2  B965              movu.w  8[r6], r5
  FFF77CC4  7CA5              btst    #0Ah, r5
  FFF77CC6  2011              beq.b   loc_FFF77CD7  ; XREF OUT: 0xFFF77CD7:loc_FFF77CD7
  FFF77CC8  7CB5              btst    #0Bh, r5
  FFF77CCA  14                beq.s   loc_FFF77CCE  ; XREF OUT: 0xFFF77CCE:loc_FFF77CCE
  FFF77CCB  7C08              btst    #0, r8
  FFF77CCD  12                beq.s   loc_FFF77CD7  ; XREF OUT: 0xFFF77CD7:loc_FFF77CD7
loc_FFF77CCE:
  ; XREF IN: 0xFFF77CCA(Code_Near_Jump)
  FFF77CCE  EF61              mov.l   r6, r1
  FFF77CD0  393CF3            bsr.w   sub_FFF7700C  ; XREF OUT: 0xFFF7700C:sub_FFF7700C
  FFF77CD3  6101              cmp     #0, r1
  FFF77CD5  210D              bne.b   loc_FFF77CE2  ; XREF OUT: 0xFFF77CE2:loc_FFF77CE2
loc_FFF77CD7:
  ; XREF IN: 0xFFF77CB8(Code_Near_Jump), 0xFFF77CC0(Code_Near_Jump), 0xFFF77CC6(Code_Near_Jump), 0xFFF77CCD(Code_Near_Jump)
  FFF77CD7  A9EE              mov.l   1Ch[r6], r6
loc_FFF77CD9:
  ; XREF IN: 0xFFF77CB2(Code_Near_Jump)
  FFF77CD9  6106              cmp     #0, r6
  FFF77CDB  21D9              bne.b   loc_FFF77CB4  ; XREF OUT: 0xFFF77CB4:loc_FFF77CB4
  FFF77CDD  6601              mov.l   #0, r1
  FFF77CDF  3F6803            rtsd    #0Ch, r6-r8
loc_FFF77CE2:
  ; XREF IN: 0xFFF77CD5(Code_Near_Jump)
  FFF77CE2  FB1AFFB9          mov.l   #-4601h, r1
  FFF77CE6  3F6803            rtsd    #0Ch, r6-r8
