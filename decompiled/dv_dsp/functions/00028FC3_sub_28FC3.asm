; ============================================================================
; Function: sub_28FC3
; Address:  0x00028FC3 - 0x00028FF2 (size=47 bytes, chunks=1)
; Callers (2):
;   <- 0x00026700 (sub_2668F) [Code_Near_Call]
;   <- 0x0002673F (sub_2668F) [Code_Near_Call]
; ============================================================================

sub_28FC3:
  ; XREF IN: 0x00026700(Code_Near_Call), 0x0002673F(Code_Near_Call)
  00028FC3  3C11              mov     #1, AC1
  00028FC5  5C55              sfts    AC1, T1
  00028FC7  7C0001A1          sub     #1, AC1, AR2
  00028FCB  3C01              mov     #0, AC1
  00028FCD  04341E            bcc     loc_28FEE, T0 <= #0  ; XREF OUT: 0x00028FEE:loc_28FEE
  00028FD0  7C000194          sub     #1, T0, AR1
  00028FD4  529E              mov     AR1, BRC0
  00028FD6  149080            aadd    AR1, AR0
  00028FD9  0F0010            || rptb loc_28FEC  ; XREF OUT: 0x00028FEC:loc_28FEC
  00028FDC  EC0008            btst    @0, AC0, TC1
  00028FDF  A501              mov     *AR0, T1
  00028FE1  9EF4              xccpart !TC1
  00028FE3  D8055A            sub     AR2, *AR0-, T1
  00028FE6  9EE4              xccpart TC1
  00028FE8  4440              sfts    AC0, #-1
  00028FEA  5252              mov     T1, hi(AC2)
loc_28FEC:
  ; XREF IN: 0x00028FD9(Data_Informational)
  00028FEC  5664              mac     AC2, T1, AC1, AC1
loc_28FEE:
  ; XREF IN: 0x00028FCD(Code_Near_Jump)
  00028FEE  2214              mov     AC1, T0
  00028FF0  4804              ret
