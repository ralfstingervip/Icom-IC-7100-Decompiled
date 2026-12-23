; ============================================================================
; Function: sub_FFF677BA
; Address:  0xFFF677BA - 0xFFF677F8 (size=62 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF67621 (sub_FFF6760A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF67763 (sub_FFF67763) [Code_Near_Call]
; ============================================================================

sub_FFF677BA:
  ; XREF IN: 0xFFF67621(Code_Near_Call)
  FFF677BA  7EA6              push.l  r6
  FFF677BC  FB42BAEB0107      mov.l   #701EBBAh, r4
  FFF677C2  73456C0202        add     #2026Ch, r4, r5
  FFF677C7  73446E0202        add     #2026Eh, r4, r4
  FFF677CC  5C52              movu.w  [r5], r2
  FFF677CE  5C41              movu.w  [r4], r1
  FFF677D0  FB3A2303          mov.l   #323h, r3
  FFF677D4  398FFF            bsr.w   sub_FFF67763  ; XREF OUT: 0xFFF67763:sub_FFF67763
  FFF677D7  FB4A2203          mov.l   #322h, r4
  FFF677DB  4314              sub     r1, r4
  FFF677DD  5F45              movu.w  r4, r5
  FFF677DF  FB32B8D3F8FF      mov.l   #unk_FFF8D3B8, r3  ; XREF OUT: 0xFFF8D3B8:unk_FFF8D3B8
  FFF677E5  6606              mov.l   #0, r6
  FFF677E7  0B                bra.s   loc_FFF677EA  ; XREF OUT: 0xFFF677EA:loc_FFF677EA
loc_FFF677E8:
  ; XREF IN: 0xFFF677F1(Code_Near_Jump)
  FFF677E8  6216              add     #1, r6
loc_FFF677EA:
  ; XREF IN: 0xFFF677E7(Code_Near_Jump)
  FFF677EA  5B66              movu.b  r6, r6
  FFF677EC  FED634            movu.w  [r6, r3], r4
  FFF677EF  4745              cmp     r4, r5
  FFF677F1  2AF7              bgt.b   loc_FFF677E8  ; XREF OUT: 0xFFF677E8:loc_FFF677E8
  FFF677F3  EF61              mov.l   r6, r1
  FFF677F5  3F6601            rtsd    #4, r6-r6
