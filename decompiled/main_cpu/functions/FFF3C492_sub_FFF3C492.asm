; ============================================================================
; Function: sub_FFF3C492
; Address:  0xFFF3C492 - 0xFFF3C4DD (size=75 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C014 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF3BD1D (sub_FFF3BD1D) [Code_Near_Call]
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF3C492:
  ; XREF IN: 0xFFF1C014(Code_Near_Call)
  FFF3C492  7EA6              push.l  r6
  FFF3C494  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3C49A  B959              movu.w  0Ah[r5], r1
  FFF3C49C  7546FF            mov.l   #-1, r6
  FFF3C49F  397EF8            bsr.w   sub_FFF3BD1D  ; XREF OUT: 0xFFF3BD1D:sub_FFF3BD1D
  FFF3C4A2  2E18              bra.b   loc_FFF3C4BA  ; XREF OUT: 0xFFF3C4BA:loc_FFF3C4BA
loc_FFF3C4A4:
  ; XREF IN: 0xFFF3C4BD(Code_Near_Jump)
  FFF3C4A4  5B66              movu.b  r6, r6
  FFF3C4A6  6106              cmp     #0, r6
  FFF3C4A8  2017              beq.b   loc_FFF3C4BF  ; XREF OUT: 0xFFF3C4BF:loc_FFF3C4BF
  FFF3C4AA  39C5FA            bsr.w   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
  FFF3C4AD  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3C4B3  B949              movu.w  0Ah[r4], r1
  FFF3C4B5  6016              sub     #1, r6
  FFF3C4B7  3966F8            bsr.w   sub_FFF3BD1D  ; XREF OUT: 0xFFF3BD1D:sub_FFF3BD1D
loc_FFF3C4BA:
  ; XREF IN: 0xFFF3C4A2(Code_Near_Jump)
  FFF3C4BA  F51011            btst    #0, 11h[r1].b
  FFF3C4BD  21E7              bne.b   loc_FFF3C4A4  ; XREF OUT: 0xFFF3C4A4:loc_FFF3C4A4
loc_FFF3C4BF:
  ; XREF IN: 0xFFF3C4A8(Code_Near_Jump)
  FFF3C4BF  5B66              movu.b  r6, r6
  FFF3C4C1  6106              cmp     #0, r6
  FFF3C4C3  2117              bne.b   loc_FFF3C4DA  ; XREF OUT: 0xFFF3C4DA:loc_FFF3C4DA
  FFF3C4C5  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF3C4CB  5A45B105          movu.b  5B1h[r4], r5
  FFF3C4CF  6601              mov.l   #0, r1
  FFF3C4D1  6105              cmp     #0, r5
  FFF3C4D3  14                beq.s   loc_FFF3C4D7  ; XREF OUT: 0xFFF3C4D7:loc_FFF3C4D7
  FFF3C4D4  754122            mov.l   #22h, r1 ; '"'
loc_FFF3C4D7:
  ; XREF IN: 0xFFF3C4D3(Code_Near_Jump)
  FFF3C4D7  3916FC            bsr.w   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF3C4DA:
  ; XREF IN: 0xFFF3C4C3(Code_Near_Jump)
  FFF3C4DA  3F6601            rtsd    #4, r6-r6
