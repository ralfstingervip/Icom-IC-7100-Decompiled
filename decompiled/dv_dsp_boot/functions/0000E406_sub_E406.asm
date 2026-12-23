; ============================================================================
; Function: sub_E406
; Address:  0x0000E406 - 0x0000E479 (size=115 bytes, chunks=1)
; Callers (1):
;   <- 0x0000E4B8 (sub_E479) [Code_Near_Call]
; Callees (5):
;   -> 0x0000E7E9 (sub_E7E9) [Code_Near_Call]
;   -> 0x0000E867 (sub_E867) [Code_Near_Call]
;   -> 0x0000E69C (sub_E69C) [Code_Near_Call]
;   -> 0x0000E828 (sub_E828) [Code_Near_Call]
;   -> 0x0000E70B (sub_E70B) [Code_Near_Call]
; ============================================================================

sub_E406:
  ; XREF IN: 0x0000E4B8(Code_Near_Call)
  0000E406  50D5              pshboth XAR5
  0000E408  50E5              pshboth XAR6
  0000E40A  F79AFF7F98        add     #-81h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  0000E40F  904E              mov     XSP, XAR6
  0000E411  EC01DE            amar    *AR0, XAR5
  0000E414  6C00E7E9          call    sub_E7E9  ; XREF OUT: 0x0000E7E9:sub_E7E9
  0000E418  EDA108            mov     dbl(*AR5), AC0
  0000E41B  6C00E867          call    sub_E867  ; XREF OUT: 0x0000E867:sub_E867
  0000E41F  6C00E69C          call    sub_E69C  ; XREF OUT: 0x0000E69C:sub_E69C
  0000E423  EC0048            btst    @0, T0, TC1
  0000E426  6574              bcc     loc_E432, !TC1  ; XREF OUT: 0x0000E432:loc_E432
loc_E428:
  ; XREF IN: 0x0000E42F(Code_Near_Jump)
  0000E428  6C00E69C          call    sub_E69C  ; XREF OUT: 0x0000E69C:sub_E69C
  0000E42C  EC0048            btst    @0, T0, TC1
  0000E42F  0464F6            bcc     loc_E428, TC1  ; XREF OUT: 0x0000E428:loc_E428
loc_E432:
  ; XREF IN: 0x0000E426(Code_Near_Jump)
  0000E432  6C00E828          call    sub_E828  ; XREF OUT: 0x0000E828:sub_E828
  0000E436  EDA108            mov     dbl(*AR5), AC0
loc_E439:
  ; XREF IN: 0x0000E46B(Code_Near_Jump)
  0000E439  9048              mov     XSP, XAR0
  0000E43B  76008048          mov     #80h, T0
  0000E43F  6C00E70B          call    sub_E70B  ; XREF OUT: 0x0000E70B:sub_E70B
  0000E443  904B              mov     XSP, XAR3
  0000E445  1607F9            mov     #7Fh, BRC0
  0000E448  0E000E            rptb    loc_E459  ; XREF OUT: 0x0000E459:loc_E459
  0000E44B  F06100FF          cmp     *AR3 == #255, TC1
  0000E44F  6464              bcc     loc_E459, TC1  ; XREF OUT: 0x0000E459:loc_E459
  0000E451  A9B9              mov     +AR5, AR1
  0000E453  4219              sub     #1, AR1
  0000E455  C9B9              mov     AR1, +AR5
  0000E457  6109              bcc     loc_E45B, AR1 == #0  ; XREF OUT: 0x0000E45B:loc_E45B
loc_E459:
  ; XREF IN: 0x0000E44F(Code_Near_Jump), 0x0000E448(Data_Informational)
  0000E459  B463              amar    *AR3+
loc_E45B:
  ; XREF IN: 0x0000E457(Code_Near_Jump)
  0000E45B  76008008          mov     #80h, AC0
  0000E45F  EDA100            add     dbl(*AR5), AC0
  0000E462  EBA108            mov     AC0, dbl(*AR5)
  0000E465  EDB518            mov     dbl(*(AR5-T1)), AC1
  0000E468  120414            cmpu    AC0 < AC1, TC1
  0000E46B  0464CB            bcc     loc_E439, TC1  ; XREF OUT: 0x0000E439:loc_E439
  0000E46E  F79A008198        add     #81h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  0000E473  50E4              popboth XAR6
  0000E475  50D4              popboth XAR5
  0000E477  4804              ret
