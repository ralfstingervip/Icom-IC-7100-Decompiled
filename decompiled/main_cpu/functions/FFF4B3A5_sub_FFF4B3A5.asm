; ============================================================================
; Function: sub_FFF4B3A5
; Address:  0xFFF4B3A5 - 0xFFF4B3E8 (size=67 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF0FE47 (sub_FFF0FE1D) [Code_Near_Call]
;   <- 0xFFF2005F (sub_FFF20046) [Code_Near_Call]
;   <- 0xFFF2007A (sub_FFF2006D) [Code_Near_Call]
;   <- 0xFFF200A0 (sub_FFF20093) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4B45C (sub_FFF4B45C) [Code_Near_Call]
;   -> 0xFFF1AD69 (sub_FFF1AD69) [Code_Near_Call]
;   -> 0xFFF28759 (sub_FFF28759) [Code_Near_Call]
; ============================================================================

sub_FFF4B3A5:
  ; XREF IN: 0xFFF0FE47(Code_Near_Call), 0xFFF2005F(Code_Near_Call), 0xFFF2007A(Code_Near_Call), 0xFFF200A0(Code_Near_Call)
  FFF4B3A5  6E68              pushm   r6-r8
  FFF4B3A7  EF16              mov.l   r1, r6
  FFF4B3A9  39B300            bsr.w   sub_FFF4B45C  ; XREF OUT: 0xFFF4B45C:sub_FFF4B45C
  FFF4B3AC  FBF21AD60000      mov.l   #byte_D61A, r15  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF4B3B2  59F702            movu.b  2[r15], r7
  FFF4B3B5  6608              mov.l   #0, r8
  FFF4B3B7  7113FF            add     #-1, r1, r3
  FFF4B3BA  5B64              movu.b  r6, r4
  FFF4B3BC  EF82              mov.l   r8, r2
  FFF4B3BE  EF71              mov.l   r7, r1
  FFF4B3C0  5B33              movu.b  r3, r3
  FFF4B3C2  05A7F9FC          bsr.a   sub_FFF1AD69  ; XREF OUT: 0xFFF1AD69:sub_FFF1AD69
  FFF4B3C6  FBF21AD60000      mov.l   #byte_D61A, r15  ; XREF OUT: 0x0000D61A:byte_D61A
  FFF4B3CC  C7F102            mov.b   r1, 2[r15]
  FFF4B3CF  4717              cmp     r1, r7
  FFF4B3D1  2012              beq.b   loc_FFF4B3E3  ; XREF OUT: 0xFFF4B3E3:loc_FFF4B3E3
  FFF4B3D3  6601              mov.l   #0, r1
  FFF4B3D5  0584D3FD          bsr.a   sub_FFF28759  ; XREF OUT: 0xFFF28759:sub_FFF28759
  FFF4B3D9  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF4B3DF  F054              bset    #4, [r5].b
  FFF4B3E1  6618              mov.l   #1, r8
loc_FFF4B3E3:
  ; XREF IN: 0xFFF4B3D1(Code_Near_Jump)
  FFF4B3E3  EF81              mov.l   r8, r1
  FFF4B3E5  3F6803            rtsd    #0Ch, r6-r8
