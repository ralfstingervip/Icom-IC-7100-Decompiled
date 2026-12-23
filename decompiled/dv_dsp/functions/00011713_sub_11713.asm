; ============================================================================
; Function: sub_11713
; Address:  0x00011713 - 0x0001178A (size=119 bytes, chunks=1)
; Callees (3):
;   -> 0x000115F0 (sub_115F0) [Code_Near_Call]
;   -> 0x00011645 (sub_11645) [Code_Near_Call]
;   -> 0x000116EC (sub_116EC) [Code_Near_Call]
; ============================================================================

sub_11713:
  00011713  50D5              pshboth XAR5
  00011715  20                nop
  00011716  50E5              pshboth XAR6
  00011718  4EFF              aadd    #-1, SP
  0001171A  EC31DE0045AE      amar    *(#word_8B5C), XAR5  ; XREF OUT: 0x00008B5C:word_8B5C
  00011720  ECA19E            amar    *AR5, XAR1
  00011723  ECA18E            amar    *AR5, XAR0
  00011726  B42F0109          amar    *+AR1(#109h)
  0001172A  146584            aadd    #65h, AR0
  0001172D  08FEC0            call    sub_115F0  ; XREF OUT: 0x000115F0:sub_115F0
  00011730  ECA19E            amar    *AR5, XAR1
  00011733  ECA18E            amar    *AR5, XAR0
  00011736  B42F0111          amar    *+AR1(#111h)
  0001173A  146D84            aadd    #6Dh, AR0
  0001173D  08FF05            call    sub_11645  ; XREF OUT: 0x00011645:sub_11645
  00011740  1429D4            aadd    #29h, AR5
  00011743  ECA18E            amar    *AR5, XAR0
  00011746  ECA1BE            amar    *AR5, XAR3
  00011749  1429B4            aadd    #29h, AR3
  0001174C  142984            aadd    #29h, AR0
  0001174F  EC61EE            amar    *AR3, XAR6
  00011752  08FF97            call    sub_116EC  ; XREF OUT: 0x000116EC:sub_116EC
  00011755  3C19              mov     #1, AR1
  00011757  124090            cmp     T0 == AR1, TC1
  0001175A  21                || nop
  0001175B  046419            bcc     loc_11777, TC1  ; XREF OUT: 0x00011777:loc_11777
  0001175E  ECA1AE            amar    *AR5, XAR2
  00011761  ECC1BE            amar    *AR6, XAR3
  00011764  4D28              || rpt #28h
  00011766  806514            mov     *AR3+, *AR2+
  00011769  E63164004727      mov     #64h, *(#word_8E4E)  ; XREF OUT: 0x00008E4E:word_8E4E
  0001176F  E63101004742      mov     #1, *(#word_8E84)  ; XREF OUT: 0x00008E84:word_8E84
  00011775  4A06              b       loc_1177D  ; XREF OUT: 0x0001177D:loc_1177D
loc_11777:
  ; XREF IN: 0x0001175B(Code_Near_Jump)
  00011777  E63168004727      mov     #68h, *(#word_8E4E)  ; XREF OUT: 0x00008E4E:word_8E4E
loc_1177D:
  ; XREF IN: 0x00011775(Code_Near_Jump)
  0001177D  A431004727        mov     *(#word_8E4E), T0  ; XREF OUT: 0x00008E4E:word_8E4E
  00011782  4E01              aadd    #1, SP
  00011784  50E4              popboth XAR6
  00011786  50D4              popboth XAR5
  00011788  4804              ret
