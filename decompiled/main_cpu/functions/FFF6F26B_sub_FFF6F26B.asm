; ============================================================================
; Function: sub_FFF6F26B
; Address:  0xFFF6F26B - 0xFFF6F28E (size=35 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0DF8F (sub_FFF0C94B) [Code_Near_Call]
;   <- 0xFFF6A675 (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A714 (sub_FFF6A2BA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6EBE2 (sub_FFF6EBE2) [Code_Near_Call]
; ============================================================================

sub_FFF6F26B:
  ; XREF IN: 0xFFF0DF8F(Code_Near_Call), 0xFFF6A675(Code_Near_Call), 0xFFF6A714(Code_Near_Call)
  FFF6F26B  7EA6              push.l  r6
  FFF6F26D  FB5293270100      mov.l   #byte_12793, r5  ; XREF OUT: 0x00012793:byte_12793
  FFF6F273  5854              movu.b  [r5], r4
  FFF6F275  FB3294270100      mov.l   #byte_12794, r3  ; XREF OUT: 0x00012794:byte_12794
  FFF6F27B  6606              mov.l   #0, r6
  FFF6F27D  4434              cmp     [r3], r4
  FFF6F27F  18                bne.s   loc_FFF6F287  ; XREF OUT: 0xFFF6F287:loc_FFF6F287
  FFF6F280  0562F9FF          bsr.a   sub_FFF6EBE2  ; XREF OUT: 0xFFF6EBE2:sub_FFF6EBE2
  FFF6F284  6101              cmp     #0, r1
  FFF6F286  13                beq.s   loc_FFF6F289  ; XREF OUT: 0xFFF6F289:loc_FFF6F289
loc_FFF6F287:
  ; XREF IN: 0xFFF6F27F(Code_Near_Jump)
  FFF6F287  6616              mov.l   #1, r6
loc_FFF6F289:
  ; XREF IN: 0xFFF6F286(Code_Near_Jump)
  FFF6F289  EF61              mov.l   r6, r1
  FFF6F28B  3F6601            rtsd    #4, r6-r6
