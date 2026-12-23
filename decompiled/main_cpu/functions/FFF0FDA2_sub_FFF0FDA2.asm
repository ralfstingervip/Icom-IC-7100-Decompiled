; ============================================================================
; Function: sub_FFF0FDA2
; Address:  0xFFF0FDA2 - 0xFFF0FDCF (size=45 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F5C4 (sub_FFF0F487) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF2428F (sub_FFF2428F) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
; ============================================================================

sub_FFF0FDA2:
  ; XREF IN: 0xFFF0F5C4(Code_Near_Call)
  FFF0FDA2  66E1              mov.l   #0Eh, r1
  FFF0FDA4  391210            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF0FDA7  391210            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF0FDAA  394410            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF0FDAD  6101              cmp     #0, r1
  FFF0FDAF  201F              beq.b   loc_FFF0FDCE  ; XREF OUT: 0xFFF0FDCE:loc_FFF0FDCE
  FFF0FDB1  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF0FDB7  F457              btst    #7, [r5].b
  FFF0FDB9  FCDB12            scgeu.l r1
  FFF0FDBC  05D34401          bsr.a   sub_FFF2428F  ; XREF OUT: 0xFFF2428F:sub_FFF2428F
  FFF0FDC0  6101              cmp     #0, r1
  FFF0FDC2  1C                bne.s   loc_FFF0FDC6  ; XREF OUT: 0xFFF0FDC6:loc_FFF0FDC6
  FFF0FDC3  3922F6            bsr.w   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
loc_FFF0FDC6:
  ; XREF IN: 0xFFF0FDC2(Code_Near_Jump)
  FFF0FDC6  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0FDCC  F054              bset    #4, [r5].b
loc_FFF0FDCE:
  ; XREF IN: 0xFFF0FDAF(Code_Near_Jump)
  FFF0FDCE  02                rts
