; ============================================================================
; Function: sub_FFF20231
; Address:  0xFFF20231 - 0xFFF2026D (size=60 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF20405 (sub_FFF203EA) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF5A82B (sub_FFF5A82B) [Code_Near_Call]
;   -> 0xFFF56CD2 (sub_FFF56CD2) [Code_Near_Call]
;   -> 0xFFF4CB2B (sub_FFF4CB2B) [Code_Near_Call]
; ============================================================================

sub_FFF20231:
  ; XREF IN: 0xFFF20405(Code_Near_Call), 0xFFF7F874(Data_Offset)
  FFF20231  7EA6              push.l  r6
  FFF20233  05F8A503          bsr.a   sub_FFF5A82B  ; XREF OUT: 0xFFF5A82B:sub_FFF5A82B
  FFF20237  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF2023D  6616              mov.l   #1, r6
  FFF2023F  F456              btst    #6, [r5].b
  FFF20241  2115              bne.b   loc_FFF20256  ; XREF OUT: 0xFFF20256:loc_FFF20256
  FFF20243  F457              btst    #7, [r5].b
  FFF20245  210E              bne.b   loc_FFF20253  ; XREF OUT: 0xFFF20253:loc_FFF20253
  FFF20247  6101              cmp     #0, r1
  FFF20249  2011              beq.b   loc_FFF2025A  ; XREF OUT: 0xFFF2025A:loc_FFF2025A
  FFF2024B  05876A03          bsr.a   sub_FFF56CD2  ; XREF OUT: 0xFFF56CD2:sub_FFF56CD2
  FFF2024F  6646              mov.l   #4, r6
  FFF20251  2E17              bra.b   loc_FFF20268  ; XREF OUT: 0xFFF20268:loc_FFF20268
loc_FFF20253:
  ; XREF IN: 0xFFF20245(Code_Near_Jump)
  FFF20253  6101              cmp     #0, r1
  FFF20255  15                beq.s   loc_FFF2025A  ; XREF OUT: 0xFFF2025A:loc_FFF2025A
loc_FFF20256:
  ; XREF IN: 0xFFF20241(Code_Near_Jump)
  FFF20256  6626              mov.l   #2, r6
  FFF20258  2E10              bra.b   loc_FFF20268  ; XREF OUT: 0xFFF20268:loc_FFF20268
loc_FFF2025A:
  ; XREF IN: 0xFFF20249(Code_Near_Jump), 0xFFF20255(Code_Near_Jump)
  FFF2025A  6611              mov.l   #1, r1
  FFF2025C  05CFC802          bsr.a   sub_FFF4CB2B  ; XREF OUT: 0xFFF4CB2B:sub_FFF4CB2B
  FFF20260  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF20266  F054              bset    #4, [r5].b
loc_FFF20268:
  ; XREF IN: 0xFFF20251(Code_Near_Jump), 0xFFF20258(Code_Near_Jump)
  FFF20268  EF61              mov.l   r6, r1
  FFF2026A  3F6601            rtsd    #4, r6-r6
