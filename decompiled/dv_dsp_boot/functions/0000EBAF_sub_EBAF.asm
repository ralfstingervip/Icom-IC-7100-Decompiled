; ============================================================================
; Function: sub_EBAF
; Address:  0x0000EBAF - 0x0000ECCB (size=284 bytes, chunks=1)
; Callers (2):
;   <- 0x0000ED23 (sub_ECCB) [Code_Near_Call]
;   <- 0x0000ED44 (sub_ECCB) [Code_Near_Call]
; Callees (4):
;   -> 0x0000EE2A (sub_EE2A) [Code_Near_Call]
;   -> 0x0000E4DE (sub_E4DE) [Code_Near_Call]
;   -> 0x0000E36F (sub_E36F) [Code_Near_Call]
;   -> 0x0000EB8A (sub_EB8A) [Code_Near_Call]
; ============================================================================

sub_EBAF:
  ; XREF IN: 0x0000ED23(Code_Near_Call), 0x0000ED44(Code_Near_Call)
  0000EBAF  50D5              pshboth XAR5
  0000EBB1  20                nop
  0000EBB2  20                nop
  0000EBB3  A931002C10        mov     *(#word_5820), AR1  ; XREF OUT: 0x00005820:word_5820
  0000EBB8  EC31DE002B07      amar    *(#word_560E), XAR5  ; XREF OUT: 0x0000560E:word_560E
  0000EBBE  7DFFFF19          and     #0FFFFh, AR1, AC1
  0000EBC2  90D0              mov     XAR5, AC0
  0000EBC4  2410              add     AC1, AC0
  0000EBC6  900B              mov     AC0, XAR3
  0000EBC8  D8AD990062        sub     AR1, *AR5(#62h), AR1
  0000EBCD  1462B4            aadd    #62h, AR3
  0000EBD0  7B000149          add     #1, AR1, T0
  0000EBD4  90B0              mov     XAR3, AC0
  0000EBD6  9008              mov     AC0, XAR0
  0000EBD8  6C00EE2A          call    sub_EE2A  ; XREF OUT: 0x0000EE2A:sub_EE2A
  0000EBDC  D63194002C10      add     *(#word_5820), T0, AR1  ; XREF OUT: 0x00005820:word_5820
  0000EBE2  AAAD0062          mov     *AR5(#62h), AR2
  0000EBE6  12A894            cmpu    AR2 >= AR1, TC1
  0000EBE9  21                || nop
  0000EBEA  6D6400D4          bcc     loc_ECC2, TC1  ; XREF OUT: 0x0000ECC2:loc_ECC2
  0000EBEE  E63100002C10      mov     #0, *(#word_5820)  ; XREF OUT: 0x00005820:word_5820
  0000EBF4  ECA1BE            amar    *AR5, XAR3
  0000EBF7  90D0              mov     XAR5, AC0
  0000EBF9  1462B4            aadd    #62h, AR3
  0000EBFC  DF6115            mov     uns(*AR3), AC1
  0000EBFF  2410              add     AC1, AC0
  0000EC01  900A              mov     AC0, XAR2
  0000EC03  F04D00FF0062      cmp     *AR2(#62h) == #255, TC1
  0000EC09  6D7400AD          bcc     loc_ECBA, !TC1  ; XREF OUT: 0x0000ECBA:loc_ECBA
  0000EC0D  A061              mov     *AR3, AC0
  0000EC0F  ECA18E            amar    *AR5, XAR0
  0000EC12  110708            || sftl AC0, #8
  0000EC15  DA0D400063        or      *AR0(#63h), AC0, T0
  0000EC1A  A931002C12        mov     *(#word_5824), AR1  ; XREF OUT: 0x00005824:word_5824
  0000EC1F  04191D            bcc     loc_EC3F, AR1 != #0  ; XREF OUT: 0x0000EC3F:loc_EC3F
  0000EC22  76030098          mov     #300h, AR1
  0000EC26  124C94            cmpu    T0 != AR1, TC1
  0000EC29  21                || nop
  0000EC2A  9674              xcc     !TC1
  0000EC2C  E63101002C12      mov     #1, *(#word_5824)  ; XREF OUT: 0x00005824:word_5824
  0000EC32  B40F010C          amar    *+AR0(#10Ch)
  0000EC36  F5010001          or      #1, *AR0
  0000EC3A  9E74              || xcc !TC1
  0000EC3C  060088            b       loc_ECC7  ; XREF OUT: 0x0000ECC7:loc_ECC7
loc_EC3F:
  ; XREF IN: 0x0000EC1F(Code_Near_Jump)
  0000EC3F  760300A8          mov     #300h, AR2
  0000EC43  2349              || mov T0, AR1
  0000EC45  1290A4            cmpu    AR1 == AR2, TC1
  0000EC48  21                || nop
  0000EC49  04645F            bcc     loc_ECAB, TC1  ; XREF OUT: 0x0000ECAB:loc_ECAB
  0000EC4C  76040AA8          mov     #40Ah, AR2
  0000EC50  1290A4            cmpu    AR1 == AR2, TC1
  0000EC53  21                || nop
  0000EC54  04644F            bcc     loc_ECA6, TC1  ; XREF OUT: 0x0000ECA6:loc_ECA6
  0000EC57  7604C1A8          mov     #4C1h, AR2
  0000EC5B  1290A4            cmpu    AR1 == AR2, TC1
  0000EC5E  21                || nop
  0000EC5F  6764              bcc     loc_EC6F, TC1  ; XREF OUT: 0x0000EC6F:loc_EC6F
  0000EC61  760ACFA8          mov     #0ACFh, AR2
  0000EC65  1290A4            cmpu    AR1 == AR2, TC1
  0000EC68  21                || nop
  0000EC69  04642F            bcc     loc_EC9B, TC1  ; XREF OUT: 0x0000EC9B:loc_EC9B
  0000EC6C  060058            b       loc_ECC7  ; XREF OUT: 0x0000ECC7:loc_ECC7
loc_EC6F:
  ; XREF IN: 0x0000EC5F(Code_Near_Jump)
  0000EC6F  EC31AE0079A9      amar    *(#word_F352), XAR2  ; XREF OUT: 0x0000F352:word_F352
  0000EC75  EC31BE002B07      amar    *(#word_560E), XAR3  ; XREF OUT: 0x0000560E:word_560E
  0000EC7B  A941              mov     *AR2, AR1
  0000EC7D  AC6D0064          mov     *AR3(#64h), AR4
  0000EC81  12CC94            cmpu    AR4 != AR1, TC1
  0000EC84  21                || nop
  0000EC85  04643F            bcc     loc_ECC7, TC1  ; XREF OUT: 0x0000ECC7:loc_ECC7
  0000EC88  A953              mov     *(AR2+T1), AR1
  0000EC8A  AA6D0065          mov     *AR3(#65h), AR2
  0000EC8E  12AC94            cmpu    AR2 != AR1, TC1
  0000EC91  21                || nop
  0000EC92  046432            bcc     loc_ECC7, TC1  ; XREF OUT: 0x0000ECC7:loc_ECC7
  0000EC95  6C00E4DE          call    sub_E4DE  ; XREF OUT: 0x0000E4DE:sub_E4DE
  0000EC99  4A2C              b       loc_ECC7  ; XREF OUT: 0x0000ECC7:loc_ECC7
loc_EC9B:
  ; XREF IN: 0x0000EC69(Code_Near_Jump)
  0000EC9B  146484            aadd    #64h, AR0
  0000EC9E  3D84              || mov #8, T0
  0000ECA0  6C00E36F          call    sub_E36F  ; XREF OUT: 0x0000E36F:sub_E36F
  0000ECA4  4A21              b       loc_ECC7  ; XREF OUT: 0x0000ECC7:loc_ECC7
loc_ECA6:
  ; XREF IN: 0x0000EC54(Code_Near_Jump)
  0000ECA6  08FEE1            call    sub_EB8A  ; XREF OUT: 0x0000EB8A:sub_EB8A
  0000ECA9  4A1C              b       loc_ECC7  ; XREF OUT: 0x0000ECC7:loc_ECC7
loc_ECAB:
  ; XREF IN: 0x0000EC49(Code_Near_Jump)
  0000ECAB  E63101002C12      mov     #1, *(#word_5824)  ; XREF OUT: 0x00005824:word_5824
  0000ECB1  F5310001002C13    or      #1, *(#word_5826)  ; XREF OUT: 0x00005826:word_5826
  0000ECB8  4A0D              b       loc_ECC7  ; XREF OUT: 0x0000ECC7:loc_ECC7
loc_ECBA:
  ; XREF IN: 0x0000EC09(Code_Near_Jump)
  0000ECBA  E63101002C11      mov     #1, *(#word_5822)  ; XREF OUT: 0x00005822:word_5822
  0000ECC0  4A05              b       loc_ECC7  ; XREF OUT: 0x0000ECC7:loc_ECC7
loc_ECC2:
  ; XREF IN: 0x0000EBEA(Code_Near_Jump)
  0000ECC2  C931002C10        mov     AR1, *(#word_5820)  ; XREF OUT: 0x00005820:word_5820
loc_ECC7:
  ; XREF IN: 0x0000EC3C(Code_Near_Jump), 0x0000EC6C(Code_Near_Jump), 0x0000EC85(Code_Near_Jump), 0x0000EC92(Code_Near_Jump), 0x0000EC99(Code_Near_Jump), 0x0000ECA4(Code_Near_Jump), 0x0000ECA9(Code_Near_Jump), 0x0000ECB8(Code_Near_Jump), ... (+1)
  0000ECC7  50D4              popboth XAR5
  0000ECC9  4804              ret
