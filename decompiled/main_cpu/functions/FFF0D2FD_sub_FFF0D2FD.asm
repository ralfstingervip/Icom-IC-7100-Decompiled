; ============================================================================
; Function: sub_FFF0D2FD
; Address:  0xFFF0D2FD - 0xFFF0D32C (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0D02C (sub_FFF0CFC1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF0D32C (sub_FFF0D32C) [Code_Near_Call]
;   -> 0xFFF0D343 (sub_FFF0D343) [Code_Near_Call]
; ============================================================================

sub_FFF0D2FD:
  ; XREF IN: 0xFFF0D02C(Code_Near_Call)
  FFF0D2FD  392F00            bsr.w   sub_FFF0D32C  ; XREF OUT: 0xFFF0D32C:sub_FFF0D32C
  FFF0D300  FB4274030000      mov.l   #byte_374, r4  ; XREF OUT: 0x00000374:byte_374
  FFF0D306  EF13              mov.l   r1, r3
  FFF0D308  F54413            btst    #4, 13h[r4].b
  FFF0D30B  FCDB52            scgeu.l r5
  FFF0D30E  200F              beq.b   loc_FFF0D31D  ; XREF OUT: 0xFFF0D31D:loc_FFF0D31D
  FFF0D310  F83400            mov.b   #0, [r3]
  FFF0D313  713101            add     #1, r3, r1
  FFF0D316  392D00            bsr.w   sub_FFF0D343  ; XREF OUT: 0xFFF0D343:sub_FFF0D343
  FFF0D319  EF13              mov.l   r1, r3
  FFF0D31B  2E0E              bra.b   loc_FFF0D329  ; XREF OUT: 0xFFF0D329:loc_FFF0D329
loc_FFF0D31D:
  ; XREF IN: 0xFFF0D30E(Code_Near_Jump)
  FFF0D31D  F54714            btst    #7, 14h[r4].b
  FFF0D320  FCDB52            scgeu.l r5
  FFF0D323  16                beq.s   loc_FFF0D329  ; XREF OUT: 0xFFF0D329:loc_FFF0D329
  FFF0D324  6635              mov.l   #3, r5
  FFF0D326  FD2035            mov.b   r5, [r3+]
loc_FFF0D329:
  ; XREF IN: 0xFFF0D31B(Code_Near_Jump), 0xFFF0D323(Code_Near_Jump)
  FFF0D329  EF31              mov.l   r3, r1
  FFF0D32B  02                rts
