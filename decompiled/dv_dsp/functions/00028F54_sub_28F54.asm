; ============================================================================
; Function: sub_28F54
; Address:  0x00028F54 - 0x00028FC3 (size=111 bytes, chunks=1)
; Callers (1):
;   <- 0x000266B0 (sub_2668F) [Code_Near_Call]
; Callees (2):
;   -> 0x00028E10 (sub_28E10) [Code_Near_Call]
;   -> 0x00028F38 (sub_28F38) [Code_Near_Call]
; ============================================================================

sub_28F54:
  ; XREF IN: 0x000266B0(Code_Near_Call)
  00028F54  3876              psh     T3, T2
  00028F56  50D5              pshboth XAR5
  00028F58  50E5              pshboth XAR6
  00028F5A  50F5              pshboth XAR7
  00028F5C  4EFA              aadd    #-6, SP
  00028F5E  2256              mov     T1, T2
  00028F60  2247              mov     T0, T3
  00028F62  3C8A              mov     #8, AR2
  00028F64  EC21DE            amar    *AR1, XAR5
  00028F67  3D35              || mov #3, T1
  00028F69  EC01FE            amar    *AR0, XAR7
  00028F6C  23AE              || mov AR2, AR6
  00028F6E  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00028F71  236A              || mov T2, AR2
  00028F73  08FE9A            call    sub_28E10  ; XREF OUT: 0x00028E10:sub_28E10
  00028F76  2265              mov     T2, T1
  00028F78  ECA18E            amar    *AR5, XAR0
  00028F7B  2374              || mov T3, T0
  00028F7D  08FFB8            call    sub_28F38  ; XREF OUT: 0x00028F38:sub_28F38
  00028F80  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00028F83  EBE108            mov     AC0, dbl(*AR7)
  00028F86  EDE328            mov     dbl(*AR7+), AC2
  00028F89  3C1A              mov     #1, AR2
  00028F8B  7C00024E          sub     #2, AR6, T0
  00028F8F  043425            bcc     loc_28FB7, T0 <= #0  ; XREF OUT: 0x00028FB7:loc_28FB7
  00028F92  524E              mov     T0, BRC0
  00028F94  16002A            mov     #2, BRC1
  00028F97  3C13              mov     #1, AC3
  00028F99  4A99              rptblocal loc_28FB4  ; XREF OUT: 0x00028FB4:loc_28FB4
  00028F9B  3C05              mov     #0, T1
  00028F9D  4A8B              rptblocal loc_28FAC  ; XREF OUT: 0x00028FAC:loc_28FAC
  00028F9F  2321              || mov AC2, AC1
  00028FA1  5C35              sfts    AC3, T1, AC0
  00028FA3  28A0              and     AR2, AC0
  00028FA5  4115              || add #1, T1
  00028FA7  ED0308            mov     dbl(*AR0+), AC0
  00028FAA  230B              || mov AC0, AR3
loc_28FAC:
  ; XREF IN: 0x00028F9D(Data_Informational)
  00028FAC  2C01              xor     AC0, AC1
  00028FAE  9E9B              xccpart AR3 != #0
  00028FB0  B443              amar    *AR2+
  00028FB2  4368              || sub #6, AR0
loc_28FB4:
  ; XREF IN: 0x00028F99(Data_Informational)
  00028FB4  EBE318            mov     AC1, dbl(*AR7+)
loc_28FB7:
  ; XREF IN: 0x00028F8F(Code_Near_Jump)
  00028FB7  4E06              aadd    #6, SP
  00028FB9  50F4              popboth XAR7
  00028FBB  50E4              popboth XAR6
  00028FBD  50D4              popboth XAR5
  00028FBF  3A76              pop     T3, T2
  00028FC1  4804              ret
