; ============================================================================
; Function: sub_FFF0FDCF
; Address:  0xFFF0FDCF - 0xFFF0FDFC (size=45 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F644 (sub_FFF0F487) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF1612A (sub_FFF1612A) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
; ============================================================================

sub_FFF0FDCF:
  ; XREF IN: 0xFFF0F644(Code_Near_Call)
  FFF0FDCF  66E1              mov.l   #0Eh, r1
  FFF0FDD1  39E50F            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF0FDD4  39E50F            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF0FDD7  391710            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF0FDDA  6101              cmp     #0, r1
  FFF0FDDC  201F              beq.b   loc_FFF0FDFB  ; XREF OUT: 0xFFF0FDFB:loc_FFF0FDFB
  FFF0FDDE  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF0FDE4  F457              btst    #7, [r5].b
  FFF0FDE6  FCDB12            scgeu.l r1
  FFF0FDE9  05416300          bsr.a   sub_FFF1612A  ; XREF OUT: 0xFFF1612A:sub_FFF1612A
  FFF0FDED  6101              cmp     #0, r1
  FFF0FDEF  1C                bne.s   loc_FFF0FDF3  ; XREF OUT: 0xFFF0FDF3:loc_FFF0FDF3
  FFF0FDF0  39F5F5            bsr.w   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
loc_FFF0FDF3:
  ; XREF IN: 0xFFF0FDEF(Code_Near_Jump)
  FFF0FDF3  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0FDF9  F054              bset    #4, [r5].b
loc_FFF0FDFB:
  ; XREF IN: 0xFFF0FDDC(Code_Near_Jump)
  FFF0FDFB  02                rts
