; ============================================================================
; Function: sub_FFF1F761
; Address:  0xFFF1F761 - 0xFFF1F7A5 (size=68 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF1032E (sub_FFF10309) [Code_Near_Jump]
;   <- 0xFFF1F7A7 (sub_FFF1F7A5) [Code_Near_Jump]
;   <- 0xFFF1F7AB (sub_FFF1F7A9) [Code_Near_Jump]
;   <- 0xFFF22440 (sub_FFF223EC) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF1AC5E (sub_FFF1AC5E) [Code_Near_Call]
;   -> 0xFFF2AF36 (sub_FFF2AF36) [Code_Near_Call]
;   -> 0xFFF2B0FD (sub_FFF2B0FD) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
;   -> 0xFFF14568 (sub_FFF14568) [Code_Near_Call]
; ============================================================================

sub_FFF1F761:
  ; XREF IN: 0xFFF1032E(Code_Near_Jump), 0xFFF1F7A7(Code_Near_Jump), 0xFFF1F7AB(Code_Near_Jump), 0xFFF22440(Code_Near_Call)
  FFF1F761  7EA6              push.l  r6
  FFF1F763  FB6254080000      mov.l   #byte_854, r6  ; XREF OUT: 0x00000854:byte_854
  FFF1F769  5B14              movu.b  r1, r4
  FFF1F76B  B5E1              movu.b  16h[r6], r1
  FFF1F76D  75436D            mov.l   #6Dh, r3 ; 'm'
  FFF1F770  6612              mov.l   #1, r2
  FFF1F772  05ECB4FF          bsr.a   sub_FFF1AC5E  ; XREF OUT: 0xFFF1AC5E:sub_FFF1AC5E
  FFF1F776  EF12              mov.l   r1, r2
  FFF1F778  85E1              mov.b   r1, 16h[r6]
  FFF1F77A  B5E9              movu.b  17h[r6], r1
  FFF1F77C  05BAB700          bsr.a   sub_FFF2AF36  ; XREF OUT: 0xFFF2AF36:sub_FFF2AF36
  FFF1F780  6101              cmp     #0, r1
  FFF1F782  2110              bne.b   loc_FFF1F792  ; XREF OUT: 0xFFF1F792:loc_FFF1F792
  FFF1F784  B5E2              movu.b  16h[r6], r2
  FFF1F786  B5E9              movu.b  17h[r6], r1
  FFF1F788  0575B900          bsr.a   sub_FFF2B0FD  ; XREF OUT: 0xFFF2B0FD:sub_FFF2B0FD
  FFF1F78C  6611              mov.l   #1, r1
  FFF1F78E  05CB8F00          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
loc_FFF1F792:
  ; XREF IN: 0xFFF1F782(Code_Near_Jump)
  FFF1F792  6611              mov.l   #1, r1
  FFF1F794  05D44DFF          bsr.a   sub_FFF14568  ; XREF OUT: 0xFFF14568:sub_FFF14568
  FFF1F798  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1F79E  F054              bset    #4, [r5].b
  FFF1F7A0  6601              mov.l   #0, r1
  FFF1F7A2  3F6601            rtsd    #4, r6-r6
