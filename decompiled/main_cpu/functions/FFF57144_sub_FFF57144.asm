; ============================================================================
; Function: sub_FFF57144
; Address:  0xFFF57144 - 0xFFF571A2 (size=94 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF4D8F5 (sub_FFF4D8DB) [Code_Near_Call]
;   <- 0xFFF4DA71 (sub_FFF4DA2B) [Code_Near_Call]
;   <- 0xFFF576EB (sub_FFF576AD) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF58F84 (sub_FFF58F84) [Code_Near_Call]
;   -> 0xFFF58F90 (sub_FFF58F90) [Code_Near_Call]
;   -> 0xFFF58C53 (sub_FFF58C53) [Code_Near_Call]
;   -> 0xFFF58D65 (sub_FFF58D65) [Code_Near_Call]
;   -> 0xFFF1ADA0 (sub_FFF1ADA0) [Code_Near_Call]
; ============================================================================

sub_FFF57144:
  ; XREF IN: 0xFFF4D8F5(Code_Near_Call), 0xFFF4DA71(Code_Near_Call), 0xFFF576EB(Code_Near_Call)
  FFF57144  6E6B              pushm   r6-r11
  FFF57146  B705              movu.b  arg_0[sp], r5
  FFF57148  EF2B              mov.l   r2, r11
  FFF5714A  EF1A              mov.l   r1, r10
  FFF5714C  5B36              movu.b  r3, r6
  FFF5714E  EF49              mov.l   r4, r9
  FFF57150  6608              mov.l   #0, r8
  FFF57152  6105              cmp     #0, r5
  FFF57154  2016              beq.b   loc_FFF5716A  ; XREF OUT: 0xFFF5716A:loc_FFF5716A
  FFF57156  755619            cmp     #19h, r6
  FFF57159  2844              bge.b   loc_FFF5719D  ; XREF OUT: 0xFFF5719D:loc_FFF5719D
  FFF5715B  EF61              mov.l   r6, r1
  FFF5715D  05271E00          bsr.a   sub_FFF58F84  ; XREF OUT: 0xFFF58F84:sub_FFF58F84
  FFF57161  EF17              mov.l   r1, r7
  FFF57163  EF61              mov.l   r6, r1
  FFF57165  052B1E00          bsr.a   sub_FFF58F90  ; XREF OUT: 0xFFF58F90:sub_FFF58F90
  FFF57169  0F                bra.s   loc_FFF57170  ; XREF OUT: 0xFFF57170:loc_FFF57170
loc_FFF5716A:
  ; XREF IN: 0xFFF57154(Code_Near_Jump)
  FFF5716A  6607              mov.l   #0, r7
  FFF5716C  05E71A00          bsr.a   sub_FFF58C53  ; XREF OUT: 0xFFF58C53:sub_FFF58C53
loc_FFF57170:
  ; XREF IN: 0xFFF57169(Code_Near_Jump)
  FFF57170  6101              cmp     #0, r1
  FFF57172  202B              beq.b   loc_FFF5719D  ; XREF OUT: 0xFFF5719D:loc_FFF5719D
  FFF57174  7116FF            add     #-1, r1, r6
  FFF57177  5B99              movu.b  r9, r9
  FFF57179  5CA4              movu.w  [r10], r4
loc_FFF5717B:
  ; XREF IN: 0xFFF5719B(Code_Near_Jump)
  FFF5717B  EF41              mov.l   r4, r1
  FFF5717D  05E81B00          bsr.a   sub_FFF58D65  ; XREF OUT: 0xFFF58D65:sub_FFF58D65
  FFF57181  6101              cmp     #0, r1
  FFF57183  15                beq.s   loc_FFF57188  ; XREF OUT: 0xFFF57188:loc_FFF57188
  FFF57184  6618              mov.l   #1, r8
  FFF57186  2E17              bra.b   loc_FFF5719D  ; XREF OUT: 0xFFF5719D:loc_FFF5719D
loc_FFF57188:
  ; XREF IN: 0xFFF57183(Code_Near_Jump)
  FFF57188  5CA1              movu.w  [r10], r1
  FFF5718A  EF72              mov.l   r7, r2
  FFF5718C  5F63              movu.w  r6, r3
  FFF5718E  EF94              mov.l   r9, r4
  FFF57190  05103CFC          bsr.a   sub_FFF1ADA0  ; XREF OUT: 0xFFF1ADA0:sub_FFF1ADA0
  FFF57194  D3A1              mov.w   r1, [r10]
  FFF57196  EF14              mov.l   r1, r4
  FFF57198  06C4B1            cmp     [r11].uw, r1
  FFF5719B  21E0              bne.b   loc_FFF5717B  ; XREF OUT: 0xFFF5717B:loc_FFF5717B
loc_FFF5719D:
  ; XREF IN: 0xFFF57159(Code_Near_Jump), 0xFFF57172(Code_Near_Jump), 0xFFF57186(Code_Near_Jump)
  FFF5719D  EF81              mov.l   r8, r1
  FFF5719F  3F6B06            rtsd    #18h, r6-r11
