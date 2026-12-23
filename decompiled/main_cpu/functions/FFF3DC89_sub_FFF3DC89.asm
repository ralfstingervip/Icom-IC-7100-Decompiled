; ============================================================================
; Function: sub_FFF3DC89
; Address:  0xFFF3DC89 - 0xFFF3DCB1 (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF05FD8 (sub_FFF05F65) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF02812 (sub_FFF02812) [Code_Near_Call]
; ============================================================================

sub_FFF3DC89:
  ; XREF IN: 0xFFF05FD8(Code_Near_Call)
  FFF3DC89  7EA6              push.l  r6
  FFF3DC8B  FB6E11C008        mov.l   #byte_8C011, r6  ; XREF OUT: 0x0008C011:byte_8C011
loc_FFF3DC90:
  ; XREF IN: 0xFFF3DC93(Code_Near_Jump)
  FFF3DC90  F56640            btst    #6, 40h[r6].b
  FFF3DC93  20FD              beq.b   loc_FFF3DC90  ; XREF OUT: 0xFFF3DC90:loc_FFF3DC90
  FFF3DC95  F16D20            bclr    #5, 20h[r6].b
loc_FFF3DC98:
  ; XREF IN: 0xFFF3DCA0(Code_Near_Jump)
  FFF3DC98  F56640            btst    #6, 40h[r6].b
  FFF3DC9B  FCDB52            scgeu.l r5
  FFF3DC9E  6115              cmp     #1, r5
  FFF3DCA0  20F8              beq.b   loc_FFF3DC98  ; XREF OUT: 0xFFF3DC98:loc_FFF3DC98
  FFF3DCA2  5B11              movu.b  r1, r1
  FFF3DCA4  056E4BFC          bsr.a   sub_FFF02812  ; XREF OUT: 0xFFF02812:sub_FFF02812
  FFF3DCA8  F16220            bset    #2, 20h[r6].b
  FFF3DCAB  F16520            bset    #5, 20h[r6].b
  FFF3DCAE  3F6601            rtsd    #4, r6-r6
