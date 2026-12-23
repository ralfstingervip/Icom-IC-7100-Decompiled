; ============================================================================
; Function: sub_FFF66AC4
; Address:  0xFFF66AC4 - 0xFFF66AF0 (size=53 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF66FE3 (sub_FFF66F6B) [Code_Near_Call]
;   <- 0xFFF6732F (sub_FFF670A6) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF13EFC (sub_FFF66A94) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF66AC4..0xFFF66AF0 ---
sub_FFF66AC4:
  ; XREF IN: 0xFFF66FE3(Code_Near_Call), 0xFFF6732F(Code_Near_Call)
  FFF66AC4  FB3226EE0307      mov.l   #703EE26h, r3
  FFF66ACA  5C35              movu.w  [r3], r5
  FFF66ACC  5F14              movu.w  r1, r4
  FFF66ACE  FF0351            sub     r5, r1, r3
  FFF66AD1  4754              cmp     r5, r4
  FFF66AD3  2807              bge.b   loc_FFF66ADA  ; XREF OUT: 0xFFF66ADA:loc_FFF66ADA
  FFF66AD5  72342303          add     #323h, r3, r4
  FFF66AD9  0B                bra.s   loc_FFF66ADC  ; XREF OUT: 0xFFF66ADC:loc_FFF66ADC
loc_FFF66ADA:
  ; XREF IN: 0xFFF66AD3(Code_Near_Jump)
  FFF66ADA  EF34              mov.l   r3, r4
loc_FFF66ADC:
  ; XREF IN: 0xFFF66AD9(Code_Near_Jump)
  FFF66ADC  5F44              movu.w  r4, r4
  FFF66ADE  75541A            cmp     #1Ah, r4
  FFF66AE1  280E              bge.b   loc_FFF66AEF  ; XREF OUT: 0xFFF66AEF:loc_FFF66AEF
  FFF66AE3  7604FF02          cmp     #2FFh, r4
  FFF66AE7  2508              bleu.b  loc_FFF66AEF  ; XREF OUT: 0xFFF66AEF:loc_FFF66AEF
  FFF66AE9  6611              mov.l   #1, r1
  FFF66AEB  0411D4FA          bra.a   loc_FFF13EFC  ; XREF OUT: 0xFFF13EFC:loc_FFF13EFC
loc_FFF66AEF:
  ; XREF IN: 0xFFF66AE1(Code_Near_Jump), 0xFFF66AE7(Code_Near_Jump)
  FFF66AEF  02                rts
; --- Chunk 0xFFF13EFC..0xFFF13F05 ---
loc_FFF13EFC:
  ; XREF IN: 0xFFF66ABF(Code_Near_Jump), 0xFFF66AEB(Code_Near_Jump)
  FFF13EFC  FB52928D0000      mov.l   #byte_8D92, r5  ; XREF OUT: 0x00008D92:byte_8D92
  FFF13F02  C351              mov.b   r1, [r5]
  FFF13F04  02                rts
