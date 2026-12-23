; ============================================================================
; Function: sub_FFF2C0EB
; Address:  0xFFF2C0EB - 0xFFF2C146 (size=91 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1F95F (sub_FFF1F93E) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2C146 (sub_FFF2C146) [Code_Near_Call]
;   -> 0xFFF3C0CE (sub_FFF3C0CE) [Code_Near_Call]
; ============================================================================

sub_FFF2C0EB:
  ; XREF IN: 0xFFF1F95F(Code_Near_Call)
  FFF2C0EB  7EA6              push.l  r6
  FFF2C0ED  F82401            mov.b   #1, [r2]
  FFF2C0F0  FB5222340000      mov.l   #byte_3422, r5  ; XREF OUT: 0x00003422:byte_3422
  FFF2C0F6  EF26              mov.l   r2, r6
  FFF2C0F8  5C52              movu.w  [r5], r2
  FFF2C0FA  FB5226340000      mov.l   #byte_3426, r5  ; XREF OUT: 0x00003426:byte_3426
  FFF2C100  5C53              movu.w  [r5], r3
  FFF2C102  660F              mov.l   #0, r15
  FFF2C104  EF25              mov.l   r2, r5
  FFF2C106  4732              cmp     r3, r2
  FFF2C108  290E              blt.b   loc_FFF2C116  ; XREF OUT: 0xFFF2C116:loc_FFF2C116
  FFF2C10A  EF24              mov.l   r2, r4
  FFF2C10C  FC2734            divu    r3, r4
  FFF2C10F  EF35              mov.l   r3, r5
  FFF2C111  4F54              mul     r5, r4
  FFF2C113  FF0542            sub     r4, r2, r5
loc_FFF2C116:
  ; XREF IN: 0xFFF2C108(Code_Near_Jump)
  FFF2C116  5F55              movu.w  r5, r5
  FFF2C118  5B11              movu.b  r1, r1
  FFF2C11A  4B15              add     r1, r5
  FFF2C11C  FB428AAF0000      mov.l   #byte_AF8A, r4  ; XREF OUT: 0x0000AF8A:byte_AF8A
  FFF2C122  6335              mul     #3, r5
  FFF2C124  4B54              add     r5, r4
  FFF2C126  714501            add     #1, r4, r5
  FFF2C129  5C51              movu.w  [r5], r1
  FFF2C12B  5845              movu.b  [r4], r5
  FFF2C12D  6135              cmp     #3, r5
  FFF2C12F  1F                bne.s   loc_FFF2C136  ; XREF OUT: 0xFFF2C136:loc_FFF2C136
  FFF2C130  EF62              mov.l   r6, r2
  FFF2C132  391400            bsr.w   sub_FFF2C146  ; XREF OUT: 0xFFF2C146:sub_FFF2C146
  FFF2C135  0A                bra.s   loc_FFF2C13F  ; XREF OUT: 0xFFF2C13F:loc_FFF2C13F
loc_FFF2C136:
  ; XREF IN: 0xFFF2C12F(Code_Near_Jump)
  FFF2C136  6115              cmp     #1, r5
  FFF2C138  19                bne.s   loc_FFF2C141  ; XREF OUT: 0xFFF2C141:loc_FFF2C141
  FFF2C139  EF62              mov.l   r6, r2
  FFF2C13B  0593FF00          bsr.a   sub_FFF3C0CE  ; XREF OUT: 0xFFF3C0CE:sub_FFF3C0CE
loc_FFF2C13F:
  ; XREF IN: 0xFFF2C135(Code_Near_Jump)
  FFF2C13F  EF1F              mov.l   r1, r15
loc_FFF2C141:
  ; XREF IN: 0xFFF2C138(Code_Near_Jump)
  FFF2C141  EFF1              mov.l   r15, r1
  FFF2C143  3F6601            rtsd    #4, r6-r6
