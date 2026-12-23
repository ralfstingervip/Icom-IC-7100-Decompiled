; ============================================================================
; Function: sub_FFF4F20F
; Address:  0xFFF4F20F - 0xFFF4F2D1 (size=194 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4DC87 (sub_FFF4DC4D) [Code_Near_Call]
; ============================================================================

sub_FFF4F20F:
  ; XREF IN: 0xFFF4DC87(Code_Near_Call)
  FFF4F20F  6605              mov.l   #0, r5
  FFF4F211  FB42E2E90000      mov.l   #byte_E9E2, r4  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF4F217  C345              mov.b   r5, [r4]
  FFF4F219  FB42E4E90000      mov.l   #byte_E9E4, r4  ; XREF OUT: 0x0000E9E4:byte_E9E4
  FFF4F21F  C345              mov.b   r5, [r4]
  FFF4F221  FB42E5E90000      mov.l   #byte_E9E5, r4  ; XREF OUT: 0x0000E9E5:byte_E9E5
  FFF4F227  C345              mov.b   r5, [r4]
  FFF4F229  FB52E2E90000      mov.l   #byte_E9E2, r5  ; XREF OUT: 0x0000E9E2:byte_E9E2
  FFF4F22F  FB42E1E90000      mov.l   #byte_E9E1, r4  ; XREF OUT: 0x0000E9E1:byte_E9E1
  FFF4F235  F05E              bclr    #6, [r5].b
  FFF4F237  5845              movu.b  [r4], r5
  FFF4F239  FB1256EA0000      mov.l   #byte_EA56, r1  ; XREF OUT: 0x0000EA56:byte_EA56
  FFF4F23F  752567            and     #67h, r5 ; 'g'
  FFF4F242  753560            or      #60h, r5 ; '`'
  FFF4F245  C345              mov.b   r5, [r4]
  FFF4F247  FB5242EA0000      mov.l   #byte_EA42, r5  ; XREF OUT: 0x0000EA42:byte_EA42
  FFF4F24D  FB42E3E90000      mov.l   #byte_E9E3, r4  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF4F253  F85400            mov.b   #0, [r5]
  FFF4F256  FB522EEA0000      mov.l   #byte_EA2E, r5  ; XREF OUT: 0x0000EA2E:byte_EA2E
  FFF4F25C  F84400            mov.b   #0, [r4]
  FFF4F25F  F85400            mov.b   #0, [r5]
  FFF4F262  754314            mov.l   #14h, r3
  FFF4F265  754220            mov.l   #20h, r2 ; ' '
  FFF4F268  7F88              sstr.b
  FFF4F26A  FB12F4E90000      mov.l   #byte_E9F4, r1  ; XREF OUT: 0x0000E9F4:byte_E9F4
  FFF4F270  66C3              mov.l   #0Ch, r3
  FFF4F272  754220            mov.l   #20h, r2 ; ' '
  FFF4F275  7F88              sstr.b
  FFF4F277  FB1200EA0000      mov.l   #byte_EA00, r1  ; XREF OUT: 0x0000EA00:byte_EA00
  FFF4F27D  6683              mov.l   #8, r3
  FFF4F27F  754220            mov.l   #20h, r2 ; ' '
  FFF4F282  7F88              sstr.b
  FFF4F284  FB1208EA0000      mov.l   #byte_EA08, r1  ; XREF OUT: 0x0000EA08:byte_EA08
  FFF4F28A  6683              mov.l   #8, r3
  FFF4F28C  754220            mov.l   #20h, r2 ; ' '
  FFF4F28F  7F88              sstr.b
  FFF4F291  FB1210EA0000      mov.l   #byte_EA10, r1  ; XREF OUT: 0x0000EA10:byte_EA10
  FFF4F297  6683              mov.l   #8, r3
  FFF4F299  754220            mov.l   #20h, r2 ; ' '
  FFF4F29C  7F88              sstr.b
  FFF4F29E  FB52E7E90000      mov.l   #byte_E9E7, r5  ; XREF OUT: 0x0000E9E7:byte_E9E7
  FFF4F2A4  F057              bset    #7, [r5].b
  FFF4F2A6  F056              bset    #6, [r5].b
  FFF4F2A8  FB422E3E0000      mov.l   #byte_3E2E, r4  ; XREF OUT: 0x00003E2E:byte_3E2E
  FFF4F2AE  F84500            mov.w   #0, [r4]
  FFF4F2B1  FB12E8E90000      mov.l   #byte_E9E8, r1  ; XREF OUT: 0x0000E9E8:byte_E9E8
  FFF4F2B7  66C3              mov.l   #0Ch, r3
  FFF4F2B9  754220            mov.l   #20h, r2 ; ' '
  FFF4F2BC  7F88              sstr.b
  FFF4F2BE  FB429CE80000      mov.l   #byte_E89C, r4  ; XREF OUT: 0x0000E89C:byte_E89C
  FFF4F2C4  F84400            mov.b   #0, [r4]
  FFF4F2C7  FB4207E70000      mov.l   #byte_E707, r4  ; XREF OUT: 0x0000E707:byte_E707
  FFF4F2CD  F84401            mov.b   #1, [r4]
  FFF4F2D0  02                rts
