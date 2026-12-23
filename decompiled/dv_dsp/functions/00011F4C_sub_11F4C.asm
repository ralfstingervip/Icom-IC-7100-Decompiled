; ============================================================================
; Function: sub_11F4C
; Address:  0x00011F4C - 0x0001208E (size=322 bytes, chunks=1)
; Callers (11):
;   <- 0x00012095 (sub_1208E) [Code_Near_Call]
;   <- 0x000121C0 (sub_1219D) [Code_Near_Call]
;   <- 0x0001230F (sub_122C5) [Code_Near_Call]
;   <- 0x00012767 (sub_12737) [Code_Near_Call]
;   <- 0x000127FF (sub_12737) [Code_Near_Call]
;   <- 0x0001290E (sub_12737) [Code_Near_Call]
;   <- 0x00012ABD (sub_12A5F) [Code_Near_Call]
;   <- 0x00012B74 (sub_12B3D) [Code_Near_Call]
;   <- 0x00012BDE (sub_12B3D) [Code_Near_Call]
;   <- 0x00012D08 (sub_12B3D) [Code_Near_Call]
;   <- 0x00012D94 (sub_12D5C) [Code_Near_Call]
; Callees (1):
;   -> 0x0001991B (sub_1991B) [Code_Near_Call]
; ============================================================================

sub_11F4C:
  ; XREF IN: 0x00012095(Code_Near_Call), 0x000121C0(Code_Near_Call), 0x0001230F(Code_Near_Call), 0x00012767(Code_Near_Call), 0x000127FF(Code_Near_Call), 0x0001290E(Code_Near_Call), 0x00012ABD(Code_Near_Call), 0x00012B74(Code_Near_Call), ... (+3)
  00011F4C  4EFF              aadd    #-1, SP
  00011F4E  2240              mov     T0, AC0
  00011F50  18FFB5            and     #0FFh, T1, AR3
  00011F53  3C8A              mov     #8, AR2
  00011F55  7C00019B          sub     #1, AR3, AR1
  00011F59  12A894            cmpu    AR2 >= AR1, TC1
  00011F5C  21                || nop
  00011F5D  046410            bcc     loc_11F70, TC1  ; XREF OUT: 0x00011F70:loc_11F70
  00011F60  3C7A              mov     #7, AR2
  00011F62  7C00F89B          sub     #0F8h, AR3, AR1
  00011F66  12A894            cmpu    AR2 >= AR1, TC1
  00011F69  21                || nop
  00011F6A  04641C            bcc     loc_11F89, TC1  ; XREF OUT: 0x00011F89:loc_11F89
  00011F6D  06010C            b       loc_1207C  ; XREF OUT: 0x0001207C:loc_1207C
loc_11F70:
  ; XREF IN: 0x00011F5D(Code_Near_Jump)
  00011F70  7C00019B          sub     #1, AR3, AR1
  00011F74  7A00001A          mov     #0 << #16, AC1
  00011F78  5190              || sftl AR1, #1
  00011F7A  7E53A611          or      #53A6h, AC1, AC1
  00011F7E  2292              mov     AR1, AC2
  00011F80  2421              add     AC2, AC1
  00011F82  901B              mov     AC1, XAR3
  00011F84  ED6118            mov     dbl(*AR3), AC1
  00011F87  9101              b       AC1
