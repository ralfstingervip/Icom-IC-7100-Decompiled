; ============================================================================
; Function: sub_FFF0FDFC
; Address:  0xFFF0FDFC - 0xFFF0FE1D (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0F65E (sub_FFF0F487) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF10DB6 (sub_FFF10DB6) [Code_Near_Call]
;   -> 0xFFF10DB9 (sub_FFF10DB9) [Code_Near_Call]
;   -> 0xFFF10DEE (sub_FFF10DEE) [Code_Near_Call]
;   -> 0xFFF6BDA3 (sub_FFF6BDA3) [Code_Near_Jump]
; ============================================================================

sub_FFF0FDFC:
  ; XREF IN: 0xFFF0F65E(Code_Near_Call)
  FFF0FDFC  6671              mov.l   #7, r1
  FFF0FDFE  39B80F            bsr.w   sub_FFF10DB6  ; XREF OUT: 0xFFF10DB6:sub_FFF10DB6
  FFF0FE01  39B80F            bsr.w   sub_FFF10DB9  ; XREF OUT: 0xFFF10DB9:sub_FFF10DB9
  FFF0FE04  39EA0F            bsr.w   sub_FFF10DEE  ; XREF OUT: 0xFFF10DEE:sub_FFF10DEE
  FFF0FE07  6101              cmp     #0, r1
  FFF0FE09  2013              beq.b   loc_FFF0FE1C  ; XREF OUT: 0xFFF0FE1C:loc_FFF0FE1C
  FFF0FE0B  FB525D8D0000      mov.l   #byte_8D5D, r5  ; XREF OUT: 0x00008D5D:byte_8D5D
  FFF0FE11  F457              btst    #7, [r5].b
  FFF0FE13  FCDB12            scgeu.l r1
  FFF0FE16  6612              mov.l   #1, r2
  FFF0FE18  048BBF05          bra.a   sub_FFF6BDA3  ; XREF OUT: 0xFFF6BDA3:sub_FFF6BDA3
loc_FFF0FE1C:
  ; XREF IN: 0xFFF0FE09(Code_Near_Jump)
  FFF0FE1C  02                rts
