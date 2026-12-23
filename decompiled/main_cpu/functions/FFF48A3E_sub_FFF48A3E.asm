; ============================================================================
; Function: sub_FFF48A3E
; Address:  0xFFF48A3E - 0xFFF48A73 (size=53 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF48D5E (sub_FFF48D34) [Code_Near_Call]
;   <- 0xFFF48D76 (sub_FFF48D34) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF48627 (sub_FFF48627) [Code_Near_Call]
; ============================================================================

sub_FFF48A3E:
  ; XREF IN: 0xFFF48D5E(Code_Near_Call), 0xFFF48D76(Code_Near_Call)
  FFF48A3E  6E6A              pushm   r6-r10
  FFF48A40  EF26              mov.l   r2, r6
  FFF48A42  EF19              mov.l   r1, r9
  FFF48A44  EF21              mov.l   r2, r1
  FFF48A46  5B32              movu.b  r3, r2
  FFF48A48  EF48              mov.l   r4, r8
  FFF48A4A  590A18            movu.b  arg_0[sp], r10
  FFF48A4D  39DAFB            bsr.w   sub_FFF48627  ; XREF OUT: 0xFFF48627:sub_FFF48627
  FFF48A50  6617              mov.l   #1, r7
  FFF48A52  7551FF            cmp     #-1, r1
  FFF48A55  2019              beq.b   loc_FFF48A6E  ; XREF OUT: 0xFFF48A6E:loc_FFF48A6E
  FFF48A57  4B16              add     r1, r6
  FFF48A59  B06C              movu.b  1[r6], r4
  FFF48A5B  5B85              movu.b  r8, r5
  FFF48A5D  7144D0            add     #-30h, r4, r4
  FFF48A60  5B44              movu.b  r4, r4
  FFF48A62  4745              cmp     r4, r5
  FFF48A64  2A0A              bgt.b   loc_FFF48A6E  ; XREF OUT: 0xFFF48A6E:loc_FFF48A6E
  FFF48A66  47A4              cmp     r10, r4
  FFF48A68  2A06              bgt.b   loc_FFF48A6E  ; XREF OUT: 0xFFF48A6E:loc_FFF48A6E
  FFF48A6A  C394              mov.b   r4, [r9]
  FFF48A6C  6607              mov.l   #0, r7
loc_FFF48A6E:
  ; XREF IN: 0xFFF48A55(Code_Near_Jump), 0xFFF48A64(Code_Near_Jump), 0xFFF48A68(Code_Near_Jump)
  FFF48A6E  EF71              mov.l   r7, r1
  FFF48A70  3F6A05            rtsd    #14h, r6-r10
