; ============================================================================
; Function: sub_FFF2C161
; Address:  0xFFF2C161 - 0xFFF2C1DF (size=126 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1F9A0 (sub_FFF1F998) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2B808 (sub_FFF2B808) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Jump]
; ============================================================================

sub_FFF2C161:
  ; XREF IN: 0xFFF1F9A0(Code_Near_Call)
  FFF2C161  5B11              movu.b  r1, r1
  FFF2C163  FB5222340000      mov.l   #byte_3422, r5  ; XREF OUT: 0x00003422:byte_3422
  FFF2C169  06C851            add     [r5].uw, r1
  FFF2C16C  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF2C172  D341              mov.w   r1, [r4]
  FFF2C174  3994F6            bsr.w   sub_FFF2B808  ; XREF OUT: 0xFFF2B808:sub_FFF2B808
  FFF2C177  FB4220340000      mov.l   #byte_3420, r4  ; XREF OUT: 0x00003420:byte_3420
  FFF2C17D  FB5226340000      mov.l   #byte_3426, r5  ; XREF OUT: 0x00003426:byte_3426
  FFF2C183  5C42              movu.w  [r4], r2
  FFF2C185  5C53              movu.w  [r5], r3
  FFF2C187  EF24              mov.l   r2, r4
  FFF2C189  4732              cmp     r3, r2
  FFF2C18B  290E              blt.b   loc_FFF2C199  ; XREF OUT: 0xFFF2C199:loc_FFF2C199
  FFF2C18D  EF25              mov.l   r2, r5
  FFF2C18F  FC2735            divu    r3, r5
  FFF2C192  EF34              mov.l   r3, r4
  FFF2C194  4F45              mul     r4, r5
  FFF2C196  FF0452            sub     r5, r2, r4
loc_FFF2C199:
  ; XREF IN: 0xFFF2C18B(Code_Near_Jump)
  FFF2C199  5F45              movu.w  r4, r5
  FFF2C19B  FB228AAF0000      mov.l   #byte_AF8A, r2  ; XREF OUT: 0x0000AF8A:byte_AF8A
  FFF2C1A1  6335              mul     #3, r5
  FFF2C1A3  4B52              add     r5, r2
  FFF2C1A5  5825              movu.b  [r2], r5
  FFF2C1A7  6115              cmp     #1, r5
  FFF2C1A9  200C              beq.b   loc_FFF2C1B5  ; XREF OUT: 0xFFF2C1B5:loc_FFF2C1B5
  FFF2C1AB  6125              cmp     #2, r5
  FFF2C1AD  200E              beq.b   loc_FFF2C1BB  ; XREF OUT: 0xFFF2C1BB:loc_FFF2C1BB
  FFF2C1AF  6135              cmp     #3, r5
  FFF2C1B1  201B              beq.b   loc_FFF2C1CC  ; XREF OUT: 0xFFF2C1CC:loc_FFF2C1CC
  FFF2C1B3  2E2B              bra.b   loc_FFF2C1DE  ; XREF OUT: 0xFFF2C1DE:loc_FFF2C1DE
loc_FFF2C1B5:
  ; XREF IN: 0xFFF2C1A9(Code_Near_Jump)
  FFF2C1B5  6212              add     #1, r2
  FFF2C1B7  5C21              movu.w  [r2], r1
  FFF2C1B9  2E0F              bra.b   loc_FFF2C1C8  ; XREF OUT: 0xFFF2C1C8:loc_FFF2C1C8
loc_FFF2C1BB:
  ; XREF IN: 0xFFF2C1AD(Code_Near_Jump)
  FFF2C1BB  6212              add     #1, r2
  FFF2C1BD  FB521E340000      mov.l   #byte_341E, r5  ; XREF OUT: 0x0000341E:byte_341E
  FFF2C1C3  D025              mov.w   [r2], [r5]
  FFF2C1C5  754126            mov.l   #26h, r1 ; '&'
loc_FFF2C1C8:
  ; XREF IN: 0xFFF2C1B9(Code_Near_Jump)
  FFF2C1C8  0425FF00          bra.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF2C1CC:
  ; XREF IN: 0xFFF2C1B1(Code_Near_Jump)
  FFF2C1CC  6212              add     #1, r2
  FFF2C1CE  5C25              movu.w  [r2], r5
  FFF2C1D0  FB32ECFAF7FF      mov.l   #byte_FFF7FAEC, r3; BE32 fn -> 0xFFF34127  ; XREF OUT: 0xFFF7FAEC:byte_FFF7FAEC
  FFF2C1D6  63C5              mul     #0Ch, r5
  FFF2C1D8  4B53              add     r5, r3
  FFF2C1DA  EC35              mov.l   [r3], r5
  FFF2C1DC  7F05              jmp     r5
loc_FFF2C1DE:
  ; XREF IN: 0xFFF2C1B3(Code_Near_Jump)
  FFF2C1DE  02                rts
