; ============================================================================
; Function: sub_FFF2DC9D
; Address:  0xFFF2DC9D - 0xFFF2DCFC (size=95 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF2D970 (sub_FFF2D93C) [Code_Near_Call]
;   <- 0xFFF2D98A (sub_FFF2D93C) [Code_Near_Call]
;   <- 0xFFF2D9DD (sub_FFF2D9B5) [Code_Near_Call]
;   <- 0xFFF2D9E7 (sub_FFF2D9B5) [Code_Near_Call]
;   <- 0xFFF2DA6E (sub_FFF2DA5A) [Code_Near_Call]
;   <- 0xFFF2DA78 (sub_FFF2DA5A) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
;   -> 0xFFF1AA5B (sub_FFF1AA5B) [Code_Near_Call]
;   -> 0xFFF1A9AD (sub_FFF1A9AD) [Code_Near_Call]
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF1AA71 (sub_FFF1AA71) [Code_Near_Call]
; ============================================================================

sub_FFF2DC9D:
  ; XREF IN: 0xFFF2D970(Code_Near_Call), 0xFFF2D98A(Code_Near_Call), 0xFFF2D9DD(Code_Near_Call), 0xFFF2D9E7(Code_Near_Call), 0xFFF2DA6E(Code_Near_Call), 0xFFF2DA78(Code_Near_Call)
  FFF2DC9D  6E67              pushm   r6-r7
  FFF2DC9F  7100EC            add     #-14h, sp, sp
  FFF2DCA2  5B33              movu.b  r3, r3
  FFF2DCA4  EF26              mov.l   r2, r6
  FFF2DCA6  EF17              mov.l   r1, r7
  FFF2DCA8  6103              cmp     #0, r3
  FFF2DCAA  2031              beq.b   loc_FFF2DCDB  ; XREF OUT: 0xFFF2DCDB:loc_FFF2DCDB
  FFF2DCAC  6604              mov.l   #0, r4
  FFF2DCAE  754320            mov.l   #20h, r3 ; ' '
  FFF2DCB1  6692              mov.l   #9, r2
  FFF2DCB3  EF61              mov.l   r6, r1
  FFF2DCB5  059EA3FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF2DCB9  710109            add     #14h+var_B, sp, r1
  FFF2DCBC  6693              mov.l   #9, r3
  FFF2DCBE  EF62              mov.l   r6, r2
  FFF2DCC0  7F8F              smovf
  FFF2DCC2  3C0800            mov.b   #0, 14h+var_C[sp]
  FFF2DCC5  710208            add     #14h+var_C, sp, r2
  FFF2DCC8  EF01              mov.l   sp, r1
  FFF2DCCA  6653              mov.l   #5, r3
  FFF2DCCC  058FCDFE          bsr.a   sub_FFF1AA5B  ; XREF OUT: 0xFFF1AA5B:sub_FFF1AA5B
  FFF2DCD0  EF01              mov.l   sp, r1
  FFF2DCD2  05DBCCFE          bsr.a   sub_FFF1A9AD  ; XREF OUT: 0xFFF1A9AD:sub_FFF1A9AD
  FFF2DCD6  E371              mov.l   r1, [r7]
  FFF2DCD8  3F6707            rtsd    #1Ch, r6-r7
loc_FFF2DCDB:
  ; XREF IN: 0xFFF2DCAA(Code_Near_Jump)
  FFF2DCDB  EC72              mov.l   [r7], r2
  FFF2DCDD  EF01              mov.l   sp, r1
  FFF2DCDF  6653              mov.l   #5, r3
  FFF2DCE1  0529CDFE          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF2DCE5  EF02              mov.l   sp, r2
  FFF2DCE7  710108            add     #14h+var_C, sp, r1
  FFF2DCEA  6653              mov.l   #5, r3
  FFF2DCEC  0585CDFE          bsr.a   sub_FFF1AA71  ; XREF OUT: 0xFFF1AA71:sub_FFF1AA71
  FFF2DCF0  710209            add     #14h+var_B, sp, r2
  FFF2DCF3  6693              mov.l   #9, r3
  FFF2DCF5  EF61              mov.l   r6, r1
  FFF2DCF7  7F8F              smovf
  FFF2DCF9  3F6707            rtsd    #1Ch, r6-r7
