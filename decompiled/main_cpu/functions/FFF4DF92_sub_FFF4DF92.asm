; ============================================================================
; Function: sub_FFF4DF92
; Address:  0xFFF4DF92 - 0xFFF4DFD2 (size=64 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2E431 (sub_FFF2E41D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF4DF2A (sub_FFF4DF2A) [Code_Near_Jump]
; ============================================================================

sub_FFF4DF92:
  ; XREF IN: 0xFFF2E431(Code_Near_Call)
  FFF4DF92  6E68              pushm   r6-r8
  FFF4DF94  5B18              movu.b  r1, r8
  FFF4DF96  FB4296D60000      mov.l   #byte_D696, r4  ; XREF OUT: 0x0000D696:byte_D696
  FFF4DF9C  EF87              mov.l   r8, r7
  FFF4DF9E  4448              cmp     [r4], r8
  FFF4DFA0  2110              bne.b   loc_FFF4DFB0  ; XREF OUT: 0xFFF4DFB0:loc_FFF4DFB0
  FFF4DFA2  FB1297D60000      mov.l   #byte_D697, r1  ; XREF OUT: 0x0000D697:byte_D697
  FFF4DFA8  754314            mov.l   #14h, r3
  FFF4DFAB  754220            mov.l   #20h, r2 ; ' '
  FFF4DFAE  7F88              sstr.b
loc_FFF4DFB0:
  ; XREF IN: 0xFFF4DFA0(Code_Near_Jump)
  FFF4DFB0  6437              and     #3, r7
  FFF4DFB2  EF75              mov.l   r7, r5
  FFF4DFB4  FB6204090000      mov.l   #byte_904, r6  ; XREF OUT: 0x00000904:byte_904
  FFF4DFBA  751514            mul     #14h, r5
  FFF4DFBD  4B56              add     r5, r6
  FFF4DFBF  EF61              mov.l   r6, r1
  FFF4DFC1  754314            mov.l   #14h, r3
  FFF4DFC4  754220            mov.l   #20h, r2 ; ' '
  FFF4DFC7  7F88              sstr.b
  FFF4DFC9  EF61              mov.l   r6, r1
  FFF4DFCB  EF82              mov.l   r8, r2
  FFF4DFCD  6F68              popm    r6-r8
  FFF4DFCF  385BFF            bra.w   sub_FFF4DF2A  ; XREF OUT: 0xFFF4DF2A:sub_FFF4DF2A
