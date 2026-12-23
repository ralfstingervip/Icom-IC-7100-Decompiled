; ============================================================================
; Function: sub_FFF5A84E
; Address:  0xFFF5A84E - 0xFFF5A877 (size=41 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4D470 (sub_FFF4D470) [Code_Near_Jump]
;   <- 0xFFF5A8A8 (sub_FFF5A8A8) [Code_Near_Call]
; ============================================================================

sub_FFF5A84E:
  ; XREF IN: 0xFFF4D470(Code_Near_Jump), 0xFFF5A8A8(Code_Near_Call)
  FFF5A84E  66A4              mov.l   #0Ah, r4
  FFF5A850  FB523ED00000      mov.l   #byte_D03E, r5  ; XREF OUT: 0x0000D03E:byte_D03E
  FFF5A856  7543FF            mov.l   #-1, r3
loc_FFF5A859:
  ; XREF IN: 0xFFF5A85E(Code_Near_Jump)
  FFF5A859  FD2053            mov.b   r3, [r5+]
  FFF5A85C  6014              sub     #1, r4
  FFF5A85E  21FB              bne.b   loc_FFF5A859  ; XREF OUT: 0xFFF5A859:loc_FFF5A859
  FFF5A860  FB12F4FB0000      mov.l   #byte_FBF4, r1  ; XREF OUT: 0x0000FBF4:byte_FBF4
  FFF5A866  6623              mov.l   #2, r3
  FFF5A868  7542FF            mov.l   #-1, r2
  FFF5A86B  7F88              sstr.b
  FFF5A86D  FB42A3FB0000      mov.l   #byte_FBA3, r4  ; XREF OUT: 0x0000FBA3:byte_FBA3
  FFF5A873  F84400            mov.b   #0, [r4]
  FFF5A876  02                rts
