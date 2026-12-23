; ============================================================================
; Function: sub_261C8
; Address:  0x000261C8 - 0x0002625C (size=148 bytes, chunks=1)
; Callers (1):
;   <- 0x00025497 (sub_253D6) [Code_Near_Call]
; Callees (5):
;   -> 0x00025E54 (sub_25E54) [Code_Near_Call]
;   -> 0x00025F30 (sub_25F30) [Code_Near_Call]
;   -> 0x00025F78 (sub_25F78) [Code_Near_Call]
;   -> 0x00026048 (sub_26048) [Code_Near_Call]
;   -> 0x0002613C (sub_2613C) [Code_Near_Call]
; ============================================================================

sub_261C8:
  ; XREF IN: 0x00025497(Code_Near_Call)
  000261C8  3876              psh     T3, T2
  000261CA  50D5              pshboth XAR5
  000261CC  50E5              pshboth XAR6
  000261CE  50F5              pshboth XAR7
  000261D0  4EBA              aadd    #-46h, SP
  000261D2  EC21DE            amar    *AR1, XAR5
  000261D5  EC41EE            amar    *AR2, XAR6
  000261D8  EC0CCE            amar    ST0, XAR4  ; XREF OUT: 0x0000000C:dword_C
  000261DB  EC01FE            amar    *AR0, XAR7
  000261DE  EC7E9E            amar    REA0L, XAR1  ; XREF OUT: 0x0000007E:MMR_REA0L
  000261E1  EB08B5            mov     XAR3, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  000261E4  A5A1              mov     *AR5, T1
  000261E6  2356              || mov T1, T2
  000261E8  EC80AE            amar    RSA1H, XAR2  ; XREF OUT: 0x00000080:MMR_RSA1H
  000261EB  EC7C8E            amar    REA0H, XAR0  ; XREF OUT: 0x0000007C:MMR_REA0H
  000261EE  EC82BE            amar    RSA1L, XAR3  ; XREF OUT: 0x00000082:MMR_RSA1L
  000261F1  EB00F5            mov     XAR7, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  000261F4  C604              mov     T2, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  000261F6  2347              || mov T0, T3
  000261F8  08FC59            call    sub_25E54  ; XREF OUT: 0x00025E54:sub_25E54
  000261FB  A57E              mov     REA0L, T1  ; XREF OUT: 0x0000007E:MMR_REA0L
  000261FD  A47C              mov     REA0H, T0  ; XREF OUT: 0x0000007C:MMR_REA0H
  000261FF  ED089F            mov     dbl(ST3_55), XAR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  00026202  ECC18E            amar    *AR6, XAR0
  00026205  08FD28            call    sub_25F30  ; XREF OUT: 0x00025F30:sub_25F30
  00026208  A97C              mov     REA0H, AR1  ; XREF OUT: 0x0000007C:MMR_REA0H
  0002620A  043943            bcc     loc_26250, AR1 <= #0  ; XREF OUT: 0x00026250:loc_26250
  0002620D  A982              mov     RSA1L, AR1  ; XREF OUT: 0x00000082:MMR_RSA1L
  0002620F  EC8ABE            amar    IER1, XAR3  ; XREF OUT: 0x0000008A:MMR_IER1
  00026212  EC88AE            amar    RPTC, XAR2  ; XREF OUT: 0x00000088:MMR_RPTC
  00026215  EC848E            amar    REA1H, XAR0  ; XREF OUT: 0x00000084:MMR_REA1H
  00026218  A47C              mov     REA0H, T0  ; XREF OUT: 0x0000007C:MMR_REA0H
  0002621A  A57E              mov     REA0L, T1  ; XREF OUT: 0x0000007E:MMR_REA0L
  0002621C  AC80              mov     RSA1H, AR4  ; XREF OUT: 0x00000080:MMR_RSA1H
  0002621E  C900              mov     AR1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00026220  C702              mov     T3, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  00026222  EC869E            amar    REA1L, XAR1  ; XREF OUT: 0x00000086:MMR_REA1L
  00026225  08FD50            call    sub_25F78  ; XREF OUT: 0x00025F78:sub_25F78
  00026228  EC0CBE            amar    ST0, XAR3  ; XREF OUT: 0x0000000C:dword_C
  0002622B  A584              mov     REA1H, T1  ; XREF OUT: 0x00000084:MMR_REA1H
  0002622D  AA86              mov     REA1L, AR2  ; XREF OUT: 0x00000086:MMR_REA1L
  0002622F  AC8A              mov     IER1, AR4  ; XREF OUT: 0x0000008A:MMR_IER1
  00026231  ECA19E            amar    *AR5, XAR1
  00026234  EB00B5            mov     XAR3, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00026237  ECE18E            amar    *AR7, XAR0
  0002623A  AB88              mov     RPTC, AR3  ; XREF OUT: 0x00000088:MMR_RPTC
  0002623C  2364              || mov T2, T0
  0002623E  08FE07            call    sub_26048  ; XREF OUT: 0x00026048:sub_26048
  00026241  ECA19E            amar    *AR5, XAR1
  00026244  ECE18E            amar    *AR7, XAR0
  00026247  AA7E              mov     REA0L, AR2  ; XREF OUT: 0x0000007E:MMR_REA0L
  00026249  A57C              mov     REA0H, T1  ; XREF OUT: 0x0000007C:MMR_REA0H
  0002624B  2364              || mov T2, T0
  0002624D  08FEEC            call    sub_2613C  ; XREF OUT: 0x0002613C:sub_2613C
loc_26250:
  ; XREF IN: 0x0002620A(Code_Near_Jump)
  00026250  4E46              aadd    #46h, SP
  00026252  50F4              popboth XAR7
  00026254  50E4              popboth XAR6
  00026256  50D4              popboth XAR5
  00026258  3A76              pop     T3, T2
  0002625A  4804              ret
