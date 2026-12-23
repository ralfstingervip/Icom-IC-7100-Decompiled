; ============================================================================
; Function: sub_FFF703DB
; Address:  0xFFF703DB - 0xFFF703EC (size=17 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF71A72 (sub_FFF71A5E) [Code_Near_Call]
; ============================================================================

sub_FFF703DB:
  ; XREF IN: 0xFFF71A72(Code_Near_Call)
  FFF703DB  FB5E05C008        mov.l   #byte_8C005, r5  ; XREF OUT: 0x0008C005:byte_8C005
  FFF703E0  F55540            btst    #5, 40h[r5].b
  FFF703E3  FCDB52            scgeu.l r5
  FFF703E6  6105              cmp     #0, r5
  FFF703E8  FCDB10            sceq.l  r1
  FFF703EB  02                rts
