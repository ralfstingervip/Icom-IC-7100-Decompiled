; ============================================================================
; Function: sub_FFF53DF6
; Address:  0xFFF53DF6 - 0xFFF53E4D (size=87 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF31819 (sub_FFF31819) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57B6D (sub_FFF57B6D) [Code_Near_Call]
; ============================================================================

sub_FFF53DF6:
  ; XREF IN: 0xFFF31819(Code_Near_Call)
  FFF53DF6  6E68              pushm   r6-r8
  FFF53DF8  FB1204090000      mov.l   #byte_904, r1  ; XREF OUT: 0x00000904:byte_904
  FFF53DFE  FB2280F10000      mov.l   #byte_F180, r2  ; XREF OUT: 0x0000F180:byte_F180
  FFF53E04  754340            mov.l   #40h, r3 ; '@'
  FFF53E07  7F8F              smovf
  FFF53E09  6648              mov.l   #4, r8
  FFF53E0B  FB72C0F10000      mov.l   #byte_F1C0, r7  ; XREF OUT: 0x0000F1C0:byte_F1C0
  FFF53E11  FB6244090000      mov.l   #byte_944, r6  ; XREF OUT: 0x00000944:byte_944
loc_FFF53E17:
  ; XREF IN: 0xFFF53E48(Code_Near_Jump)
  FFF53E17  5874              movu.b  [r7], r4
  FFF53E19  7554FF            cmp     #-1, r4
  FFF53E1C  210D              bne.b   loc_FFF53E29  ; XREF OUT: 0xFFF53E29:loc_FFF53E29
  FFF53E1E  EF61              mov.l   r6, r1
  FFF53E20  6683              mov.l   #8, r3
  FFF53E22  754220            mov.l   #20h, r2 ; ' '
  FFF53E25  7F88              sstr.b
  FFF53E27  2E1B              bra.b   loc_FFF53E42  ; XREF OUT: 0xFFF53E42:loc_FFF53E42
loc_FFF53E29:
  ; XREF IN: 0xFFF53E1C(Code_Near_Jump)
  FFF53E29  FB3244CF0000      mov.l   #byte_CF44, r3  ; XREF OUT: 0x0000CF44:byte_CF44
  FFF53E2F  FEC435            movu.b  [r4, r3], r5
  FFF53E32  FB22EDEB0000      mov.l   #byte_EBED, r2  ; XREF OUT: 0x0000EBED:byte_EBED
  FFF53E38  6375              mul     #7, r5
  FFF53E3A  4B52              add     r5, r2
  FFF53E3C  EF61              mov.l   r6, r1
  FFF53E3E  052F3D00          bsr.a   sub_FFF57B6D  ; XREF OUT: 0xFFF57B6D:sub_FFF57B6D
loc_FFF53E42:
  ; XREF IN: 0xFFF53E27(Code_Near_Jump)
  FFF53E42  6286              add     #8, r6
  FFF53E44  6217              add     #1, r7
  FFF53E46  6018              sub     #1, r8
  FFF53E48  21CF              bne.b   loc_FFF53E17  ; XREF OUT: 0xFFF53E17:loc_FFF53E17
  FFF53E4A  3F6803            rtsd    #0Ch, r6-r8
