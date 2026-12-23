; ============================================================================
; Function: sub_19770
; Address:  0x00019770 - 0x00019811 (size=161 bytes, chunks=1)
; Callers (1):
;   <- 0x00019951 (sub_1991B) [Code_Near_Call]
; ============================================================================

sub_19770:
  ; XREF IN: 0x00019951(Code_Near_Call)
  00019770  120814            cmpu    AC0 >= AC1, TC1
  00019773  108700            sftl    AC0, #0, AC2
  00019776  3C03              mov     #0, AC3
  00019778  9EF4              xccpart !TC1
  0001977A  102820            exp     AC2, T2
  0001977D  5166              || psh T2
  0001977F  109700            sftl    AC1, #0, AC2
  00019782  102810            exp     AC2, T1
  00019785  21                || nop
  00019786  2665              sub     T2, T1
  00019788  04747F            bcc     loc_1980A, !TC1  ; XREF OUT: 0x0001980A:loc_1980A
  0001978B  3C03              mov     #0, AC3
  0001978D  9E80              xccpart AC0 == #0
  0001978F  040078            bcc     loc_1980A, AC0 == #0  ; XREF OUT: 0x0001980A:loc_1980A
  00019792  7AFFFF3A          mov     #-1 << #16, AC3
  00019796  9E81              xccpart AC1 == #0
  00019798  7EFFFF33          or      #0FFFFh, AC3, AC3
  0001979C  9E81              xccpart AC1 == #0
  0001979E  040169            bcc     loc_1980A, AC1 == #0  ; XREF OUT: 0x0001980A:loc_1980A
  000197A1  3E19              mov     #-1, AR1
  000197A3  5D94              || sftl AC1, T1, AC2
  000197A5  126C90            cmp     T2 != AR1, TC1
  000197A8  3D01              || mov #0, AC1
  000197AA  3C11              mov     #1, AC1
  000197AC  9EF4              xccpart !TC1
  000197AE  120824            cmpu    AC0 >= AC2, TC1
  000197B1  5CD4              sftl    AC1, T1, AC3
  000197B3  5031              sftl    AC3, #-1
  000197B5  9EF4              xccpart !TC1
  000197B7  040115            bcc     loc_197CF, AC1 == #0  ; XREF OUT: 0x000197CF:loc_197CF
  000197BA  120424            cmpu    AC0 < AC2, TC1
  000197BD  2620              sub     AC2, AC0
  000197BF  9EF4              xccpart !TC1
  000197C1  5021              sftl    AC2, #-1
  000197C3  9EF4              xccpart !TC1
  000197C5  5021              sftl    AC2, #-1
  000197C7  9EE4              xccpart TC1
  000197C9  2620              sub     AC2, AC0
  000197CB  9EE4              xccpart TC1
  000197CD  4A02              b       loc_197D1  ; XREF OUT: 0x000197D1:loc_197D1
loc_197CF:
  ; XREF IN: 0x000197B7(Code_Near_Jump)
  000197CF  4015              add     #1, T1
loc_197D1:
  ; XREF IN: 0x000197CD(Code_Near_Jump)
  000197D1  043520            bcc     loc_197F4, T1 <= #0  ; XREF OUT: 0x000197F4:loc_197F4
  000197D4  7C000195          sub     #1, T1, AR1
  000197D8  529E              mov     AR1, BRC0
  000197DA  4A95              rptblocal loc_197F1  ; XREF OUT: 0x000197F1:loc_197F1
  000197DC  120424            cmpu    AC0 < AC2, TC1
  000197DF  3D09              || mov #0, AR1
  000197E1  3C19              mov     #1, AR1
  000197E3  9EF4              xccpart !TC1
  000197E5  120424            cmpu    AC0 < AC2, TC1
  000197E8  2291              mov     AR1, AC1
  000197EA  2620              sub     AC2, AC0
  000197EC  9EF4              xccpart !TC1
  000197EE  104101            or      AC0 << #1, AC1
loc_197F1:
  ; XREF IN: 0x000197DA(Data_Informational)
  000197F1  1A0001            or      #0, AC1, AC0
loc_197F4:
  ; XREF IN: 0x000197D1(Code_Near_Jump)
  000197F4  040513            bcc     loc_1980A, T1 == #0  ; XREF OUT: 0x0001980A:loc_1980A
  000197F7  76002098          mov     #20h, AR1
  000197FB  2659              sub     T1, AR1
  000197FD  2295              mov     AR1, T1
  000197FF  5C04              sftl    AC0, T1
  00019801  3455              neg     T1
  00019803  5C04              sftl    AC0, T1
  00019805  2A30              or      AC3, AC0
  00019807  1A0030            or      #0, AC0, AC3
loc_1980A:
  ; XREF IN: 0x00019788(Code_Near_Jump), 0x0001978F(Code_Near_Jump), 0x0001979E(Code_Near_Jump), 0x000197F4(Code_Near_Jump)
  0001980A  5062              pop     T2
  0001980C  1A0003            or      #0, AC3, AC0
  0001980F  4804              ret
