; ============================================================================
; Function: sub_FFF2DCFC
; Address:  0xFFF2DCFC - 0xFFF2DD58 (size=92 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF51570 (sub_FFF5154E) [Code_Near_Call]
;   <- 0xFFF5159A (sub_FFF51590) [Code_Near_Call]
;   <- 0xFFF51638 (sub_FFF51614) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
;   -> 0xFFF1AA5B (sub_FFF1AA5B) [Code_Near_Call]
;   -> 0xFFF1A9AD (sub_FFF1A9AD) [Code_Near_Call]
;   -> 0xFFF1AA0A (sub_FFF1AA0A) [Code_Near_Call]
;   -> 0xFFF1AA71 (sub_FFF1AA71) [Code_Near_Call]
; ============================================================================

sub_FFF2DCFC:
  ; XREF IN: 0xFFF51570(Code_Near_Call), 0xFFF5159A(Code_Near_Call), 0xFFF51638(Code_Near_Call)
  FFF2DCFC  6E67              pushm   r6-r7
  FFF2DCFE  7100EC            add     #-14h, sp, sp
  FFF2DD01  5B33              movu.b  r3, r3
  FFF2DD03  EF26              mov.l   r2, r6
  FFF2DD05  EF17              mov.l   r1, r7
  FFF2DD07  6103              cmp     #0, r3
  FFF2DD09  202E              beq.b   loc_FFF2DD37  ; XREF OUT: 0xFFF2DD37:loc_FFF2DD37
  FFF2DD0B  6604              mov.l   #0, r4
  FFF2DD0D  754320            mov.l   #20h, r3 ; ' '
  FFF2DD10  66A2              mov.l   #0Ah, r2
  FFF2DD12  EF61              mov.l   r6, r1
  FFF2DD14  053FA3FF          bsr.a   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF2DD18  710108            add     #14h+var_C, sp, r1
  FFF2DD1B  66A3              mov.l   #0Ah, r3
  FFF2DD1D  EF62              mov.l   r6, r2
  FFF2DD1F  7F8F              smovf
  FFF2DD21  710208            add     #14h+var_C, sp, r2
  FFF2DD24  EF01              mov.l   sp, r1
  FFF2DD26  6653              mov.l   #5, r3
  FFF2DD28  0533CDFE          bsr.a   sub_FFF1AA5B  ; XREF OUT: 0xFFF1AA5B:sub_FFF1AA5B
  FFF2DD2C  EF01              mov.l   sp, r1
  FFF2DD2E  057FCCFE          bsr.a   sub_FFF1A9AD  ; XREF OUT: 0xFFF1A9AD:sub_FFF1A9AD
  FFF2DD32  E371              mov.l   r1, [r7]
  FFF2DD34  3F6707            rtsd    #1Ch, r6-r7
loc_FFF2DD37:
  ; XREF IN: 0xFFF2DD09(Code_Near_Jump)
  FFF2DD37  EC72              mov.l   [r7], r2
  FFF2DD39  EF01              mov.l   sp, r1
  FFF2DD3B  6653              mov.l   #5, r3
  FFF2DD3D  05CDCCFE          bsr.a   sub_FFF1AA0A  ; XREF OUT: 0xFFF1AA0A:sub_FFF1AA0A
  FFF2DD41  EF02              mov.l   sp, r2
  FFF2DD43  710108            add     #14h+var_C, sp, r1
  FFF2DD46  6653              mov.l   #5, r3
  FFF2DD48  0529CDFE          bsr.a   sub_FFF1AA71  ; XREF OUT: 0xFFF1AA71:sub_FFF1AA71
  FFF2DD4C  710208            add     #14h+var_C, sp, r2
  FFF2DD4F  66A3              mov.l   #0Ah, r3
  FFF2DD51  EF61              mov.l   r6, r1
  FFF2DD53  7F8F              smovf
  FFF2DD55  3F6707            rtsd    #1Ch, r6-r7
