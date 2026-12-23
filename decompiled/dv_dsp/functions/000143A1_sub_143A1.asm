; ============================================================================
; Function: sub_143A1
; Address:  0x000143A1 - 0x00014401 (size=96 bytes, chunks=1)
; Callers (1):
;   <- 0x00012950 (sub_12737) [Code_Near_Call]
; ============================================================================

sub_143A1:
  ; XREF IN: 0x00012950(Code_Near_Call)
  000143A1  A931002984        mov     *(#word_5308), AR1  ; XREF OUT: 0x00005308:word_5308
  000143A6  7A00000A          mov     #0 << #16, AC0
  000143AA  7B0001A9          add     #1, AR1, AR2
  000143AE  7DFFFF19          and     #0FFFFh, AR1, AC1
  000143B2  7E28E400          or      #28E4h, AC0, AC0
  000143B6  2410              add     AC1, AC0
  000143B8  900B              mov     AC0, XAR3
  000143BA  CA31002984        mov     AR2, *(#word_5308)  ; XREF OUT: 0x00005308:word_5308
  000143BF  C461              mov     T0, *AR3
  000143C1  7600A0A8          mov     #0A0h, AR2
  000143C5  A931002984        mov     *(#word_5308), AR1  ; XREF OUT: 0x00005308:word_5308
  000143CA  1294A4            cmpu    AR1 < AR2, TC1
  000143CD  21                || nop
  000143CE  9674              xcc     !TC1
  000143D0  E63100002984      mov     #0, *(#word_5308)  ; XREF OUT: 0x00005308:word_5308
  000143D6  9674              xcc     !TC1
  000143D8  A931002984        mov     *(#word_5308), AR1  ; XREF OUT: 0x00005308:word_5308
  000143DD  76CCCD58          mov     #-3333h, T1
  000143E1  D3310D002984      mpymu   *(#word_5308), T1, AC0  ; XREF OUT: 0x00005308:word_5308
  000143E7  100729            sftl    AC0, #-23
  000143EA  100510            sfts    AC0, #16
  000143ED  7900A000          mpyk    #0A0h, AC0
  000143F1  220A              mov     AC0, AR2
  000143F3  129CA4            cmpu    AR1 != AR2, TC1
  000143F6  21                || nop
  000143F7  9674              xcc     !TC1
  000143F9  E63101002DF9      mov     #1, *(#word_5BF2)  ; XREF OUT: 0x00005BF2:word_5BF2
  000143FF  4804              ret
