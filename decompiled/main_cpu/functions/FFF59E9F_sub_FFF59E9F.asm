; ============================================================================
; Function: sub_FFF59E9F
; Address:  0xFFF59E9F - 0xFFF59EE6 (size=71 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF59EF1 (sub_FFF59EE6) [Code_Near_Call]
;   <- 0xFFF5A28E (sub_FFF5A21E) [Code_Near_Call]
;   <- 0xFFF5A3F8 (sub_FFF5A396) [Code_Near_Call]
;   <- 0xFFF5A50F (sub_FFF5A4AD) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF59E9F:
  ; XREF IN: 0xFFF59EF1(Code_Near_Call), 0xFFF5A28E(Code_Near_Call), 0xFFF5A3F8(Code_Near_Call), 0xFFF5A50F(Code_Near_Call)
  FFF59E9F  6E69              pushm   r6-r9
  FFF59EA1  EF37              mov.l   r3, r7
  FFF59EA3  66C3              mov.l   #0Ch, r3
  FFF59EA5  EF49              mov.l   r4, r9
  FFF59EA7  EF16              mov.l   r1, r6
  FFF59EA9  05521702          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF59EAD  6608              mov.l   #0, r8
  FFF59EAF  6101              cmp     #0, r1
  FFF59EB1  2130              bne.b   loc_FFF59EE1  ; XREF OUT: 0xFFF59EE1:loc_FFF59EE1
  FFF59EB3  71610C            add     #0Ch, r6, r1
  FFF59EB6  6683              mov.l   #8, r3
  FFF59EB8  EF72              mov.l   r7, r2
  FFF59EBA  05411702          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF59EBE  6101              cmp     #0, r1
  FFF59EC0  2121              bne.b   loc_FFF59EE1  ; XREF OUT: 0xFFF59EE1:loc_FFF59EE1
  FFF59EC2  716114            add     #14h, r6, r1
  FFF59EC5  6683              mov.l   #8, r3
  FFF59EC7  EF92              mov.l   r9, r2
  FFF59EC9  05321702          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF59ECD  6101              cmp     #0, r1
  FFF59ECF  2112              bne.b   loc_FFF59EE1  ; XREF OUT: 0xFFF59EE1:loc_FFF59EE1
  FFF59ED1  A90A              mov.l   arg_0[sp], r2
  FFF59ED3  71611C            add     #1Ch, r6, r1
  FFF59ED6  6683              mov.l   #8, r3
  FFF59ED8  05231702          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF59EDC  6101              cmp     #0, r1
  FFF59EDE  1B                bne.s   loc_FFF59EE1  ; XREF OUT: 0xFFF59EE1:loc_FFF59EE1
  FFF59EDF  6618              mov.l   #1, r8
loc_FFF59EE1:
  ; XREF IN: 0xFFF59EB1(Code_Near_Jump), 0xFFF59EC0(Code_Near_Jump), 0xFFF59ECF(Code_Near_Jump), 0xFFF59EDE(Code_Near_Jump)
  FFF59EE1  EF81              mov.l   r8, r1
  FFF59EE3  3F6904            rtsd    #10h, r6-r9
