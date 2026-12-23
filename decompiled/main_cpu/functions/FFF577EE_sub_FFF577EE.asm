; ============================================================================
; Function: sub_FFF577EE
; Address:  0xFFF577EE - 0xFFF577FA (size=12 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4D2A1 (sub_FFF4D2A1) [Code_Near_Jump]
; ============================================================================

sub_FFF577EE:
  ; XREF IN: 0xFFF4D2A1(Code_Near_Jump)
  FFF577EE  FB42B40F0000      mov.l   #byte_FB4, r4  ; XREF OUT: 0x00000FB4:byte_FB4
  FFF577F4  A8CD              mov.l   0Ch[r4], r5
  FFF577F6  715153            add     #53h, r5, r1 ; 'S'
  FFF577F9  02                rts
