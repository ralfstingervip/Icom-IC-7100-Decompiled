; ============================================================================
; Function: sub_FFF6F7EF
; Address:  0xFFF6F7EF - 0xFFF6F81B (size=44 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6F619 (sub_FFF6F593) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF6DDD7 (sub_FFF6DDD7) [Code_Near_Call]
;   -> 0xFFF6FC00 (sub_FFF6FC00) [Code_Near_Call]
;   -> 0xFFF6FD3E (sub_FFF6FD3E) [Code_Near_Jump]
; ============================================================================

sub_FFF6F7EF:
  ; XREF IN: 0xFFF6F619(Code_Near_Call)
  FFF6F7EF  FB52682A0000      mov.l   #byte_2A68, r5  ; XREF OUT: 0x00002A68:byte_2A68
  FFF6F7F5  F457              btst    #7, [r5].b
  FFF6F7F7  2023              beq.b   loc_FFF6F81A  ; XREF OUT: 0xFFF6F81A:loc_FFF6F81A
  FFF6F7F9  05DEE5FF          bsr.a   sub_FFF6DDD7  ; XREF OUT: 0xFFF6DDD7:sub_FFF6DDD7
  FFF6F7FD  6101              cmp     #0, r1
  FFF6F7FF  18                bne.s   loc_FFF6F807  ; XREF OUT: 0xFFF6F807:loc_FFF6F807
  FFF6F800  6601              mov.l   #0, r1
  FFF6F802  39FE03            bsr.w   sub_FFF6FC00  ; XREF OUT: 0xFFF6FC00:sub_FFF6FC00
  FFF6F805  2E10              bra.b   loc_FFF6F815  ; XREF OUT: 0xFFF6F815:loc_FFF6F815
loc_FFF6F807:
  ; XREF IN: 0xFFF6F7FF(Code_Near_Jump)
  FFF6F807  FB4298270100      mov.l   #byte_12798, r4  ; XREF OUT: 0x00012798:byte_12798
  FFF6F80D  5841              movu.b  [r4], r1
  FFF6F80F  39F103            bsr.w   sub_FFF6FC00  ; XREF OUT: 0xFFF6FC00:sub_FFF6FC00
  FFF6F812  6101              cmp     #0, r1
  FFF6F814  16                beq.s   loc_FFF6F81A  ; XREF OUT: 0xFFF6F81A:loc_FFF6F81A
loc_FFF6F815:
  ; XREF IN: 0xFFF6F805(Code_Near_Jump)
  FFF6F815  6611              mov.l   #1, r1
  FFF6F817  382705            bra.w   sub_FFF6FD3E  ; XREF OUT: 0xFFF6FD3E:sub_FFF6FD3E
loc_FFF6F81A:
  ; XREF IN: 0xFFF6F7F7(Code_Near_Jump), 0xFFF6F814(Code_Near_Jump)
  FFF6F81A  02                rts
