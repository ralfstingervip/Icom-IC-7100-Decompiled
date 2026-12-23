; ============================================================================
; Function: sub_FFF5DCAB
; Address:  0xFFF5DCAB - 0xFFF5DCD5 (size=42 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5F16E (sub_FFF5F01A) [Code_Near_Call]
;   <- 0xFFF634CE (sub_FFF634B1) [Code_Near_Call]
; ============================================================================

sub_FFF5DCAB:
  ; XREF IN: 0xFFF5F16E(Code_Near_Call), 0xFFF634CE(Code_Near_Call)
  FFF5DCAB  EF15              mov.l   r1, r5
  FFF5DCAD  6101              cmp     #0, r1
  FFF5DCAF  2010              beq.b   loc_FFF5DCBF  ; XREF OUT: 0xFFF5DCBF:loc_FFF5DCBF
  FFF5DCB1  FB1227160100      mov.l   #byte_11627, r1  ; XREF OUT: 0x00011627:byte_11627
  FFF5DCB7  EF52              mov.l   r5, r2
  FFF5DCB9  FB36FF            mov.l   #-1, r3
  FFF5DCBC  7F87              smovu
  FFF5DCBE  0A                bra.s   loc_FFF5DCC8  ; XREF OUT: 0xFFF5DCC8:loc_FFF5DCC8
loc_FFF5DCBF:
  ; XREF IN: 0xFFF5DCAF(Code_Near_Jump)
  FFF5DCBF  FB5227160100      mov.l   #byte_11627, r5  ; XREF OUT: 0x00011627:byte_11627
  FFF5DCC5  F85400            mov.b   #0, [r5]
loc_FFF5DCC8:
  ; XREF IN: 0xFFF5DCBE(Code_Near_Jump)
  FFF5DCC8  FB4298140000      mov.l   #byte_1498, r4  ; XREF OUT: 0x00001498:byte_1498
  FFF5DCCE  F8423C690000      mov.l   #byte_693C, [r4]  ; XREF OUT: 0x0000693C:byte_693C
  FFF5DCD4  02                rts
