; ============================================================================
; Function: sub_FFF77D5A
; Address:  0xFFF77D5A - 0xFFF77D9A (size=64 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF786A5 (sub_FFF78653) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF77628 (sub_FFF77628) [Code_Near_Call]
; ============================================================================

sub_FFF77D5A:
  ; XREF IN: 0xFFF786A5(Code_Near_Call)
  FFF77D5A  6E68              pushm   r6-r8
  FFF77D5C  FB42EC2B0000      mov.l   #byte_2BEC, r4  ; XREF OUT: 0x00002BEC:byte_2BEC
  FFF77D62  EC45              mov.l   [r4], r5
  FFF77D64  EF18              mov.l   r1, r8
  FFF77D66  AB5E              mov.l   34h[r5], r6
  FFF77D68  FB52F87EF8FF      mov.l   #unk_FFF87EF8, r5  ; XREF OUT: 0xFFF87EF8:unk_FFF87EF8
  FFF77D6E  A9DB              mov.l   1Ch[r5], r3
  FFF77D70  FDC437            shll    #4, r3, r7
  FFF77D73  4B67              add     r6, r7
  FFF77D75  2E1E              bra.b   loc_FFF77D93  ; XREF OUT: 0xFFF77D93:loc_FFF77D93
loc_FFF77D77:
  ; XREF IN: 0xFFF77D95(Code_Near_Jump)
  FFF77D77  B86D              movu.w  2[r6], r5
  FFF77D79  6105              cmp     #0, r5
  FFF77D7B  2015              beq.b   loc_FFF77D90  ; XREF OUT: 0xFFF77D90:loc_FFF77D90
  FFF77D7D  A869              mov.l   4[r6], r1
  FFF77D7F  6101              cmp     #0, r1
  FFF77D81  200F              beq.b   loc_FFF77D90  ; XREF OUT: 0xFFF77D90:loc_FFF77D90
  FFF77D83  06851803          cmp     0Ch[r1].l, r8
  FFF77D87  19                bne.s   loc_FFF77D90  ; XREF OUT: 0xFFF77D90:loc_FFF77D90
  FFF77D88  6612              mov.l   #1, r2
  FFF77D8A  399EF8            bsr.w   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
  FFF77D8D  3E6100            mov.l   #0, 4[r6]
loc_FFF77D90:
  ; XREF IN: 0xFFF77D7B(Code_Near_Jump), 0xFFF77D81(Code_Near_Jump), 0xFFF77D87(Code_Near_Jump)
  FFF77D90  716610            add     #10h, r6, r6
loc_FFF77D93:
  ; XREF IN: 0xFFF77D75(Code_Near_Jump)
  FFF77D93  4776              cmp     r7, r6
  FFF77D95  23E2              bltu.b  loc_FFF77D77  ; XREF OUT: 0xFFF77D77:loc_FFF77D77
  FFF77D97  3F6803            rtsd    #0Ch, r6-r8
