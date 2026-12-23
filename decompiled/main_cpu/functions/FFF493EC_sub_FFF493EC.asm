; ============================================================================
; Function: sub_FFF493EC
; Address:  0xFFF493EC - 0xFFF49426 (size=58 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF49489 (sub_FFF4947C) [Code_Near_Call]
;   <- 0xFFF49492 (sub_FFF4947C) [Code_Near_Call]
;   <- 0xFFF4954C (sub_FFF494F2) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5CD2A (sub_FFF5CD2A) [Code_Near_Call]
; ============================================================================

sub_FFF493EC:
  ; XREF IN: 0xFFF49489(Code_Near_Call), 0xFFF49492(Code_Near_Call), 0xFFF4954C(Code_Near_Call)
  FFF493EC  6E68              pushm   r6-r8
  FFF493EE  6607              mov.l   #0, r7
  FFF493F0  EF76              mov.l   r7, r6
  FFF493F2  EF18              mov.l   r1, r8
  FFF493F4  2E15              bra.b   loc_FFF49409  ; XREF OUT: 0xFFF49409:loc_FFF49409
loc_FFF493F6:
  ; XREF IN: 0xFFF4940F(Code_Near_Jump)
  FFF493F6  7261D007          add     #7D0h, r6, r1
  FFF493FA  75431F            mov.l   #1Fh, r3
  FFF493FD  66C2              mov.l   #0Ch, r2
  FFF493FF  5F11              movu.w  r1, r1
  FFF49401  05293901          bsr.a   sub_FFF5CD2A  ; XREF OUT: 0xFFF5CD2A:sub_FFF5CD2A
  FFF49405  4B17              add     r1, r7
  FFF49407  6216              add     #1, r6
loc_FFF49409:
  ; XREF IN: 0xFFF493F4(Code_Near_Jump)
  FFF49409  5885              movu.b  [r8], r5
  FFF4940B  5B66              movu.b  r6, r6
  FFF4940D  4756              cmp     r5, r6
  FFF4940F  29E7              blt.b   loc_FFF493F6  ; XREF OUT: 0xFFF493F6:loc_FFF493F6
  FFF49411  598302            movu.b  2[r8], r3
  FFF49414  598201            movu.b  1[r8], r2
  FFF49417  7251D007          add     #7D0h, r5, r1
  FFF4941B  5F11              movu.w  r1, r1
  FFF4941D  050D3901          bsr.a   sub_FFF5CD2A  ; XREF OUT: 0xFFF5CD2A:sub_FFF5CD2A
  FFF49421  4B71              add     r7, r1
  FFF49423  3F6803            rtsd    #0Ch, r6-r8
