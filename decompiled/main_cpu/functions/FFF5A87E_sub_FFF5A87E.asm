; ============================================================================
; Function: sub_FFF5A87E
; Address:  0xFFF5A87E - 0xFFF5A8A8 (size=42 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4D5B4 (sub_FFF4D5B4) [Code_Near_Jump]
;   <- 0xFFF5A8AB (sub_FFF5A8A8) [Code_Near_Jump]
; ============================================================================

sub_FFF5A87E:
  ; XREF IN: 0xFFF4D5B4(Code_Near_Jump), 0xFFF5A8AB(Code_Near_Jump)
  FFF5A87E  754414            mov.l   #14h, r4
  FFF5A881  FB5248D00000      mov.l   #byte_D048, r5  ; XREF OUT: 0x0000D048:byte_D048
  FFF5A887  7543FF            mov.l   #-1, r3
loc_FFF5A88A:
  ; XREF IN: 0xFFF5A88F(Code_Near_Jump)
  FFF5A88A  FD2053            mov.b   r3, [r5+]
  FFF5A88D  6014              sub     #1, r4
  FFF5A88F  21FB              bne.b   loc_FFF5A88A  ; XREF OUT: 0xFFF5A88A:loc_FFF5A88A
  FFF5A891  FB1297FC0000      mov.l   #byte_FC97, r1  ; XREF OUT: 0x0000FC97:byte_FC97
  FFF5A897  6633              mov.l   #3, r3
  FFF5A899  7542FF            mov.l   #-1, r2
  FFF5A89C  7F88              sstr.b
  FFF5A89E  FB42F6FB0000      mov.l   #byte_FBF6, r4  ; XREF OUT: 0x0000FBF6:byte_FBF6
  FFF5A8A4  F84400            mov.b   #0, [r4]
  FFF5A8A7  02                rts