loc_11F89:
  ; XREF IN: 0x00011F6A(Code_Near_Jump)
  00011F89  7C00F89B          sub     #0F8h, AR3, AR1
  00011F8D  7A00001A          mov     #0 << #16, AC1
  00011F91  5190              || sftl AR1, #1
  00011F93  7E53B811          or      #53B8h, AC1, AC1
  00011F97  2292              mov     AR1, AC2
  00011F99  2421              add     AC2, AC1
  00011F9B  901B              mov     AC1, XAR3
  00011F9D  ED6118            mov     dbl(*AR3), AC1
  00011FA0  9101              b       AC1
  00011FA2  2241              mov     T0, AC1
  00011FA4  1A0001            or      #0, AC1, AC0
  00011FA7  3C51              mov     #5, AC1
  00011FA9  111301            || add AC1 << #1, AC0
  00011FAC  6C01991B          call    sub_1991B  ; XREF OUT: 0x0001991B:sub_1991B
  00011FB0  0600C9            b       loc_1207C  ; XREF OUT: 0x0001207C:loc_1207C
  00011FB3  4440              sfts    AC0, #-1
  00011FB5  0600C4            b       loc_1207C  ; XREF OUT: 0x0001207C:loc_1207C
  00011FB8  A11098            mov     mmap(@AC0L), AC1  ; XREF OUT: 0x00000010:MMR_AC0L
  00011FBB  1A0001            or      #0, AC1, AC0
  00011FBE  3CE1              mov     #0Eh, AC1
  00011FC0  111302            || add AC1 << #2, AC0
  00011FC3  6C01991B          call    sub_1991B  ; XREF OUT: 0x0001991B:sub_1991B
  00011FC7  0600B2            b       loc_1207C  ; XREF OUT: 0x0001207C:loc_1207C
  00011FCA  10053E            sfts    AC0, #-2
  00011FCD  0600AC            b       loc_1207C  ; XREF OUT: 0x0001207C:loc_1207C
  00011FD0  3CB1              mov     #0Bh, AC1
  00011FD2  4550              || sfts AC0, #1
  00011FD4  6C01991B          call    sub_1991B  ; XREF OUT: 0x0001991B:sub_1991B
  00011FD8  0600A1            b       loc_1207C  ; XREF OUT: 0x0001207C:loc_1207C
  00011FDB  10053C            sfts    AC0, #-4
  00011FDE  06009B            b       loc_1207C  ; XREF OUT: 0x0001207C:loc_1207C
  00011FE1  3CB1              mov     #0Bh, AC1
  00011FE3  6C01991B          call    sub_1991B  ; XREF OUT: 0x0001991B:sub_1991B
  00011FE7  060092            b       loc_1207C  ; XREF OUT: 0x0001207C:loc_1207C
  00011FEA  3C51              mov     #5, AC1
  00011FEC  110502            || sfts AC0, #2
  00011FEF  6C01991B          call    sub_1991B  ; XREF OUT: 0x0001991B:sub_1991B
  00011FF3  060086            b       loc_1207C  ; XREF OUT: 0x0001207C:loc_1207C
  00011FF6  100502            sfts    AC0, #2
  00011FF9  060080            b       loc_1207C  ; XREF OUT: 0x0001207C:loc_1207C
  00011FFC  A11098            mov     mmap(@AC0L), AC1  ; XREF OUT: 0x00000010:MMR_AC0L
  00011FFF  1A0001            or      #0, AC1, AC0
  00012002  101303            add     AC1 << #3, AC0
  00012005  10453F            sfts    AC0, #-1, AC1
  00012008  105722            sftl    AC1, #-30
  0001200B  2401              add     AC0, AC1
  0001200D  10153E            sfts    AC1, #-2, AC0
  00012010  060069            b       loc_1207C  ; XREF OUT: 0x0001207C:loc_1207C
  00012013  A11098            mov     mmap(@AC0L), AC1  ; XREF OUT: 0x00000010:MMR_AC0L
  00012016  1A0001            or      #0, AC1, AC0
  00012019  3C51              mov     #5, AC1
  0001201B  111303            || add AC1 << #3, AC0
  0001201E  6C01991B          call    sub_1991B  ; XREF OUT: 0x0001991B:sub_1991B
  00012022  060057            b       loc_1207C  ; XREF OUT: 0x0001207C:loc_1207C
  00012025  A11098            mov     mmap(@AC0L), AC1  ; XREF OUT: 0x00000010:MMR_AC0L
  00012028  1A0001            or      #0, AC1, AC0
  0001202B  101302            add     AC1 << #2, AC0
  0001202E  10453F            sfts    AC0, #-1, AC1
  00012031  105722            sftl    AC1, #-30
  00012034  2401              add     AC0, AC1
  00012036  10153E            sfts    AC1, #-2, AC0
  00012039  060040            b       loc_1207C  ; XREF OUT: 0x0001207C:loc_1207C
  0001203C  A01098            mov     mmap(@AC0L), AC0  ; XREF OUT: 0x00000010:MMR_AC0L
  0001203F  104503            sfts    AC0, #3, AC1
  00012042  2601              sub     AC0, AC1
  00012044  101721            sftl    AC1, #-31, AC0
  00012047  2410              add     AC1, AC0
  00012049  4440              sfts    AC0, #-1
  0001204B  4A2F              b       loc_1207C  ; XREF OUT: 0x0001207C:loc_1207C
  0001204D  3C51              mov     #5, AC1
  0001204F  110504            || sfts AC0, #4
  00012052  6C01991B          call    sub_1991B  ; XREF OUT: 0x0001991B:sub_1991B
  00012056  4A24              b       loc_1207C  ; XREF OUT: 0x0001207C:loc_1207C
  00012058  A01098            mov     mmap(@AC0L), AC0  ; XREF OUT: 0x00000010:MMR_AC0L
  0001205B  1A0010            or      #0, AC0, AC1
  0001205E  104302            add     AC0 << #2, AC1
  00012061  101721            sftl    AC1, #-31, AC0
  00012064  2410              add     AC1, AC0
  00012066  4440              sfts    AC0, #-1
  00012068  4A12              b       loc_1207C  ; XREF OUT: 0x0001207C:loc_1207C
  0001206A  5000              sftl    AC0, #1
  0001206C  4A0E              b       loc_1207C  ; XREF OUT: 0x0001207C:loc_1207C
  0001206E  A11098            mov     mmap(@AC0L), AC1  ; XREF OUT: 0x00000010:MMR_AC0L
  00012071  101503            sfts    AC1, #3, AC0
  00012074  3C51              mov     #5, AC1
  00012076  2710              || sub AC1, AC0
  00012078  6C01991B          call    sub_1991B  ; XREF OUT: 0x0001991B:sub_1991B
loc_1207C:
  ; XREF IN: 0x00011F6D(Code_Near_Jump), 0x00011FB0(Code_Near_Jump), 0x00011FB5(Code_Near_Jump), 0x00011FC7(Code_Near_Jump), 0x00011FCD(Code_Near_Jump), 0x00011FD8(Code_Near_Jump), 0x00011FDE(Code_Near_Jump), 0x00011FE7(Code_Near_Jump), ... (+9)
  0001207C  76800018          mov     #-8000h, AC1
  00012080  2E10              max     AC1, AC0
  00012082  767FFF18          mov     #7FFFh, AC1
  00012086  3001              min     AC0, AC1
  00012088  2214              mov     AC1, T0
  0001208A  4E01              aadd    #1, SP
  0001208C  4804              ret
