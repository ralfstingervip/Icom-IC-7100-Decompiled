; ============================================================================
; Function: sub_13C83
; Address:  0x00013C83 - 0x00013D0B (size=136 bytes, chunks=1)
; Callers (1):
;   <- 0x00013D8B (sub_13D0B) [Code_Near_Call]
; ============================================================================

sub_13C83:
  ; XREF IN: 0x00013D8B(Code_Near_Call)
  00013C83  A931002CFD        mov     *(#word_59FA), AR1  ; XREF OUT: 0x000059FA:word_59FA
  00013C88  7DFFFF09          and     #0FFFFh, AR1, AC0
  00013C8C  7B0001A9          add     #1, AR1, AR2
  00013C90  EC31BE001924      amar    *(#word_3248), XAR3  ; XREF OUT: 0x00003248:word_3248
  00013C96  104504            sfts    AC0, #4, AC1
  00013C99  CA31002CFD        mov     AR2, *(#word_59FA)  ; XREF OUT: 0x000059FA:word_59FA
  00013C9E  104305            add     AC0 << #5, AC1
  00013CA1  90B0              mov     XAR3, AC0
  00013CA3  2410              add     AC1, AC0
  00013CA5  900A              mov     AC0, XAR2
  00013CA7  B46F1439          amar    *+AR3(#1439h)
  00013CAB  B44F12E9          amar    *+AR2(#12E9h)
  00013CAF  4C2F              rpt     #2Fh
  00013CB1  806514            mov     *AR3+, *AR2+
  00013CB4  3C5A              mov     #5, AR2
  00013CB6  A931002CFD        mov     *(#word_59FA), AR1  ; XREF OUT: 0x000059FA:word_59FA
  00013CBB  1294A4            cmpu    AR1 < AR2, TC1
  00013CBE  21                || nop
  00013CBF  9674              xcc     !TC1
  00013CC1  E63100002CFD      mov     #0, *(#word_59FA)  ; XREF OUT: 0x000059FA:word_59FA
  00013CC7  9674              xcc     !TC1
  00013CC9  A931002CFD        mov     *(#word_59FA), AR1  ; XREF OUT: 0x000059FA:word_59FA
  00013CCE  AA31002CFE        mov     *(#word_59FC), AR2  ; XREF OUT: 0x000059FC:word_59FC
  00013CD3  12AC94            cmpu    AR2 != AR1, TC1
  00013CD6  21                || nop
  00013CD7  04642F            bcc     locret_13D09, TC1  ; XREF OUT: 0x00013D09:locret_13D09
  00013CDA  7B00019A          add     #1, AR2, AR1
  00013CDE  C931002CFE        mov     AR1, *(#word_59FC)  ; XREF OUT: 0x000059FC:word_59FC
  00013CE3  3C5A              mov     #5, AR2
  00013CE5  1294A4            cmpu    AR1 < AR2, TC1
  00013CE8  21                || nop
  00013CE9  9674              xcc     !TC1
  00013CEB  E63100002CFE      mov     #0, *(#word_59FC)  ; XREF OUT: 0x000059FC:word_59FC
  00013CF1  F7310001002CFE    add     #1, *(#word_59FC)  ; XREF OUT: 0x000059FC:word_59FC
  00013CF8  A931002CFE        mov     *(#word_59FC), AR1  ; XREF OUT: 0x000059FC:word_59FC
  00013CFD  1294A4            cmpu    AR1 < AR2, TC1
  00013D00  21                || nop
  00013D01  9674              xcc     !TC1
  00013D03  E63100002CFE      mov     #0, *(#word_59FC)  ; XREF OUT: 0x000059FC:word_59FC
locret_13D09:
  ; XREF IN: 0x00013CD7(Code_Near_Jump)
  00013D09  4804              ret
