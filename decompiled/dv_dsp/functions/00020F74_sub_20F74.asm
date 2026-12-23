; ============================================================================
; Function: sub_20F74
; Address:  0x00020F74 - 0x00020FDC (size=104 bytes, chunks=1)
; Callers (2):
;   <- 0x0002103E (sub_20FDC) [Code_Near_Call]
;   <- 0x00021053 (sub_20FDC) [Code_Near_Call]
; Callees (1):
;   -> 0x00020F5B (sub_20F5B) [Code_Near_Call]
; ============================================================================

sub_20F74:
  ; XREF IN: 0x0002103E(Code_Near_Call), 0x00021053(Code_Near_Call)
  00020F74  22A7              mov     AR2, T3
  00020F76  3976              || psh T3, T2
  00020F78  22C6              mov     AR4, T2
  00020F7A  225A              mov     T1, AR2
  00020F7C  229C              mov     AR1, AR4
  00020F7E  224D              mov     T0, AR5
  00020F80  51D5              || pshboth XAR5
  00020F82  3C0E              mov     #0, AR6
  00020F84  51E5              || pshboth XAR6
  00020F86  4EFF              aadd    #-1, SP
  00020F88  043A43            bcc     loc_20FCE, AR2 <= #0  ; XREF OUT: 0x00020FCE:loc_20FCE
  00020F8B  3C74              mov     #7, T0
  00020F8D  08FFCB            call    sub_20F5B  ; XREF OUT: 0x00020F5B:sub_20F5B
  00020F90  22D5              mov     AR5, T1
  00020F92  4663              bset    FRCT
  00020F94  53A1              || mov AR2, hi(AC1)
  00020F96  26C5              sub     AR4, T1
  00020F98  53A2              || mov AR2, hi(AC2)
  00020F9A  585C              mpy     T3, AC1
  00020F9C  22B5              mov     AR3, T1
  00020F9E  5D05              || sfts AC0, T1
  00020FA0  105537            sfts    AC1, #-9
  00020FA3  5624              mac     AC2, T1, AC0, AC0
  00020FA5  2610              sub     AC1, AC0
  00020FA7  4693              bset    SATD
  00020FA9  110500            || sfts AC0, #0
  00020FAC  1A0021            or      #0, AC1, AC2
  00020FAF  4692              bclr    SATD
  00020FB1  3300              || abs AC0
  00020FB3  105510            sfts    AC1, #16
  00020FB6  105700            sftl    AC1, #0
  00020FB9  4762              || bclr FRCT
  00020FBB  5858              mpy     T2, AC1
  00020FBD  105531            sfts    AC1, #-15
  00020FC0  4763              || bset FRCT
  00020FC2  5668              mac     AC2, T2, AC1, AC1
  00020FC4  10553B            sfts    AC1, #-5
  00020FC7  120810            cmp     AC0 >= AC1, TC1
  00020FCA  3C1E              mov     #1, AR6
  00020FCC  9EF4              xccpart !TC1
loc_20FCE:
  ; XREF IN: 0x00020F88(Code_Near_Jump)
  00020FCE  4E01              aadd    #1, SP
  00020FD0  50E4              popboth XAR6
  00020FD2  23E4              || mov AR6, T0
  00020FD4  50D4              popboth XAR5
  00020FD6  3A76              pop     T3, T2
  00020FD8  4662              bclr    FRCT
  00020FDA  4804              ret
