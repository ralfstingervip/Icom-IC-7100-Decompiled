; ============================================================================
; Function: sub_FFF2C1F5
; Address:  0xFFF2C1F5 - 0xFFF2C26A (size=117 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2BFD5 (sub_FFF2BEFF) [Code_Near_Call]
;   <- 0xFFF2C2BD (sub_FFF2C291) [Code_Near_Call]
;   <- 0xFFF2C2C3 (sub_FFF2C291) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4B21E (sub_FFF4B21E) [Code_Near_Call]
;   -> 0xFFF4B230 (sub_FFF4B230) [Code_Near_Call]
;   -> 0xFFF2BE00 (sub_FFF2BE00) [Code_Near_Jump]
; ============================================================================

sub_FFF2C1F5:
  ; XREF IN: 0xFFF2BFD5(Code_Near_Call), 0xFFF2C2BD(Code_Near_Call), 0xFFF2C2C3(Code_Near_Call)
  FFF2C1F5  7EA6              push.l  r6
  FFF2C1F7  5F14              movu.w  r1, r4
  FFF2C1F9  FB528BAF0000      mov.l   #byte_AF8B, r5  ; XREF OUT: 0x0000AF8B:byte_AF8B
  FFF2C1FF  6334              mul     #3, r4
  FFF2C201  4B45              add     r4, r5
  FFF2C203  FBF21E340000      mov.l   #byte_341E, r15  ; XREF OUT: 0x0000341E:byte_341E
  FFF2C209  5C54              movu.w  [r5], r4
  FFF2C20B  5CF3              movu.w  [r15], r3
  FFF2C20D  5B46              movu.b  r4, r6
  FFF2C20F  7553A8            cmp     #-58h, r3
  FFF2C212  200F              beq.b   loc_FFF2C221  ; XREF OUT: 0xFFF2C221:loc_FFF2C221
  FFF2C214  7553A9            cmp     #-57h, r3
  FFF2C217  12                beq.s   loc_FFF2C221  ; XREF OUT: 0xFFF2C221:loc_FFF2C221
  FFF2C218  7553AA            cmp     #-56h, r3
  FFF2C21B  16                beq.s   loc_FFF2C221  ; XREF OUT: 0xFFF2C221:loc_FFF2C221
  FFF2C21C  7553AB            cmp     #-55h, r3
  FFF2C21F  2138              bne.b   loc_FFF2C257  ; XREF OUT: 0xFFF2C257:loc_FFF2C257
loc_FFF2C221:
  ; XREF IN: 0xFFF2C212(Code_Near_Jump), 0xFFF2C217(Code_Near_Jump), 0xFFF2C21B(Code_Near_Jump)
  FFF2C221  FB1254B10000      mov.l   #byte_B154, r1  ; XREF OUT: 0x0000B154:byte_B154
  FFF2C227  05F7EF01          bsr.a   sub_FFF4B21E  ; XREF OUT: 0xFFF4B21E:sub_FFF4B21E
  FFF2C22B  FBF21E340000      mov.l   #byte_341E, r15  ; XREF OUT: 0x0000341E:byte_341E
  FFF2C231  5CF3              movu.w  [r15], r3
  FFF2C233  FB421C1DF8FF      mov.l   #unk_FFF81D1C, r4  ; XREF OUT: 0xFFF81D1C:unk_FFF81D1C
  FFF2C239  6C53              shll    #5, r3
  FFF2C23B  4B34              add     r3, r4
  FFF2C23D  EC43              mov.l   [r4], r3
  FFF2C23F  4716              cmp     r1, r6
  FFF2C241  200C              beq.b   loc_FFF2C24D  ; XREF OUT: 0xFFF2C24D:loc_FFF2C24D
  FFF2C243  EF62              mov.l   r6, r2
  FFF2C245  EF31              mov.l   r3, r1
  FFF2C247  05E9EF01          bsr.a   sub_FFF4B230  ; XREF OUT: 0xFFF4B230:sub_FFF4B230
  FFF2C24B  2E1A              bra.b   loc_FFF2C265  ; XREF OUT: 0xFFF2C265:loc_FFF2C265
loc_FFF2C24D:
  ; XREF IN: 0xFFF2C241(Code_Near_Jump)
  FFF2C24D  FB2254B10000      mov.l   #byte_B154, r2  ; XREF OUT: 0x0000B154:byte_B154
  FFF2C253  D023              mov.w   [r2], [r3]
  FFF2C255  2E10              bra.b   loc_FFF2C265  ; XREF OUT: 0xFFF2C265:loc_FFF2C265
loc_FFF2C257:
  ; XREF IN: 0xFFF2C21F(Code_Near_Jump)
  FFF2C257  FB421C1DF8FF      mov.l   #unk_FFF81D1C, r4  ; XREF OUT: 0xFFF81D1C:unk_FFF81D1C
  FFF2C25D  6C53              shll    #5, r3
  FFF2C25F  4B34              add     r3, r4
  FFF2C261  EC45              mov.l   [r4], r5
  FFF2C263  C356              mov.b   r6, [r5]
loc_FFF2C265:
  ; XREF IN: 0xFFF2C24B(Code_Near_Jump), 0xFFF2C255(Code_Near_Jump)
  FFF2C265  7EB6              pop     r6
  FFF2C267  3899FB            bra.w   sub_FFF2BE00  ; XREF OUT: 0xFFF2BE00:sub_FFF2BE00
