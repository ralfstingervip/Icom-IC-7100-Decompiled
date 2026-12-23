; ============================================================================
; Function: sub_FFF12145
; Address:  0xFFF12145 - 0xFFF12159 (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4FCCE (sub_FFF4FE07) [Code_Near_Call]
; ============================================================================

sub_FFF12145:
  ; XREF IN: 0xFFF4FCCE(Code_Near_Call)
  FFF12145  FB42362C0000      mov.l   #byte_2C36, r4  ; XREF OUT: 0x00002C36:byte_2C36
  FFF1214B  59452C            movu.b  2Ch[r4], r5
  FFF1214E  6865              shlr    #6, r5
  FFF12150  C325              mov.b   r5, [r2]
  FFF12152  F8123F2C0000      mov.l   #byte_2C3F, [r1]  ; XREF OUT: 0x00002C3F:byte_2C3F
  FFF12158  02                rts
