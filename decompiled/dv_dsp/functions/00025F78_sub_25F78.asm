; ============================================================================
; Function: sub_25F78
; Address:  0x00025F78 - 0x00026047 (size=207 bytes, chunks=1)
; Callers (1):
;   <- 0x00026225 (sub_261C8) [Code_Near_Call]
; Callees (1):
;   -> 0x00024538 (sub_24538) [Code_Near_Call]
; ============================================================================

sub_25F78:
  ; XREF IN: 0x00026225(Code_Near_Call)
  00025F78  3876              psh     T3, T2
  00025F7A  50D5              pshboth XAR5
  00025F7C  50E5              pshboth XAR6
  00025F7E  50F5              pshboth XAR7
  00025F80  4EFA              aadd    #-6, SP
  00025F82  4663              bset    FRCT
  00025F84  C40A              mov     T0, @MMR_ST3_55+2  ; XREF OUT: 0x0000000A
  00025F86  EC21DE            amar    *AR1, XAR5
  00025F89  CC08              mov     AR4, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  00025F8B  A41A              mov     AC1G, T0  ; XREF OUT: 0x0000001A:MMR_AC1G
  00025F8D  908F              mov     XAR0, XAR7
  00025F8F  D30A08            sqrm    @MMR_ST3_55+2, AC0  ; XREF OUT: 0x0000000A
  00025F92  EB00A5            mov     XAR2, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00025F95  2357              || mov T1, T3
  00025F97  90BE              mov     XAR3, XAR6
  00025F99  11053F            || sfts AC0, #-1
  00025F9C  2279              mov     T3, AR1
  00025F9E  5090              sftl    AR1, #1
  00025FA0  7B000169          add     #1, AR1, T2
  00025FA4  040C29            bcc     loc_25FD0, AR4 == #0  ; XREF OUT: 0x00025FD0:loc_25FD0
  00025FA7  A518              mov     AC1H, T1  ; XREF OUT: 0x00000018:MMR_AC1H
  00025FA9  5050              sftl    T1, #1
  00025FAB  2665              sub     T2, T1
  00025FAD  D30818            sqrm    ST3_55, AC1  ; XREF OUT: 0x00000008:MMR_ST3_55
  00025FB0  5C55              sfts    AC1, T1
  00025FB2  1A0021            or      #0, AC1, AC2
  00025FB5  2402              add     AC0, AC2
  00025FB7  2610              sub     AC1, AC0
  00025FB9  4405              mov     hi(AC0), T1
  00025FBB  BE06              mov     hi(AC2), ST1_55  ; XREF OUT: 0x00000006:MMR_ST1_55
  00025FBD  041514            bcc     loc_25FD4, T1 != #0  ; XREF OUT: 0x00025FD4:loc_25FD4
  00025FC0  E6E100            mov     #0, *AR7
  00025FC3  E6A100            mov     #0, *AR5
  00025FC6  FB417FFF          mov     #7FFFh, *AR2
  00025FCA  E6C100            mov     #0, *AR6
  00025FCD  060069            b       loc_26039  ; XREF OUT: 0x00026039:loc_26039
loc_25FD0:
  ; XREF IN: 0x00025FA4(Code_Near_Jump)
  00025FD0  4405              mov     hi(AC0), T1
  00025FD2  BC06              mov     hi(AC0), ST1_55  ; XREF OUT: 0x00000006:MMR_ST1_55
loc_25FD4:
  ; XREF IN: 0x00025FBD(Code_Near_Jump)
  00025FD4  B00A              mov     @MMR_ST3_55+2 << #16, AC0  ; XREF OUT: 0x0000000A
  00025FD6  5804              mpy     T1, AC0
  00025FD8  5800              mpy     T0, AC0
  00025FDA  100810            exp     AC0, T1
  00025FDD  4662              bclr    FRCT
  00025FDF  C504              mov     T1, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  00025FE1  5D05              || sfts AC0, T1
  00025FE3  7A3CD00A          mov     #3CD0h << #16, AC0
  00025FE7  4504              || mov hi(AC0), T0
  00025FE9  7E13A900          or      #13A9h, AC0, AC0
  00025FED  6C024538          call    sub_24538  ; XREF OUT: 0x00024538:sub_24538
  00025FF1  2204              mov     AC0, T0
  00025FF3  B006              mov     ST1_55 << #16, AC0  ; XREF OUT: 0x00000006:MMR_ST1_55
  00025FF5  4763              || bset FRCT
  00025FF7  5800              mpy     T0, AC0
  00025FF9  100910            mant    AC0, AC0
  00025FFC  C5C1              mov     T1, *AR6
  00025FFE  ED00BF            mov     dbl(IER0), XAR3  ; XREF OUT: 0x00000000:MMR_IER0
  00026001  346A              neg     T2, AR2
  00026003  267A              sub     T3, AR2
  00026005  D604AA            add     ST0_55, AR2  ; XREF OUT: 0x00000004:MMR_ST0_55
  00026008  BC61              mov     hi(AC0), *AR3
  0002600A  4509              || mov hi(AC0), AR1
  0002600C  404A              add     #4, AR2
  0002600E  6389              bcc     loc_26017, AR1 == #0  ; XREF OUT: 0x00026017:loc_26017
  00026010  D6C19A            add     *AR6, AR2, AR1
  00026013  2469              add     T2, AR1
  00026015  C9C1              mov     AR1, *AR6
loc_26017:
  ; XREF IN: 0x0002600E(Code_Near_Jump)
  00026017  B008              mov     ST3_55 << #16, AC0  ; XREF OUT: 0x00000008:MMR_ST3_55
  00026019  D30A00            mpym    @MMR_ST3_55+2, AC0  ; XREF OUT: 0x0000000A
  0002601C  5800              mpy     T0, AC0
  0002601E  79400000          mpyk    #4000h, AC0
  00026022  100910            mant    AC0, AC0
  00026025  C5A1              mov     T1, *AR5
  00026027  4409              mov     hi(AC0), AR1
  00026029  C9E1              mov     AR1, *AR7
  0002602B  6609              bcc     loc_26039, AR1 == #0  ; XREF OUT: 0x00026039:loc_26039
  0002602D  D6A197            add     *AR5, T3, AR1
  00026030  D61899            add     AC1H, AR1  ; XREF OUT: 0x00000018:MMR_AC1H
  00026033  24A9              add     AR2, AR1
  00026035  4029              add     #2, AR1
  00026037  C9A1              mov     AR1, *AR5
loc_26039:
  ; XREF IN: 0x00025FCD(Code_Near_Jump), 0x0002602B(Code_Near_Jump)
  00026039  4662              bclr    FRCT
  0002603B  4E06              aadd    #6, SP
  0002603D  50F4              popboth XAR7
  0002603F  50E4              popboth XAR6
  00026041  50D4              popboth XAR5
  00026043  3A76              pop     T3, T2
  00026045  4804              ret
