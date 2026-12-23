; ============================================================================
; Function: sub_FFF1EC0A
; Address:  0xFFF1EC0A - 0xFFF1EC50 (size=70 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1EBC7 (sub_FFF1EBB1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AA89 (sub_FFF1AA89) [Code_Near_Call]
; ============================================================================

sub_FFF1EC0A:
  ; XREF IN: 0xFFF1EBC7(Code_Near_Call)
  FFF1EC0A  7EA6              push.l  r6
  FFF1EC0C  60C0              sub     #0Ch, sp
  FFF1EC0E  EF16              mov.l   r1, r6
  FFF1EC10  EF01              mov.l   sp, r1
  FFF1EC12  FB22B6B50000      mov.l   #byte_B5B6, r2  ; XREF OUT: 0x0000B5B6:byte_B5B6
  FFF1EC18  6653              mov.l   #5, r3
  FFF1EC1A  7F8F              smovf
  FFF1EC1C  FB4204AB0000      mov.l   #byte_AB04, r4  ; XREF OUT: 0x0000AB04:byte_AB04
  FFF1EC22  C44005            mov.b   [r4], 0Ch+var_7[sp]
  FFF1EC25  710306            add     #0Ch+var_6, sp, r3
  FFF1EC28  FB423FAA0000      mov.l   #byte_AA3F, r4  ; XREF OUT: 0x0000AA3F:byte_AA3F
  FFF1EC2E  5B62              movu.b  r6, r2
  FFF1EC30  E043              mov.l   [r4], [r3]
  FFF1EC32  7552FF            cmp     #-1, r2
  FFF1EC35  2110              bne.b   loc_FFF1EC45  ; XREF OUT: 0xFFF1EC45:loc_FFF1EC45
  FFF1EC37  FB52FCAA0000      mov.l   #byte_AAFC, r5  ; XREF OUT: 0x0000AAFC:byte_AAFC
  FFF1EC3D  F453              btst    #3, [r5].b
  FFF1EC3F  FCDB52            scgeu.l r5
  FFF1EC42  EF51              mov.l   r5, r1
  FFF1EC44  0F                bra.s   loc_FFF1EC4B  ; XREF OUT: 0xFFF1EC4B:loc_FFF1EC4B
loc_FFF1EC45:
  ; XREF IN: 0xFFF1EC35(Code_Near_Jump)
  FFF1EC45  EF01              mov.l   sp, r1
  FFF1EC47  0542BEFF          bsr.a   sub_FFF1AA89  ; XREF OUT: 0xFFF1AA89:sub_FFF1AA89
loc_FFF1EC4B:
  ; XREF IN: 0xFFF1EC44(Code_Near_Jump)
  FFF1EC4B  5B11              movu.b  r1, r1
  FFF1EC4D  3F6604            rtsd    #10h, r6-r6
