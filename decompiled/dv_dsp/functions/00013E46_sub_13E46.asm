; ============================================================================
; Function: sub_13E46
; Address:  0x00013E46 - 0x00013EEE (size=168 bytes, chunks=1)
; Callers (2):
;   <- 0x0001402A (sub_13EEE) [Code_Near_Call]
;   <- 0x00014042 (sub_13EEE) [Code_Near_Call]
; ============================================================================

sub_13E46:
  ; XREF IN: 0x0001402A(Code_Near_Call), 0x00014042(Code_Near_Call)
  00013E46  5066              psh     T2
  00013E48  EC31BE001924      amar    *(#word_3248), XAR3  ; XREF OUT: 0x00003248:word_3248
  00013E4E  EC61AE            amar    *AR3, XAR2
  00013E51  B44F13E5          amar    *+AR2(#13E5h)
  00013E55  A531002C08        mov     *(#word_5810), T1  ; XREF OUT: 0x00005810:word_5810
  00013E5A  A631002C06        mov     *(#word_580C), T2  ; XREF OUT: 0x0000580C:word_580C
  00013E5F  043430            bcc     loc_13E92, T0 <= #0  ; XREF OUT: 0x00013E92:loc_13E92
  00013E62  7C000194          sub     #1, T0, AR1
  00013E66  529E              mov     AR1, BRC0
  00013E68  7DFFFF06          and     #0FFFFh, T2, AC0
  00013E6C  104505            sfts    AC0, #5, AC1
  00013E6F  4A9A              rptblocal loc_13E8E  ; XREF OUT: 0x00013E8E:loc_13E8E
  00013E71  114307            || add AC0 << #7, AC1
  00013E74  A043              mov     *AR2+, AC0
  00013E76  76800090          bfxtr   #8000h, AC0, AR1
  00013E7A  2409              add     AC0, AR1
  00013E7C  4449              sfts    AR1, #-1
  00013E7E  7DFFFF05          and     #0FFFFh, T1, AC0
  00013E82  2410              add     AC1, AC0
  00013E84  7B106220          add     #1062h, AC0, AC2
  00013E88  90B0              mov     XAR3, AC0
  00013E8A  2420              add     AC2, AC0
  00013E8C  900C              mov     AC0, XAR4
loc_13E8E:
  ; XREF IN: 0x00013E6F(Data_Informational)
  00013E8E  C981              mov     AR1, *AR4
  00013E90  4115              || add #1, T1
loc_13E92:
  ; XREF IN: 0x00013E5F(Code_Near_Jump)
  00013E92  7600A098          mov     #0A0h, AR1
  00013E96  125494            cmpu    T1 < AR1, TC1
  00013E99  21                || nop
  00013E9A  046448            bcc     loc_13EE5, TC1  ; XREF OUT: 0x00013EE5:loc_13EE5
  00013E9D  3C49              mov     #4, AR1
  00013E9F  4016              add     #1, T2
  00013EA1  126494            cmpu    T2 < AR1, TC1
  00013EA4  21                || nop
  00013EA5  3C06              mov     #0, T2
  00013EA7  9EF4              xccpart !TC1
  00013EA9  AA31002C07        mov     *(#word_580E), AR2  ; XREF OUT: 0x0000580E:word_580E
  00013EAE  3C05              mov     #0, T1
  00013EB0  12A464            cmpu    AR2 < T2, TC1
  00013EB3  21                || nop
  00013EB4  046417            bcc     loc_13ECE, TC1  ; XREF OUT: 0x00013ECE:loc_13ECE
  00013EB7  1268A4            cmpu    T2 >= AR2, TC1
  00013EBA  21                || nop
  00013EBB  046422            bcc     loc_13EE0, TC1  ; XREF OUT: 0x00013EE0:loc_13EE0
  00013EBE  2269              mov     T2, AR1
  00013EC0  3C2A              mov     #2, AR2
  00013EC2  27A9              || sub AR2, AR1
  00013EC4  4049              add     #4, AR1
  00013EC6  12A494            cmpu    AR2 < AR1, TC1
  00013EC9  21                || nop
  00013ECA  6764              bcc     loc_13EDA, TC1  ; XREF OUT: 0x00013EDA:loc_13EDA
  00013ECC  4A12              b       loc_13EE0  ; XREF OUT: 0x00013EE0:loc_13EE0
loc_13ECE:
  ; XREF IN: 0x00013EB4(Code_Near_Jump)
  00013ECE  2269              mov     T2, AR1
  00013ED0  3C2A              mov     #2, AR2
  00013ED2  27A9              || sub AR2, AR1
  00013ED4  12A894            cmpu    AR2 >= AR1, TC1
  00013ED7  21                || nop
  00013ED8  6364              bcc     loc_13EE0, TC1  ; XREF OUT: 0x00013EE0:loc_13EE0
loc_13EDA:
  ; XREF IN: 0x00013ECA(Code_Near_Jump)
  00013EDA  E63101002C0A      mov     #1, *(#word_5814)  ; XREF OUT: 0x00005814:word_5814
loc_13EE0:
  ; XREF IN: 0x00013EBB(Code_Near_Jump), 0x00013ECC(Code_Near_Jump), 0x00013ED8(Code_Near_Jump)
  00013EE0  C631002C06        mov     T2, *(#word_580C)  ; XREF OUT: 0x0000580C:word_580C
loc_13EE5:
  ; XREF IN: 0x00013E9A(Code_Near_Jump)
  00013EE5  C531002C08        mov     T1, *(#word_5810)  ; XREF OUT: 0x00005810:word_5810
  00013EEA  5062              pop     T2
  00013EEC  4804              ret
