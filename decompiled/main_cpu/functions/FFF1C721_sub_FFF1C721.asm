; ============================================================================
; Function: sub_FFF1C721
; Address:  0xFFF1C721 - 0xFFF1C739 (size=24 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1B920 (sub_FFF1B771) [Code_Near_Call]
;   <- 0xFFF1BB07 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF1D4EB (sub_FFF1D4EB) [Code_Near_Call]
;   -> 0xFFF1C774 (sub_FFF1C774) [Code_Near_Call]
;   -> 0xFFF1443A (sub_FFF1443A) [Code_Near_Call]
;   -> 0xFFF182B7 (sub_FFF182B7) [Code_Near_Call]
;   -> 0xFFF1D4D3 (sub_FFF1D4D3) [Code_Near_Call]
;   -> 0xFFF1D4BD (sub_FFF1D4BD) [Code_Near_Jump]
; ============================================================================

sub_FFF1C721:
  ; XREF IN: 0xFFF1B920(Code_Near_Call), 0xFFF1BB07(Code_Near_Call)
  FFF1C721  39CA0D            bsr.w   sub_FFF1D4EB  ; XREF OUT: 0xFFF1D4EB:sub_FFF1D4EB
  FFF1C724  6602              mov.l   #0, r2
  FFF1C726  6611              mov.l   #1, r1
  FFF1C728  394C00            bsr.w   sub_FFF1C774  ; XREF OUT: 0xFFF1C774:sub_FFF1C774
  FFF1C72B  050F7DFF          bsr.a   sub_FFF1443A  ; XREF OUT: 0xFFF1443A:sub_FFF1443A
  FFF1C72F  0588BBFF          bsr.a   sub_FFF182B7  ; XREF OUT: 0xFFF182B7:sub_FFF182B7
  FFF1C733  39A00D            bsr.w   sub_FFF1D4D3  ; XREF OUT: 0xFFF1D4D3:sub_FFF1D4D3
  FFF1C736  38870D            bra.w   sub_FFF1D4BD  ; XREF OUT: 0xFFF1D4BD:sub_FFF1D4BD
