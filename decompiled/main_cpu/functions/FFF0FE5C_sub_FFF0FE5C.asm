; ============================================================================
; Function: sub_FFF0FE5C
; Address:  0xFFF0FE5C - 0xFFF0FE8B (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F652 (sub_FFF0F487) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF2CE24 (sub_FFF2CE24) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
; ============================================================================

sub_FFF0FE5C:
  ; XREF IN: 0xFFF0F652(Code_Near_Call)
  FFF0FE5C  66E1              mov.l   #0Eh, r1
  FFF0FE5E  39580F            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF0FE61  39580F            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF0FE64  398A0F            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF0FE67  6101              cmp     #0, r1
  FFF0FE69  2021              beq.b   loc_FFF0FE8A  ; XREF OUT: 0xFFF0FE8A:loc_FFF0FE8A
  FFF0FE6B  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF0FE71  F457              btst    #7, [r5].b
  FFF0FE73  FCDB12            scgeu.l r1
  FFF0FE76  6602              mov.l   #0, r2
  FFF0FE78  05ACCF01          bsr.a   sub_FFF2CE24  ; XREF OUT: 0xFFF2CE24:sub_FFF2CE24
  FFF0FE7C  6101              cmp     #0, r1
  FFF0FE7E  1C                bne.s   loc_FFF0FE82  ; XREF OUT: 0xFFF0FE82:loc_FFF0FE82
  FFF0FE7F  3966F5            bsr.w   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
loc_FFF0FE82:
  ; XREF IN: 0xFFF0FE7E(Code_Near_Jump)
  FFF0FE82  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0FE88  F054              bset    #4, [r5].b
loc_FFF0FE8A:
  ; XREF IN: 0xFFF0FE69(Code_Near_Jump)
  FFF0FE8A  02                rts
