; ============================================================================
; Function: sub_FFF3A224
; Address:  0xFFF3A224 - 0xFFF3A24B (size=39 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF3A2DB (sub_FFF3A24B) [Code_Near_Call]
;   <- 0xFFF3A48C (sub_FFF3A24B) [Code_Near_Call]
;   <- 0xFFF3A497 (sub_FFF3A24B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57C7C (sub_FFF57C7C) [Code_Near_Call]
; ============================================================================

sub_FFF3A224:
  ; XREF IN: 0xFFF3A2DB(Code_Near_Call), 0xFFF3A48C(Code_Near_Call), 0xFFF3A497(Code_Near_Call)
  FFF3A224  7EA6              push.l  r6
  FFF3A226  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3A22C  594532            movu.b  32h[r4], r5
  FFF3A22F  6616              mov.l   #1, r6
  FFF3A231  6D95              shll    #19h, r5
  FFF3A233  69C5              shlr    #1Ch, r5
  FFF3A235  5B54              movu.b  r5, r4
  FFF3A237  6134              cmp     #3, r4
  FFF3A239  210D              bne.b   loc_FFF3A246  ; XREF OUT: 0xFFF3A246:loc_FFF3A246
  FFF3A23B  6631              mov.l   #3, r1
  FFF3A23D  053FDA01          bsr.a   sub_FFF57C7C  ; XREF OUT: 0xFFF57C7C:sub_FFF57C7C
  FFF3A241  6101              cmp     #0, r1
  FFF3A243  13                beq.s   loc_FFF3A246  ; XREF OUT: 0xFFF3A246:loc_FFF3A246
  FFF3A244  6606              mov.l   #0, r6
loc_FFF3A246:
  ; XREF IN: 0xFFF3A239(Code_Near_Jump), 0xFFF3A243(Code_Near_Jump)
  FFF3A246  EF61              mov.l   r6, r1
  FFF3A248  3F6601            rtsd    #4, r6-r6
