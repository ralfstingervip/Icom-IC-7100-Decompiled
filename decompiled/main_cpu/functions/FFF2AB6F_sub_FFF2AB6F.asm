; ============================================================================
; Function: sub_FFF2AB6F
; Address:  0xFFF2AB6F - 0xFFF2AB79 (size=10 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF2A72F (sub_FFF2A711) [Code_Near_Call]
;   <- 0xFFF2A958 (sub_FFF2A950) [Code_Near_Call]
;   <- 0xFFF2A9E5 (sub_FFF2A9CC) [Code_Near_Call]
;   <- 0xFFF2AAD3 (sub_FFF2AAC9) [Code_Near_Call]
; ============================================================================

sub_FFF2AB6F:
  ; XREF IN: 0xFFF2A72F(Code_Near_Call), 0xFFF2A958(Code_Near_Call), 0xFFF2A9E5(Code_Near_Call), 0xFFF2AAD3(Code_Near_Call)
  FFF2AB6F  FB42BED30000      mov.l   #byte_D3BE, r4  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2AB75  59414B            movu.b  4Bh[r4], r1
  FFF2AB78  02                rts
