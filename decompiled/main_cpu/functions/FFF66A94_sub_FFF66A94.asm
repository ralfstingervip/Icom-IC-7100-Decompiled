; ============================================================================
; Function: sub_FFF66A94
; Address:  0xFFF66A94 - 0xFFF66AC4 (size=57 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF66AEB (sub_FFF66AC4) [Code_Near_Jump]
;   <- 0xFFF6752F (sub_FFF67380) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF66A94..0xFFF66AC4 ---
sub_FFF66A94:
  ; XREF IN: 0xFFF6752F(Code_Near_Call)
  FFF66A94  FB3226EE0307      mov.l   #703EE26h, r3
  FFF66A9A  5C35              movu.w  [r3], r5
  FFF66A9C  5F14              movu.w  r1, r4
  FFF66A9E  FF0351            sub     r5, r1, r3
  FFF66AA1  4754              cmp     r5, r4
  FFF66AA3  2807              bge.b   loc_FFF66AAA  ; XREF OUT: 0xFFF66AAA:loc_FFF66AAA
  FFF66AA5  72352303          add     #323h, r3, r5
  FFF66AA9  0B                bra.s   loc_FFF66AAC  ; XREF OUT: 0xFFF66AAC:loc_FFF66AAC
loc_FFF66AAA:
  ; XREF IN: 0xFFF66AA3(Code_Near_Jump)
  FFF66AAA  EF35              mov.l   r3, r5
loc_FFF66AAC:
  ; XREF IN: 0xFFF66AA9(Code_Near_Jump)
  FFF66AAC  5F55              movu.w  r5, r5
  FFF66AAE  7605FF02          cmp     #2FFh, r5
  FFF66AB2  2405              bgtu.b  loc_FFF66AB7  ; XREF OUT: 0xFFF66AB7:loc_FFF66AB7
  FFF66AB4  6611              mov.l   #1, r1
  FFF66AB6  09                bra.s   loc_FFF66ABF  ; XREF OUT: 0xFFF66ABF:loc_FFF66ABF
loc_FFF66AB7:
  ; XREF IN: 0xFFF66AB2(Code_Near_Jump)
  FFF66AB7  76051D03          cmp     #31Dh, r5
  FFF66ABB  2308              bltu.b  loc_FFF66AC3  ; XREF OUT: 0xFFF66AC3:loc_FFF66AC3
  FFF66ABD  6601              mov.l   #0, r1
loc_FFF66ABF:
  ; XREF IN: 0xFFF66AB6(Code_Near_Jump)
  FFF66ABF  043DD4FA          bra.a   loc_FFF13EFC  ; XREF OUT: 0xFFF13EFC:loc_FFF13EFC
loc_FFF66AC3:
  ; XREF IN: 0xFFF66ABB(Code_Near_Jump)
  FFF66AC3  02                rts
; --- Chunk 0xFFF13EFC..0xFFF13F05 ---
loc_FFF13EFC:
  ; XREF IN: 0xFFF66ABF(Code_Near_Jump), 0xFFF66AEB(Code_Near_Jump)
  FFF13EFC  FB52928D0000      mov.l   #byte_8D92, r5  ; XREF OUT: 0x00008D92:byte_8D92
  FFF13F02  C351              mov.b   r1, [r5]
  FFF13F04  02                rts
