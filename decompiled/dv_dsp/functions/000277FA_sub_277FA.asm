; ============================================================================
; Function: sub_277FA
; Address:  0x000277FA - 0x00027841 (size=71 bytes, chunks=1)
; Callers (2):
;   <- 0x00026DA0 (sub_26CEB) [Code_Near_Call]
;   <- 0x00029D31 (sub_29D0C) [Code_Near_Call]
; ============================================================================

sub_277FA:
  ; XREF IN: 0x00026DA0(Code_Near_Call), 0x00029D31(Code_Near_Call)
  000277FA  043423            bcc     loc_27820, T0 <= #0  ; XREF OUT: 0x00027820:loc_27820
  000277FD  7C0001A4          sub     #1, T0, AR2
  00027801  52AE              mov     AR2, BRC0
  00027803  EC01BE            amar    *AR0, XAR3
  00027806  7A77FF3A          mov     #77FFh << #16, AC3
  0002780A  4693              bset    SATD
  0002780C  7A88001A          mov     #-7800h << #16, AC1
  00027810  4B8C              || rptblocal loc_2781E  ; XREF OUT: 0x0002781E:loc_2781E
  00027812  A061              mov     *AR3, AC0
  00027814  D62300            add     *AR1+, AC0
  00027817  100510            sfts    AC0, #16
  0002781A  3030              min     AC3, AC0
  0002781C  2E10              max     AC1, AC0
loc_2781E:
  ; XREF IN: 0x00027810(Data_Informational)
  0002781E  BC63              mov     hi(AC0), *AR3+
loc_27820:
  ; XREF IN: 0x000277FA(Code_Near_Jump)
  00027820  4692              bclr    SATD
  00027822  760038A8          mov     #38h, AR2
  00027826  B407              amar    *(AR0+T0)
  00027828  1348A0            || cmp T0 >= AR2, TC1
  0002782B  A90DFFFF          mov     *AR0(#-1), AR1
  0002782F  6664              bcc     loc_2783D, TC1  ; XREF OUT: 0x0002783D:loc_2783D
  00027831  760037A8          mov     #37h, AR2
  00027835  264A              sub     T0, AR2
  00027837  52AC              mov     AR2, CSR
  00027839  4800              rpt     CSR
  0002783B  C903              mov     AR1, *AR0+
loc_2783D:
  ; XREF IN: 0x0002782F(Code_Near_Jump)
  0002783D  4692              bclr    SATD
  0002783F  4804              ret
