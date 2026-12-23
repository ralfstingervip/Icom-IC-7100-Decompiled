; ============================================================================
; Function: sub_FFF10309
; Address:  0xFFF10309 - 0xFFF10333 (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F726 (sub_FFF0F487) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF11D35 (sub_FFF11D35) [Code_Near_Call]
;   -> 0xFFF11A3B (sub_FFF11A3B) [Code_Near_Jump]
;   -> 0xFFF1F761 (sub_FFF1F761) [Code_Near_Jump]
; ============================================================================

sub_FFF10309:
  ; XREF IN: 0xFFF0F726(Code_Near_Call)
  FFF10309  66E1              mov.l   #0Eh, r1
  FFF1030B  39AB0A            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF1030E  39AB0A            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF10311  39DD0A            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF10314  6101              cmp     #0, r1
  FFF10316  201C              beq.b   loc_FFF10332  ; XREF OUT: 0xFFF10332:loc_FFF10332
  FFF10318  051D1A00          bsr.a   sub_FFF11D35  ; XREF OUT: 0xFFF11D35:sub_FFF11D35
  FFF1031C  6101              cmp     #0, r1
  FFF1031E  15                beq.s   loc_FFF10323  ; XREF OUT: 0xFFF10323:loc_FFF10323
  FFF1031F  041C1700          bra.a   sub_FFF11A3B  ; XREF OUT: 0xFFF11A3B:sub_FFF11A3B
loc_FFF10323:
  ; XREF IN: 0xFFF1031E(Code_Near_Jump)
  FFF10323  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF10329  F457              btst    #7, [r5].b
  FFF1032B  FCDB12            scgeu.l r1
  FFF1032E  0433F400          bra.a   sub_FFF1F761  ; XREF OUT: 0xFFF1F761:sub_FFF1F761
loc_FFF10332:
  ; XREF IN: 0xFFF10316(Code_Near_Jump)
  FFF10332  02                rts
