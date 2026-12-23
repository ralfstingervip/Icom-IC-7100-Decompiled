; ============================================================================
; Function: sub_FFF32B4F
; Address:  0xFFF32B4F - 0xFFF32B9E (size=79 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF32C4C (sub_FFF329EA) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF25044 (sub_FFF25044) [Code_Near_Call]
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EB35: ' MHz'
; ============================================================================

sub_FFF32B4F:
  ; XREF IN: 0xFFF32C4C(Code_Near_Call)
  FFF32B4F  7EA6              push.l  r6
  FFF32B51  6040              sub     #4, sp
  FFF32B53  DF24              mov.w   r2, r4
  FFF32B55  EF16              mov.l   r1, r6
  FFF32B57  754520            mov.l   #20h, r5 ; ' '
  FFF32B5A  6104              cmp     #0, r4
  FFF32B5C  2B06              ble.b   loc_FFF32B62  ; XREF OUT: 0xFFF32B62:loc_FFF32B62
  FFF32B5E  75452B            mov.l   #2Bh, r5 ; '+'
  FFF32B61  0A                bra.s   loc_FFF32B6B  ; XREF OUT: 0xFFF32B6B:loc_FFF32B6B
loc_FFF32B62:
  ; XREF IN: 0xFFF32B5C(Code_Near_Jump)
  FFF32B62  6104              cmp     #0, r4
  FFF32B64  2807              bge.b   loc_FFF32B6B  ; XREF OUT: 0xFFF32B6B:loc_FFF32B6B
  FFF32B66  7E14              neg     r4
  FFF32B68  754514            mov.l   #14h, r5
loc_FFF32B6B:
  ; XREF IN: 0xFFF32B61(Code_Near_Jump), 0xFFF32B64(Code_Near_Jump)
  FFF32B6B  C365              mov.b   r5, [r6]
  FFF32B6D  EF01              mov.l   sp, r1
  FFF32B6F  5F42              movu.w  r4, r2
  FFF32B71  05717EFE          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF32B75  6040              sub     #4, sp
  FFF32B77  6614              mov.l   #1, r4
  FFF32B79  3C0206            mov.b   #6, 8+var_6[sp]
  FFF32B7C  F8090103          mov.w   #301h, 8+var_8[sp]
  FFF32B80  716201            add     #1, r6, r2
  FFF32B83  710104            add     #8+var_4, sp, r1
  FFF32B86  EF43              mov.l   r4, r3
  FFF32B88  05BC24FF          bsr.a   sub_FFF25044  ; XREF OUT: 0xFFF25044:sub_FFF25044
  FFF32B8C  6240              add     #4, sp
  FFF32B8E  FB2235EBF9FF      mov.l   #aMhz_0, r2; " MHz"  ; XREF OUT: 0xFFF9EB35:aMhz_0
  FFF32B94  716106            add     #6, r6, r1
  FFF32B97  05707FFE          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF32B9B  3F6602            rtsd    #8, r6-r6
